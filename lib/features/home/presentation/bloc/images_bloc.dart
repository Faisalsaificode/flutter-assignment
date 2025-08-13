import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home/data/picsum_repository.dart';
import '../../../home/models/picsum_image.dart';

sealed class ImagesEvent {}
class ImagesFetchRequested extends ImagesEvent {
  final int limit;
  ImagesFetchRequested({this.limit = 10});
}

sealed class ImagesState {
  const ImagesState();
}
class ImagesInitial extends ImagesState {}
class ImagesLoading extends ImagesState {}
class ImagesLoaded extends ImagesState {
  final List<PicsumImage> items;
  const ImagesLoaded(this.items);
}
class ImagesError extends ImagesState {
  final String message;
  const ImagesError(this.message);
}

class ImagesBloc extends Bloc<ImagesEvent, ImagesState> {
  final PicsumRepository _repo;
  ImagesBloc(this._repo) : super(ImagesInitial()) {
    on<ImagesFetchRequested>(_onFetch);
  }

  Future<void> _onFetch(
      ImagesFetchRequested event, Emitter<ImagesState> emit) async {
    emit(ImagesLoading());
    try {
      final items = await _repo.getImages(limit: event.limit);
      emit(ImagesLoaded(items));
    } catch (e) {
      emit(ImagesError(e.toString()));
    }
  }
}
