import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyImageSlider()));
}

class MyImageSlider extends StatefulWidget {
  const MyImageSlider({super.key});

  @override
  State<MyImageSlider> createState() => _MyImageSliderState();
}

class _MyImageSliderState extends State<MyImageSlider> {
  final List<String> imgList = [
    'https://cdn.rnudah.com/image_hd/plain/f3f7688773b47a0ee872c07edef7a457-2981103919646549787.jpg',
    'https://cdn.rnudah.com/image_hd/plain/316073f4745b1be44948b7ccbf2fb5ab-2981103920804374299.jpg',
    'images/m8,2.jpeg',
    'images/m8,3.jpeg',
    'images/m8,4.jpeg',
    'images/m8,5.jpeg',
    'images/m8,6.jpeg',
    'images/m8,7.jpeg',
    'images/m8,8.jpeg',
    'images/m8,9.jpeg',
    'images/m8,10.jpeg',
    'images/m8,11.jpeg',
    'images/m8,12.jpeg',
    'images/m8,13.jpeg',
    'images/m8,14.jpeg',
    'images/m8,15.jpeg',
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        toolbarHeight: 80,
        centerTitle: true,

        title: Padding(
          padding: const EdgeInsets.only(top: 50),
          child: Text(
            "BMW M8 COMPETITIONS",
            style: TextStyle(
              color: Colors.grey[700],
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
        ),
      ),

      body: Column(
        children: [
          const SizedBox(height: 30),

          CarouselSlider(
            options: CarouselOptions(
              height: 250.0,
              autoPlay: true,
              enlargeCenterPage: true,
              aspectRatio: 16 / 9,
              autoPlayCurve: Curves.fastOutSlowIn,
              enableInfiniteScroll: true,
              autoPlayAnimationDuration: const Duration(milliseconds: 1000),
              viewportFraction: 0.8,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
            items: imgList.map((item) => Container(
              margin: const EdgeInsets.all(5.0),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                child: item.startsWith('http')
                    ? Image.network(
                  item,
                  fit: BoxFit.cover,
                  width: 1000,
                )
                    : Image.asset(
                  item,
                  fit: BoxFit.cover,
                  width: 1000,
                ),
              ),
            )).toList(),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: imgList.asMap().entries.map((entry) {
              bool isSelected = _currentIndex == entry.key;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: isSelected ? 24.0 : 8.0,
                height: 8.0,
                margin: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 4.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.0),
                  color: Colors.grey.withOpacity(isSelected ? 0.9 : 0.4),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
