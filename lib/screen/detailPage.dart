import 'package:flutter/material.dart';
import 'package:prak_mobile/widget/detailCard.dart';

class DetailPage extends StatelessWidget {
  final String itemTitle;
  final String image;
  final String desc;
  const DetailPage({
    super.key,
    required this.itemTitle,
    required this.image,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Wisata'),
        backgroundColor: Colors.blue,
      ),
      body: DetailCard(itemTitle: itemTitle, image: image, desc: desc)
    );
  }
}