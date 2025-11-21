import 'package:flutter/material.dart';

class DetailCard extends StatelessWidget {
  final String itemTitle;
  final String image;
  final String desc;
  const DetailCard({
    super.key,
    required this.itemTitle,
    required this.image,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 250, child: Image.asset(image, fit: BoxFit.cover, width: double.infinity,)),
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              children: [
                Text(itemTitle ,style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
                SizedBox(height: 10,),
                Text(desc)
              ],
            )
          )
          
        ],
      ),
    );
  }
}