import 'dart:math';

import 'package:medrocket_home_task/model/poll.dart';

abstract class PollRepository {
  Future<Poll> fetchPoll();
}

class MockPollRepository extends PollRepository {
  @override
  Future<Poll> fetchPoll() async {
    await Future.delayed(Duration(seconds: 2));
    return Poll(fillPercentage: Random().nextInt(101));
  }
}
