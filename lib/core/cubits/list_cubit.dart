import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/base_response.dart';
import '../../features/componnents/month_bar.dart';
import '../constants.dart';
import '../network/error_handler.dart';

part 'list_state.dart';

// What every list screen does: pages, search, filters, refresh and delete.
// A feature's cubit says only where its data comes from.
abstract class ListCubit<T> extends Cubit<ListState> {
  ListCubit() : super(ListInitState());

  List<T> items = [];
  int totalCount = 0;
  String search = '';
  Map<String, dynamic> filters = {};

  int _currentPage = 1;
  bool _hasNext = true;
  int _requestId = 0;

  Future<Either<Failure, BaseResponse<List<T>>>> fetchPage(
    Map<String, dynamic> query,
  );

  Future<Either<Failure, BaseResponse<bool>>> deleteItem(T item);

  Future<void> getAll({bool loadMore = false}) async {
    if (loadMore &&
        (state is ListLoading || state is PaginationLoading || !_hasNext)) {
      return;
    }
    // A newer search replaces the one in flight; its late response is ignored.
    final requestId = ++_requestId;
    if (loadMore) {
      emit(PaginationLoading());
    } else {
      _currentPage = 1;
      _hasNext = true;
      emit(ListLoading());
    }
    final result = await fetchPage({
      'pageIndex': _currentPage,
      'pageSize': Constants.pageSize,
      if (search.isNotEmpty) 'search': search,
      ...filters,
    });
    if (isClosed || requestId != _requestId) return;
    result.fold(
      (l) {
        // The pages already on the screen stay there
        emit(loadMore ? ListLoaded() : ListError(error: l.message));
      },
      (r) {
        if (!loadMore) items = [];
        items.addAll(r.data ?? []);
        totalCount = r.pagination?.totalCount ?? items.length;
        _hasNext = r.pagination?.hasNextPage ?? false;
        if (_hasNext) _currentPage++;
        emit(ListLoaded());
      },
    );
  }

  void onSearch(String text) {
    search = text.trim();
    getAll();
  }

  // A null value removes the filter
  void setFilter(String key, dynamic value) {
    if (value == null) {
      filters.remove(key);
    } else {
      filters[key] = value;
    }
    getAll();
  }

  // The lists that show one month at a time
  DateTime month = DateTime.now();

  void setMonth(DateTime value) {
    month = value;
    filters.addAll(MonthBar.query(value));
    getAll();
  }

  Future<void> delete(T item) async {
    final result = await deleteItem(item);
    if (isClosed) return;
    result.fold((l) => emit(ListActionError(error: l.message)), (r) {
      emit(ListActionSuccess(message: r.message ?? ''));
      getAll();
    });
  }
}
