import 'package:medrocket_home_task/model/poll.dart';

sealed class PollState {}

final class InitialPollState extends PollState {}

final class LoadingPollState extends PollState {}

final class PollLoadedState extends PollState {
  PollLoadedState({required this.poll});

  final Poll poll;
}
