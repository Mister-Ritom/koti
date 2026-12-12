import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';
import 'dart:ui';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:file_picker/file_picker.dart';
import '../../data/database/daos/transaction_dao.dart';
import '../../data/database/app_database.dart';
import '../../providers/database_provider.dart';

final dataTransferProvider = Provider((ref) {
  return DataTransferService(ref.watch(transactionDaoProvider));
});

class DataTransferService {
  final TransactionDao _dao;

  DataTransferService(this._dao);

  Future<bool> exportData({Rect? sharePositionOrigin}) async {
    try {
      final transactions = await _dao.getAllTransactions();
      final data = transactions
          .map(
            (t) => {
              'uuid': t.uuid,
              'amount': t.amount,
              'currency': t.currency,
              'type': t.type,
              'description': t.description,
              'merchant': t.merchant,
              'notes': t.notes,
              'paymentMethod': t.paymentMethod,
              'walletId': t.walletId,
              'isRecurring': t.isRecurring,
              'date': t.date.toIso8601String(),
              'iconCodePoint': t.iconCodePoint,
              'fontFamily': t.fontFamily,
              'fontPackage': t.fontPackage,
            },
          )
          .toList();

      final jsonStr = jsonEncode({'version': 1, 'transactions': data});

      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/koti_backup.json');
      await file.writeAsString(jsonStr);

      await Share.shareXFiles(
        [XFile(file.path)],
        sharePositionOrigin: sharePositionOrigin,
      );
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

  Future<bool> importData() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final jsonStr = await file.readAsString();
        final Map<String, dynamic> data = jsonDecode(jsonStr);

        if (data['version'] == 1 && data['transactions'] is List) {
          final existingTransactions = await _dao.getAllTransactions();
          final existingUuids = existingTransactions.map((t) => t.uuid).toSet();

          for (final item in data['transactions'] as List<dynamic>) {
            final uuid = item['uuid'] as String?;
            if (uuid == null || uuid.isEmpty) continue;

            // Skip duplicates — uuid is unique per transaction, never overwrite existing data
            if (existingUuids.contains(uuid)) continue;

            final amountRaw = item['amount'];
            final typeRaw = item['type'] as String?;
            final dateRaw = item['date'] as String?;

            if (amountRaw == null || typeRaw == null || dateRaw == null) continue;
            if (typeRaw != 'expense' && typeRaw != 'income') continue;

            final amount = (amountRaw as num).toDouble();
            if (amount <= 0) continue;

            final date = DateTime.tryParse(dateRaw);
            if (date == null) continue;

            await _dao.insertTransaction(TransactionsCompanion.insert(
              uuid: uuid,
              amount: amount,
              currency: Value(item['currency'] as String? ?? 'INR'),
              type: typeRaw,
              description: Value(item['description'] as String? ?? ''),
              merchant: Value(item['merchant'] as String?),
              notes: Value(item['notes'] as String?),
              paymentMethod: Value(item['paymentMethod'] as String?),
              walletId: Value(item['walletId'] as String?),
              isRecurring: Value(item['isRecurring'] as bool? ?? false),
              date: date,
              iconCodePoint: Value(item['iconCodePoint'] as int?),
              fontFamily: Value(item['fontFamily'] as String?),
              fontPackage: Value(item['fontPackage'] as String?),
            ));
          }
        }
        return true;
      }
      return false;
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
}
