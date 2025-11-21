import 'package:flutter/material.dart';
import 'package:prak_mobile/model/Wisata.dart';
import 'package:prak_mobile/screen/detailPage.dart';

class BuildListView extends StatelessWidget {
  const BuildListView({super.key});

  @override
  Widget build(BuildContext context) {
    var wisata = Wisata();
    return ListView.builder(
      itemCount: wisata.data.length,
      itemBuilder: (context, index) {
        final item = wisata.data[index];
        return Padding(
          padding: const EdgeInsets.all(12),
          child: ListTile(
            leading: Image.asset(item['image']!, width: 100, height: 100, fit: BoxFit.cover,),
            title: Text(item['title']!, style: TextStyle(fontWeight: FontWeight.bold),),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    itemTitle: item['title']!,
                    image: item['image']!,
                    desc: item['description']!,
                  ),
                )
              );
            },
          ),
        );
      },
    );
  }
}