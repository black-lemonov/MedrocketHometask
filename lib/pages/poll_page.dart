import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medrocket_home_task/blocs/poll_bloc.dart';

class PollPage extends StatelessWidget {
  const PollPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<PollBloc, int>(
          builder: (context, state) {
            return Text(
              "$state %",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            );
          },
        ),
      ),
    );
  }
}
