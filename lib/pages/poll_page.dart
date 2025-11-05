import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medrocket_home_task/blocs/poll_bloc.dart';
import 'package:medrocket_home_task/blocs/poll_event.dart';
import 'package:medrocket_home_task/blocs/poll_state.dart';

class PollPage extends StatelessWidget {
  const PollPage({super.key});

  @override
  Widget build(BuildContext context) {
    final PollBloc bloc = context.read<PollBloc>();
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: BlocBuilder<PollBloc, PollState>(
              builder: (context, state) {
                switch (state) {
                  case LoadingPollState():
                    return CircularProgressIndicator(color: Colors.blueAccent);
                  case PollLoadedState():
                    return Text(
                      "Опросник пройден на ${state.poll.fillPercentage} %",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    );
                  case InitialPollState():
                    return Text(
                      'Нажмите "Загрузить" для получения опросника',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    );
                }
              },
            ),
          ),
          SizedBox(height: 10),
          TextButton(
            onPressed: () {
              bloc.add(PollFetchedEvent());
            },
            child: Text("Загрузить"),
          ),
        ],
      ),
    );
  }
}
