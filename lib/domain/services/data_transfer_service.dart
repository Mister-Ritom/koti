import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';
import 'dart:ui';

import 'package:drift/drift.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../data/database/app_database.dart';
import '../../providers/database_provider.dart';
import '../../providers/theme_provider.dart';

const _backupFormat = 'koti-backup';
const currentJsonVersion = 3;
const _preferenceKeys = {
  'themeMode',
  'currency_symbol',
  'initialBalance',
  'hideBalance',
};

final dataTransferProvider = Provider((ref) {
  return DataTransferService(
    ref.watch(databaseProvider),
    ref.watch(sharedPreferencesProvider),
  );
});

class DataTransferService {
  final AppDatabase _db;
  final SharedPreferences _prefs;

  DataTransferService(this._db, this._prefs);

  Future<bool> exportData({Rect? sharePositionOrigin}) async {
    try {
      final transactions = await _db.select(_db.transactions).get();
      var wallets = await _db.select(_db.wallets).get();
      var mainWallet = _findMainWallet(wallets);
      if (mainWallet == null) {
        final legacyBalance = _prefs.getDouble('initialBalance') ?? 0.0;
        final id = const Uuid().v4();
        await _db.into(_db.wallets).insert(WalletsCompanion.insert(
          id: id,
          name: 'Main Wallet',
          type: 'cash',
          initialBalance: Value(legacyBalance),
        ));
        wallets = await _db.select(_db.wallets).get();
        mainWallet = _findMainWallet(wallets);
      } else if (mainWallet.initialBalance == 0 &&
          (_prefs.getDouble('initialBalance') ?? 0) != 0) {
        await (_db.update(_db.wallets)..where((w) => w.id.equals(mainWallet!.id)))
            .write(WalletsCompanion(initialBalance: Value(_prefs.getDouble('initialBalance')!)));
        wallets = await _db.select(_db.wallets).get();
        mainWallet = _findMainWallet(wallets);
      }
      final mainWalletId = mainWallet!.id;
      final walletIds = wallets.map((wallet) => wallet.id).toSet();
      final categories = await _db.select(_db.categories).get();
      final merchantRules = await _db.select(_db.merchantRules).get();
      final preferences = <String, Object>{};
      for (final key in _preferenceKeys.where((key) => key != 'initialBalance')) {
        final value = _prefs.get(key);
        if (value != null) preferences[key] = value;
      }

      final categoryUuids = {
        for (final category in categories) category.id: category.uuid,
      };
      final backup = {
        'app': 'Koti',
        'format': _backupFormat,
        'version': currentJsonVersion,
        'createdAt': DateTime.now().toUtc().toIso8601String(),
        'transactions': transactions
            .map(
              (t) => {
                'uuid': t.uuid,
                'amount': t.amount,
                'currency': t.currency,
                'type': t.type,
                'description': t.description,
                'merchant': t.merchant,
                'categoryUuid': categoryUuids[t.categoryId],
                'notes': t.notes,
                'paymentMethod': t.paymentMethod,
                'walletId': t.walletId != null && walletIds.contains(t.walletId)
                    ? t.walletId
                    : mainWalletId,
                'isRecurring': t.isRecurring,
                'date': t.date.toIso8601String(),
                'createdAt': t.createdAt.toIso8601String(),
                'updatedAt': t.updatedAt.toIso8601String(),
                'iconCodePoint': t.iconCodePoint,
                'fontFamily': t.fontFamily,
                'fontPackage': t.fontPackage,
              },
            )
            .toList(),
        'wallets': wallets
            .map(
              (w) => {
                'id': w.id,
                'name': w.name,
                'type': w.type,
                'initialBalance': w.initialBalance,
                'color': w.color,
                'iconCodePoint': w.iconCodePoint,
                'fontFamily': w.fontFamily,
                'fontPackage': w.fontPackage,
              },
            )
            .toList(),
        'categories': categories
            .map(
              (c) => {
                'uuid': c.uuid,
                'name': c.name,
                'iconCodePoint': c.iconCodePoint,
                'fontFamily': c.fontFamily,
                'fontPackage': c.fontPackage,
                'color': c.color,
                'isDefault': c.isDefault,
                'isArchived': c.isArchived,
                'sortOrder': c.sortOrder,
                'createdAt': c.createdAt.toIso8601String(),
              },
            )
            .toList(),
        'merchantRules': merchantRules
            .map(
              (r) => {
                'merchantPattern': r.merchantPattern,
                'iconCodePoint': r.iconCodePoint,
                'fontFamily': r.fontFamily,
                'fontPackage': r.fontPackage,
                'createdAt': r.createdAt.toIso8601String(),
              },
            )
            .toList(),
        'preferences': preferences,
      };

      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/koti_backup.json');
      await file.writeAsString(
        const JsonEncoder.withIndent('  ').convert(backup),
      );

      await Share.shareXFiles([
        XFile(file.path),
      ], sharePositionOrigin: sharePositionOrigin);
      return true;
    } catch (error, stackTrace) {
      developer.log(
        'Failed to export backup',
        name: 'koti.data_transfer',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  Future<bool> importData({
    Future<bool> Function(int backupVersion, int currentVersion)?
    confirmVersionMismatch,
  }) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
      if (result == null || result.files.single.path == null) return false;

      final decoded = jsonDecode(
        await File(result.files.single.path!).readAsString(),
      );
      if (decoded is! Map) {
        throw const FormatException('Backup root must be a JSON object.');
      }
      final data = Map<String, dynamic>.from(decoded);
      final hasIdentifier = data.containsKey('format');
      final hasKotiIdentifier =
          hasIdentifier &&
          data['app'] == 'Koti' &&
          data['format'] == _backupFormat;
      // Keep importing backups created by earlier Koti versions, which predate the format identifier.
      const legacyKeys = {
        'uuid',
        'amount',
        'currency',
        'type',
        'description',
        'merchant',
        'notes',
        'paymentMethod',
        'walletId',
        'isRecurring',
        'date',
        'iconCodePoint',
        'fontFamily',
        'fontPackage',
      };
      final legacyTransactions = data['transactions'];
      final isLegacyKotiBackup =
          !hasIdentifier &&
          data.length == 2 &&
          data['version'] == 1 &&
          legacyTransactions is List &&
          legacyTransactions.every(
            (item) => item is Map && item.keys.toSet().containsAll(legacyKeys),
          );
      final backupVersion = data['version'];
      if (backupVersion is! int ||
          (!hasKotiIdentifier && !isLegacyKotiBackup)) {
        developer.log(
          'Rejected file that is not a recognized Koti backup',
          name: 'koti.data_transfer',
        );
        return false;
      }

      if (backupVersion != currentJsonVersion) {
        final shouldImport =
            await confirmVersionMismatch?.call(
              backupVersion,
              currentJsonVersion,
            ) ??
            false;
        if (!shouldImport) return false;
      }

      final transactions = _readTransactions(data['transactions']);
      final isLegacy = !hasKotiIdentifier;
      final wallets = isLegacy
          ? <Map<String, dynamic>>[]
          : _readWallets(data['wallets']);
      final categories = isLegacy
          ? <Map<String, dynamic>>[]
          : _readCategories(data['categories']);
      final rules = isLegacy
          ? <Map<String, dynamic>>[]
          : _readMerchantRules(data['merchantRules']);
      final preferences = isLegacy
          ? <String, Object>{}
          : _readPreferences(data['preferences']);
      final walletIdMap = <String, String>{};
      late String mainWalletId;

      await _db.transaction(() async {
        var existingWallets = await _db.select(_db.wallets).get();
        var existingMainWallet = _findMainWallet(existingWallets);
        for (final wallet in wallets) {
          final backupId = wallet['id'] as String;
          if (wallet['name'] == 'Main Wallet' && existingMainWallet != null) {
            walletIdMap[backupId] = existingMainWallet.id;
            await (_db.update(_db.wallets)
                  ..where((w) => w.id.equals(existingMainWallet!.id)))
                .write(WalletsCompanion(
                  initialBalance: Value(wallet['initialBalance'] as double),
                ));
          } else if (existingWallets.any((existing) => existing.id == backupId)) {
            walletIdMap[backupId] = backupId;
          } else {
            await _db
                .into(_db.wallets)
                .insert(
                  WalletsCompanion.insert(
                    id: wallet['id'] as String,
                    name: wallet['name'] as String,
                    type: wallet['type'] as String,
                    initialBalance: Value(wallet['initialBalance'] as double),
                    color: Value(wallet['color'] as int?),
                    iconCodePoint: Value(wallet['iconCodePoint'] as int?),
                    fontFamily: Value(wallet['fontFamily'] as String?),
                    fontPackage: Value(wallet['fontPackage'] as String?),
                  ),
                );
            walletIdMap[backupId] = backupId;
          }
        }

        existingWallets = await _db.select(_db.wallets).get();
        existingMainWallet = _findMainWallet(existingWallets);
        if (existingMainWallet == null) {
          final backupInitialBalance = preferences['initialBalance'] as double? ?? 0;
          final id = const Uuid().v4();
          await _db.into(_db.wallets).insert(WalletsCompanion.insert(
            id: id,
            name: 'Main Wallet',
            type: 'cash',
            initialBalance: Value(backupInitialBalance),
          ));
          existingWallets = await _db.select(_db.wallets).get();
          existingMainWallet = _findMainWallet(existingWallets);
        } else if (wallets.isEmpty && preferences['initialBalance'] is double) {
          await (_db.update(_db.wallets)
                ..where((w) => w.id.equals(existingMainWallet!.id)))
              .write(WalletsCompanion(
                initialBalance: Value(preferences['initialBalance'] as double),
              ));
          existingWallets = await _db.select(_db.wallets).get();
          existingMainWallet = _findMainWallet(existingWallets);
        }
        mainWalletId = existingMainWallet!.id;

        final existingCategories = await _db.select(_db.categories).get();
        final categoryIdsByUuid = {
          for (final category in existingCategories) category.uuid: category.id,
        };
        for (final category in categories) {
          final uuid = category['uuid'] as String;
          if (!categoryIdsByUuid.containsKey(uuid)) {
            await _db
                .into(_db.categories)
                .insert(
                  CategoriesCompanion.insert(
                    uuid: uuid,
                    name: category['name'] as String,
                    iconCodePoint: category['iconCodePoint'] as int,
                    fontFamily: category['fontFamily'] as String,
                    fontPackage: Value(category['fontPackage'] as String?),
                    color: category['color'] as int,
                    isDefault: Value(category['isDefault'] as bool),
                    isArchived: Value(category['isArchived'] as bool),
                    sortOrder: Value(category['sortOrder'] as int),
                    createdAt: Value(
                      DateTime.parse(category['createdAt'] as String),
                    ),
                  ),
                );
            final inserted = await (_db.select(
              _db.categories,
            )..where((c) => c.uuid.equals(uuid))).getSingle();
            categoryIdsByUuid[uuid] = inserted.id;
          }
        }

        final existingRules = await _db.select(_db.merchantRules).get();
        final rulePatterns = existingRules
            .map((r) => r.merchantPattern)
            .toSet();
        for (final rule in rules) {
          if (rulePatterns.add(rule['merchantPattern'] as String)) {
            await _db
                .into(_db.merchantRules)
                .insert(
                  MerchantRulesCompanion.insert(
                    merchantPattern: rule['merchantPattern'] as String,
                    iconCodePoint: rule['iconCodePoint'] as int,
                    fontFamily: rule['fontFamily'] as String,
                    fontPackage: Value(rule['fontPackage'] as String?),
                    createdAt: Value(
                      DateTime.parse(rule['createdAt'] as String),
                    ),
                  ),
                );
          }
        }

        final existingTransactions = await _db.select(_db.transactions).get();
        final transactionUuids = existingTransactions
            .map((t) => t.uuid)
            .toSet();
        final availableWalletIds = existingWallets.map((w) => w.id).toSet();
        for (final transaction in transactions) {
          final uuid = transaction['uuid'] as String;
          if (!transactionUuids.add(uuid)) continue;
          final categoryUuid = transaction['categoryUuid'] as String?;
          final backupWalletId = transaction['walletId'] as String?;
          final importedWalletId = backupWalletId == null
              ? mainWalletId
              : walletIdMap[backupWalletId] ??
                    (availableWalletIds.contains(backupWalletId)
                        ? backupWalletId
                        : mainWalletId);
          await _db
              .into(_db.transactions)
              .insert(
                TransactionsCompanion.insert(
                  uuid: uuid,
                  amount: transaction['amount'] as double,
                  currency: Value(transaction['currency'] as String),
                  type: transaction['type'] as String,
                  description: Value(transaction['description'] as String),
                  merchant: Value(transaction['merchant'] as String?),
                  categoryId: Value(
                    categoryUuid == null
                        ? null
                        : categoryIdsByUuid[categoryUuid],
                  ),
                  iconCodePoint: Value(transaction['iconCodePoint'] as int?),
                  fontFamily: Value(transaction['fontFamily'] as String?),
                  fontPackage: Value(transaction['fontPackage'] as String?),
                  walletId: Value(importedWalletId),
                  date: DateTime.parse(transaction['date'] as String),
                  notes: Value(transaction['notes'] as String?),
                  paymentMethod: Value(transaction['paymentMethod'] as String?),
                  isRecurring: Value(transaction['isRecurring'] as bool),
                  createdAt: Value(
                    DateTime.parse(transaction['createdAt'] as String),
                  ),
                  updatedAt: Value(
                    DateTime.parse(transaction['updatedAt'] as String),
                  ),
                ),
              );
        }
      });

      for (final entry in preferences.entries) {
        final value = entry.value;
        if (value is String) {
          await _prefs.setString(entry.key, value);
        } else if (value is bool) {
          await _prefs.setBool(entry.key, value);
        } else if (value is num) {
          await _prefs.setDouble(entry.key, value.toDouble());
        }
      }
      return true;
    } catch (error, stackTrace) {
      developer.log(
        'Failed to import backup',
        name: 'koti.data_transfer',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  List<Map<String, dynamic>> _readTransactions(Object? value) {
    return _records(value, 'transactions').map((item) {
      final amount = item['amount'];
      final type = item['type'];
      if (amount is! num ||
          amount <= 0 ||
          (type != 'expense' && type != 'income')) {
        throw const FormatException('Invalid transaction data.');
      }
      _date(item['date'], 'transaction date');
      _string(item['uuid'], 'transaction UUID', allowEmpty: false);
      _optionalString(item['categoryUuid'], 'category UUID');
      _optionalString(item['walletId'], 'wallet ID');
      _optionalString(item['currency'], 'transaction currency');
      _optionalString(item['description'], 'transaction description');
      _optionalString(item['merchant'], 'transaction merchant');
      _optionalString(item['notes'], 'transaction notes');
      _optionalString(item['paymentMethod'], 'payment method');
      _optionalString(item['fontFamily'], 'font family');
      _optionalString(item['fontPackage'], 'font package');
      _optionalInt(item['iconCodePoint'], 'transaction icon');
      if (item['isRecurring'] != null && item['isRecurring'] is! bool) {
        throw const FormatException('Invalid recurring flag.');
      }
      for (final key in ['createdAt', 'updatedAt']) {
        if (item[key] != null) _date(item[key], key);
      }
      return {
        'uuid': item['uuid'],
        'amount': amount.toDouble(),
        'currency': item['currency'] ?? 'INR',
        'type': type,
        'description': item['description'] ?? '',
        'merchant': item['merchant'],
        'categoryUuid': item['categoryUuid'],
        'notes': item['notes'],
        'paymentMethod': item['paymentMethod'],
        'walletId': item['walletId'],
        'isRecurring': item['isRecurring'] ?? false,
        'date': item['date'],
        'createdAt': item['createdAt'] ?? item['date'],
        'updatedAt': item['updatedAt'] ?? item['date'],
        'iconCodePoint': item['iconCodePoint'],
        'fontFamily': item['fontFamily'],
        'fontPackage': item['fontPackage'],
      };
    }).toList();
  }

  List<Map<String, dynamic>> _readWallets(Object? value) =>
      _records(value, 'wallets').map((item) {
        _string(item['id'], 'wallet ID', allowEmpty: false);
        _string(item['name'], 'wallet name');
        _string(item['type'], 'wallet type');
        final balance = item['initialBalance'];
        if (balance != null && balance is! num) {
          throw const FormatException('Invalid wallet balance.');
        }
        _optionalInt(item['color'], 'wallet color');
        _optionalInt(item['iconCodePoint'], 'wallet icon');
        _optionalString(item['fontFamily'], 'wallet font family');
        _optionalString(item['fontPackage'], 'wallet font package');
        return {
          ...item,
          'initialBalance': (balance as num?)?.toDouble() ?? 0.0,
        };
      }).toList();

  List<Map<String, dynamic>> _readCategories(Object? value) =>
      _records(value, 'categories').map((item) {
        _string(item['uuid'], 'category UUID', allowEmpty: false);
        _string(item['name'], 'category name');
        _string(item['fontFamily'], 'category font family');
        for (final key in ['iconCodePoint', 'color', 'sortOrder']) {
          if (item[key] is! int) {
            throw FormatException('Invalid category $key.');
          }
        }
        for (final key in ['isDefault', 'isArchived']) {
          if (item[key] is! bool) {
            throw FormatException('Invalid category $key.');
          }
        }
        _optionalString(item['fontPackage'], 'category font package');
        _date(item['createdAt'], 'category createdAt');
        return item;
      }).toList();

  List<Map<String, dynamic>> _readMerchantRules(Object? value) =>
      _records(value, 'merchantRules').map((item) {
        _string(
          item['merchantPattern'],
          'merchant rule pattern',
          allowEmpty: false,
        );
        _string(item['fontFamily'], 'merchant rule font family');
        if (item['iconCodePoint'] is! int) {
          throw const FormatException('Invalid merchant rule icon.');
        }
        _optionalString(item['fontPackage'], 'merchant rule font package');
        _date(item['createdAt'], 'merchant rule createdAt');
        return item;
      }).toList();

  Map<String, Object> _readPreferences(Object? value) {
    if (value is! Map) {
      throw const FormatException('Invalid preferences object.');
    }
    final result = <String, Object>{};
    for (final key in _preferenceKeys) {
      final item = value[key];
      if (item == null) continue;
      switch (key) {
        case 'themeMode':
        case 'currency_symbol':
          if (item is! String) {
            throw FormatException('Invalid preference: $key.');
          }
          if (key == 'themeMode' &&
              !{'system', 'light', 'dark'}.contains(item)) {
            throw const FormatException('Invalid theme preference.');
          }
          result[key] = item;
        case 'initialBalance':
          if (item is! num) {
            throw const FormatException('Invalid initial balance preference.');
          }
          result[key] = item.toDouble();
        case 'hideBalance':
          if (item is! bool) {
            throw const FormatException('Invalid hide balance preference.');
          }
          result[key] = item;
      }
    }
    return result;
  }

  Wallet? _findMainWallet(List<Wallet> wallets) {
    for (final wallet in wallets) {
      if (wallet.name == 'Main Wallet') return wallet;
    }
    return null;
  }

  List<Map<String, dynamic>> _records(Object? value, String name) {
    if (value is! List) throw FormatException('Backup $name must be a list.');
    return value.map((item) {
      if (item is! Map) {
        throw FormatException('Backup $name contains an invalid record.');
      }
      return Map<String, dynamic>.from(item);
    }).toList();
  }

  String _string(Object? value, String name, {bool allowEmpty = true}) {
    if (value is! String || (!allowEmpty && value.isEmpty)) {
      throw FormatException('Invalid $name.');
    }
    return value;
  }

  String? _optionalString(Object? value, String name) {
    if (value != null && value is! String) {
      throw FormatException('Invalid $name.');
    }
    return value as String?;
  }

  int? _optionalInt(Object? value, String name) {
    if (value != null && value is! int) {
      throw FormatException('Invalid $name.');
    }
    return value as int?;
  }

  DateTime _date(Object? value, String name) {
    if (value is! String) {
      throw FormatException('Invalid $name.');
    }
    final date = DateTime.tryParse(value);
    if (date == null) {
      throw FormatException('Invalid $name.');
    }
    return date;
  }
}
