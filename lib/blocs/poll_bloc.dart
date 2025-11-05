import 'package:flutter_bloc/flutter_bloc.dart';

class PollBloc extends Bloc<PollReceivedEvent, int> {
  PollBloc(super.initialState) {
    on<PollReceivedEvent>((event, emit) {
      emit(event.fillPercentage);
    });
  }
}

class PollReceivedEvent {
  const PollReceivedEvent(this.fillPercentage)
    : assert(fillPercentage >= 0),
      assert(fillPercentage <= 100);

  final int fillPercentage;
}
