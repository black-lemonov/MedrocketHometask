import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medrocket_home_task/blocs/poll_event.dart';
import 'package:medrocket_home_task/blocs/poll_state.dart';
import 'package:medrocket_home_task/repository/poll_repository.dart';

class PollBloc extends Bloc<PollFetchedEvent, PollState> {
  PollBloc(super.initialState, {required this.repository}) {
    on<PollFetchedEvent>((event, emit) async {
      emit(LoadingPollState());
      final poll = await repository.fetchPoll();
      emit(PollLoadedState(poll: poll));
    });
  }

  final PollRepository repository;
}
