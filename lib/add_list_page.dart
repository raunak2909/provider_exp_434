import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'list_provider.dart';

class AddListPage extends StatelessWidget {
  const AddListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Data'),
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          context.read<ListProvider>().addData(newData: {
            "title" : "New Note",
            "desc" : "New Note Description",
          });
          Navigator.pop(context);
        }, child: Text('Add')),
      ),
    );
  }
}
