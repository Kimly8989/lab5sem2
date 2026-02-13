import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/counter_model.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<CounterModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Profile Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Shared Counter", style: TextStyle(fontSize: 22)),
            Text(
              counter.count.toString(),
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: counter.increment,
              child: const Text("Increase"),
            ),

            ElevatedButton(
              onPressed: counter.decrement,
              child: const Text("Decrease"),
            ),
          ],
        ),
      ),
    );
  }
}
