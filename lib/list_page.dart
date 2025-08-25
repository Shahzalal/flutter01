import 'package:flutter/material.dart';
import 'package:flutter_01/list_map_provider.dart';
import 'package:provider/provider.dart';

import 'add_data_page.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('List'), centerTitle: true),
      body: Consumer<ListMapProvider>(
        builder: (cxt, listMapProvider, __) {
          final allData = listMapProvider.getData();
          return allData.isNotEmpty
              ? ListView.builder(
                  itemCount: allData.length,
                  itemBuilder: (_, int index) {
                    return ListTile(
                      title: Text('${allData[index]['Name']}'),
                      subtitle: Text('${allData[index]['Mobile']}'),
                      trailing: SizedBox(
                        width: 100,
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                context.read<ListMapProvider>().updateData({
                                  "Name": "Shahzalal Khan Szk",
                                  "Mobile": "01782922922",
                                }, index);
                              },
                              icon: Icon(Icons.edit, color: Colors.green),
                            ),
                            IconButton(
                              onPressed: () {
                                context.read<ListMapProvider>().deleteData(index);
                              },
                              icon: Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
              : Center(child: Text('No Data'));
        },
      ),
      // floatingActionButton: Consumer<ListMapProvider>(
      //   builder: (cxt, listMapProvider, __) {
      //     return FloatingActionButton(onPressed: (){
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddDataPage()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
