import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medrocket_home_task/blocs/poll_bloc.dart';
import 'package:medrocket_home_task/blocs/poll_state.dart';
import 'package:medrocket_home_task/repository/poll_repository.dart';

import 'pages/poll_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final PollRepository mockRepository = MockPollRepository();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) =>
            PollBloc(InitialPollState(), repository: mockRepository),
        child: PollPage(),
      ),
    );
  }
}
