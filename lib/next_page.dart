import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'counter_provider.dart';

class NextPage extends StatelessWidget {
  const NextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Next Page'),
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          context.read<CounterProvider>().increment();
        }, child: Icon(Icons.add)),
      ),
    );
  }
}
