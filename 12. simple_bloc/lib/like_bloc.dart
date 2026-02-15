import 'package:flutter_bloc/flutter_bloc.dart';

// Events
abstract class LikeEvent {}

class LikePressed extends LikeEvent {}

// States
class LikeState {
  final int likes;
  LikeState(this.likes);
}

// BLoC
class LikeBloc extends Bloc<LikeEvent, LikeState> {
  LikeBloc() : super(LikeState(0)) {
    // print("hi");
    // print(state.likes);
    on<LikePressed>((event, emit) {
      // print(state.likes);
      emit(LikeState(state.likes + 1));
      // print(state.likes);
    });
  }
}
 