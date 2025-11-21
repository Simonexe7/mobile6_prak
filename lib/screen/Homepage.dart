import 'package:flutter/material.dart';
import 'package:prak_mobile/widget/gridView.dart';
import 'package:prak_mobile/widget/listView.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, 
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Katalog Wisata",),
          backgroundColor: Colors.blue,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: "List View",),
              Tab(icon: Icon(Icons.grid_on), text: "Grid View",),
            ]
          ),
        ),
        body: TabBarView(
          children: [
            BuildListView(),
            BuildGridView(),
          ]
        ),
      )
    );
  }
}