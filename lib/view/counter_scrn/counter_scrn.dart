import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state_management/controller/counter_scrn_controller.dart';

class CounterScrn extends StatefulWidget {
  const CounterScrn({super.key});

  @override
  State<CounterScrn> createState() => _CounterScrnState();
}

class _CounterScrnState extends State<CounterScrn> {
  String name = "sourav";
  int count = 0;

  @override
  Widget build(BuildContext context) {
    final screenState = context.watch<CounterScrnController>();
    //
    //
    final screenProvider = context.read<CounterScrnController>();
    print("rebuild");
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        child: Icon(Icons.add),
        onPressed: () {
          screenProvider.incrementCounter(); //function
        },
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("helloo $name"),
            Consumer<CounterScrnController>(
              builder: (context, providerObj, child) => Text(
                providerObj.count.toString(),
                style: TextStyle(
                    color: const Color.fromARGB(255, 7, 48, 81),
                    fontWeight: FontWeight.bold,
                    fontSize: 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
