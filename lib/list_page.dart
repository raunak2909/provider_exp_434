import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_exp_434/add_list_page.dart';
import 'package:provider_exp_434/list_provider.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('List')),
      body: Consumer<ListProvider>(
        builder: (context, provider, _) {
          return provider.getData().isNotEmpty
              ? ListView.builder(
                  itemCount: provider.getData().length,
                  itemBuilder: (_, index) {
                    Map<String, dynamic> eachData = provider.getData()[index];
                    return Card(
                      child: ListTile(
                        title: Text(eachData["title"]),
                        subtitle: Text(eachData["desc"]),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () {
                                context.read<ListProvider>().updateData(updatedData: {
                                  "title" : "Update Note",
                                  "desc" : "Update Note Description",
                                }, index: index);
                              },
                              icon: Icon(Icons.edit),
                            ),

                            IconButton(
                              onPressed: () {
                                context.read<ListProvider>().deleteData(index: index);
                              },
                              icon: Icon(Icons.delete, color: Colors.red,),
                            ),

                          ],
                        ),
                      ),
                    );
                  },
                )
              : Center(child: Text('No Data yet!'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddListPage()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
