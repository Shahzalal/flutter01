import 'package:flutter/material.dart';
import 'package:flutter_01/list_page.dart';
import 'package:flutter_01/provider_data.dart';
import 'package:provider/provider.dart';

import 'list_map_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        ChangeNotifierProvider(create: (_) => ListMapProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ListPage());
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Provider"), backgroundColor: Colors.green),
      body: Center(
        child: Consumer<CounterProvider>(
          builder: (cxt, counterProvider, child) {
            return Text(
              '${counterProvider.count}',
              style: TextStyle(fontSize: 30),
            );
          },
        ),
      ),
      floatingActionButton: Consumer<CounterProvider>(
        builder: (cxt, counterProvider, child) {
          return FloatingActionButton(
            onPressed: () {
              counterProvider.increment();
            },
            backgroundColor: Colors.green,
            child: Icon(Icons.add),
          );
        },
      ),
    );
  }
}
