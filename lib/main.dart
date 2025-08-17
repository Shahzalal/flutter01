import 'package:flutter/material.dart';
import 'package:flutter_01/size_config.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Responsive Code'),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          height: SizeConfig.hs(300),
          width: SizeConfig.ws(300),
          decoration: BoxDecoration(
            color: Colors.red
          ),
          child: Text('Shahzalal Khan',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize:SizeConfig.fs(20)),),
          
        ),
      ),
    );
  }
}


