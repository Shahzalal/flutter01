import 'package:flutter/material.dart';
import 'package:flutter_01/widget/summary_card.dart';
import 'package:flutter_01/widget/transaction_list.dart';

import '../widget/add_transaction.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Expense Tracker App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SummaryCard(),
            Expanded(child: TransactionList()),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        showModalBottomSheet(context: context, builder: (_){
          return AddTransaction();
        });
      },child: Icon(Icons.add),),
    );
  }
}
