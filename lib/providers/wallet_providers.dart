import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:uuid/uuid.dart';
import '../data/database/app_database.dart';
import '../data/database/daos/wallet_dao.dart';
import 'database_provider.dart';
import 'transaction_providers.dart';
import 'theme_provider.dart';

final walletDaoProvider = Provider<WalletDao>((ref) {
  return ref.watch(databaseProvider).walletDao;
});

final walletsProvider = StreamProvider<List<Wallet>>((ref) {
  final db = ref.watch(databaseProvider);
  final dao = ref.watch(walletDaoProvider);
  final prefs = ref.watch(sharedPreferencesProvider);
  return (() async* {
    await db.transaction(() async {
      var wallets = await dao.getAllWallets();
      if (wallets.isEmpty) {
        await dao.insertWallet(WalletsCompanion.insert(
          id: const Uuid().v4(),
          name: 'Main Wallet',
          type: 'cash',
          initialBalance: drift.Value(prefs.getDouble('initialBalance') ?? 0.0),
        ));
        wallets = await dao.getAllWallets();
      }

      final mainWallets = wallets.where((wallet) => wallet.name == 'Main Wallet').toList();
      if (mainWallets.length > 1) {
        var keeper = mainWallets.first;
        for (final wallet in mainWallets.skip(1)) {
          if (wallet.initialBalance.abs() > keeper.initialBalance.abs()) {
            keeper = wallet;
          }
        }
        for (final duplicate in mainWallets.where((wallet) => wallet.id != keeper.id)) {
          await (db.update(db.transactions)
                ..where((transaction) => transaction.walletId.equals(duplicate.id)))
              .write(TransactionsCompanion(walletId: drift.Value(keeper.id)));
          await dao.deleteWallet(duplicate);
        }
      }
    });
    yield* dao.watchAllWallets();
  })();
});

final selectedWalletIdProvider = StateProvider<String?>((ref) => null);

// Helper to calculate balance per wallet
final walletBalanceProvider = Provider.family<AsyncValue<double>, Wallet>((ref, wallet) {
  final transactionsAsync = ref.watch(transactionsProvider);
  final wallets = ref.watch(walletsProvider).valueOrNull ?? const <Wallet>[];
  final walletIds = wallets.map((item) => item.id).toSet();
  final mainWallet = wallets.cast<Wallet?>().firstWhere(
        (item) => item?.name == 'Main Wallet',
        orElse: () => wallets.isEmpty ? null : wallets.first,
      );
  final isMainWallet = wallet.id == mainWallet?.id;
  final isOnlyWallet = wallets.length == 1;
  
  return transactionsAsync.maybeWhen(
    data: (transactions) {
      double balance = wallet.initialBalance;
      final walletTransactions = transactions.where(
        (t) =>
            t.walletId == wallet.id ||
            (isMainWallet &&
                (isOnlyWallet ||
                    t.walletId == null ||
                    !walletIds.contains(t.walletId))),
      );
      
      for (final t in walletTransactions) {
        if (t.type == 'income') {
          balance += t.amount;
        } else if (t.type == 'expense') {
          balance -= t.amount;
        }
      }
      return AsyncData(balance);
    },
    orElse: () => const AsyncLoading(),
  );
});
