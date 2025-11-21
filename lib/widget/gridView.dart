import 'package:flutter/material.dart';
import 'package:prak_mobile/model/Wisata.dart';
import 'package:prak_mobile/screen/detailPage.dart';

class BuildGridView extends StatelessWidget {
  const BuildGridView({super.key});

  @override
  Widget build(BuildContext context) {
    var wisata = Wisata();
    return GridView.builder(
      itemCount: wisata.data.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ), 
      itemBuilder: (context, index) {
        final item = wisata.data[index];
        return Padding(
          padding: EdgeInsets.all(12),
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    itemTitle: item['title']!,
                    image: item['image']!,
                    desc: item['description']!,
                  ),
                ),
              );
            },
            child: Card(
              elevation: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Image.asset(item['image']!, 
                      fit: BoxFit.cover,
                    )
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      item['title']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}