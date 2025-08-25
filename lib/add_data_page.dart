import 'package:flutter/material.dart';
import 'package:flutter_01/list_map_provider.dart';
import 'package:provider/provider.dart';

class AddDataPage extends StatelessWidget {
  const AddDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Note'), centerTitle: true),
      body: Center(
        child: IconButton(
          onPressed: () {
            context.read<ListMapProvider>().addData({
              "Name": "Shahzalal Khan",
              "Mobile": "01782922922",
            });
          },
          icon: Icon(Icons.add),
        ),
      ),
    );
  }
}
