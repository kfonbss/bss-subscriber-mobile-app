import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/features/tranasactions/domain/entity/transaction_entity.dart';
import 'package:kfon_subscriber/features/tranasactions/domain/entity/transaction_filter.dart';
import 'package:kfon_subscriber/features/tranasactions/domain/repository/transaction_repository.dart';
import 'package:kfon_subscriber/features/tranasactions/presentation/bloc/transaction_history_bloc.dart';
import 'package:kfon_subscriber/features/tranasactions/presentation/bloc/transaction_history_event.dart';
import 'package:kfon_subscriber/features/tranasactions/presentation/bloc/transaction_history_state.dart';

TransactionEntity _txn(int i) => TransactionEntity(
  transactionId: '$i',
  bssNo: 'BSS$i',
  txnReference: 'REF$i',
  amount: 100,
  packageName: 'Plan',
  expiryDate: '',
  status: 'SUCCESS',
  paidOn: '',
  paidBy: '',
  paymentGateway: '',
  responseMessage: '',
  fileId: '',
);

/// Serves [total] transactions in pages; a status filter halves the total.
/// [fail] makes the next requests fail.
class _FakeRepository implements TransactionRepository {
  _FakeRepository(this.total);

  int total;
  bool fail = false;

  @override
  Future<Either<Failure, TransactionPageEntity>> getTransactions({
    required int page,
    required int size,
    TransactionFilter filter = TransactionFilter.none,
  }) async {
    if (fail) return Left(ServerFailure('Network error'));
    final matching = filter.status == null ? total : total ~/ 2;
    final start = page * size;
    final end = (start + size).clamp(0, matching);
    return Right(
      TransactionPageEntity(
        transactions: [for (var i = start; i < end; i++) _txn(i)],
        totalPages: (matching / size).ceil(),
        totalElements: matching,
        isLast: end >= matching,
      ),
    );
  }
}

Future<TransactionHistoryLoaded> _nextLoaded(TransactionHistoryBloc bloc) =>
    bloc.stream
        .where((s) => s is TransactionHistoryLoaded && !s.isLoadingMore)
        .cast<TransactionHistoryLoaded>()
        .first;

void main() {
  // RW_MOB_SUB_079: the count shown above the list.
  group('TransactionHistoryBloc totalCount', () {
    test('is the API total, not the size of the first page', () async {
      final bloc = TransactionHistoryBloc(repository: _FakeRepository(23));
      final loaded = _nextLoaded(bloc);
      bloc.add(const FetchTransactions());

      final state = await loaded;
      expect(state.transactions, hasLength(10));
      expect(state.totalCount, 23);
      await bloc.close();
    });

    test('stays the same after loading more pages', () async {
      final bloc = TransactionHistoryBloc(repository: _FakeRepository(23));
      final first = _nextLoaded(bloc);
      bloc.add(const FetchTransactions());
      await first;

      final more = _nextLoaded(bloc);
      bloc.add(const LoadMoreTransactions());

      final state = await more;
      expect(state.transactions, hasLength(20));
      expect(state.totalCount, 23);
      await bloc.close();
    });

    test('follows the applied filter', () async {
      final bloc = TransactionHistoryBloc(repository: _FakeRepository(23));
      final first = _nextLoaded(bloc);
      bloc.add(const FetchTransactions());
      await first;

      final filtered = _nextLoaded(bloc);
      bloc.add(
        const ApplyTransactionFilter(TransactionFilter(status: 'SUCCESS')),
      );

      expect((await filtered).totalCount, 11);
      await bloc.close();
    });
  });

  group('TransactionHistoryBloc pull-to-refresh', () {
    test('reloads without the loading shimmer and completes', () async {
      final repo = _FakeRepository(23);
      final bloc = TransactionHistoryBloc(repository: repo);
      final first = _nextLoaded(bloc);
      bloc.add(const FetchTransactions());
      await first;

      final states = <TransactionHistoryState>[];
      final sub = bloc.stream.listen(states.add);
      repo.total = 25;
      final done = Completer<void>();
      bloc.add(RefreshTransactions(completer: done));
      await done.future;
      await sub.cancel();

      expect(states.whereType<TransactionHistoryLoading>(), isEmpty);
      final state = bloc.state as TransactionHistoryLoaded;
      expect(state.totalCount, 25);
      expect(state.transactions, hasLength(10));
      await bloc.close();
    });

    test('a failed refresh keeps the list and reports the error', () async {
      final repo = _FakeRepository(23);
      final bloc = TransactionHistoryBloc(repository: repo);
      final first = _nextLoaded(bloc);
      bloc.add(const FetchTransactions());
      await first;

      repo.fail = true;
      final done = Completer<void>();
      bloc.add(RefreshTransactions(completer: done));
      await done.future;

      final state = bloc.state as TransactionHistoryLoaded;
      expect(state.transactions, hasLength(10));
      expect(state.totalCount, 23);
      expect(state.paginationError, isNotNull);
      await bloc.close();
    });
  });
}
