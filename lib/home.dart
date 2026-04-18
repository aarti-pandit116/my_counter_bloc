import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_counter_bloc/bloc/counter_bloc.dart';
import 'package:my_counter_bloc/inc_dec_page.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    //not needed
    // final counterCubit = BlocProvider.of<CounterCubit>(context);
    // final counterBloc = BlocProvider.of<Counter Bloc>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Home"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            //For Bloc
            BlocBuilder<CounterBloc, int>(
              // If we already define above bloc/cubit, then we don't need to define below
              // bloc: counterBloc,
              builder: (context, counter) {
                return Text(
                  "$counter",
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              },
            ),

            //For Cubit
            // BlocBuilder<CounterCubit, int>(
            //   bloc: counterCubit,
            //   builder: (context, counter) {
            //     return Text(
            //       "$counter",
            //       style: Theme.of(context).textTheme.headlineMedium,
            //     );
            //   },
            // ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: .end,
        spacing: 8,
        children: [
          FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const IncDecPage()),
              );
            },
            tooltip: 'Next Page',
            child: const Icon(Icons.navigate_next),
          ),
        ],
      ),
    );
  }
}
