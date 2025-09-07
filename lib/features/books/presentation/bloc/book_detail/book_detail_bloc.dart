import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:exibook_app/features/books/domain/entities/book_detail.dart';
import 'package:exibook_app/features/books/domain/usecases/get_book_detail.dart';

part 'book_detail_event.dart';
part 'book_detail_state.dart';

class BookDetailBloc extends Bloc<BookDetailEvent, BookDetailState> {
  final GetBookDetail _getBookDetail;

  BookDetailBloc({required GetBookDetail getBookDetail})
      : _getBookDetail = getBookDetail,
        super(BookDetailInitialState()) {
    on<FetchBookDetailEvent>(_onFetchBookDetailEventEmitted);
  }

  Future<void> _onFetchBookDetailEventEmitted(event, emit) async {
    emit(BookDetailLoadingState());
    try {
      final detail = await _getBookDetail.call(event.slug);
      emit(BookDetailLoadedState(detail: detail));
    } catch (e) {
      emit(BookDetailErrorState(message: e.toString()));
    }
  }
}
