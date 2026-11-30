import 'package:flutter/material.dart';

class MovePage extends StatelessWidget {
  final DateTime birth;
  final Map card;
  const MovePage({super.key, required this.birth, required this.card});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          //가운데 위 로고
          Positioned(left: (w - 60) / 2, top: 72,width: 60,child: Image.asset('assets/graphic.png')),
          //로고 아래 카드 번호와 이름
          Positioned(
            left: 0,
            right: 0,
            top: 126,
            child: Text('${card['number']}번 ${card['name']}',textAlign: TextAlign.center,
          style: TextStyle(fontFamily: 'NanumMyeongjo',color: Colors.white,fontSize: 17),),
          ),
          //가운데 카드 그림
          Positioned(left: (w - 218) / 2,
          top: 269,
          width: 218,
          height: 311,
          child: ClipRRect(borderRadius: BorderRadiusGeometry.circular(8),
          child: Image.asset('assets/tarot_cards/${card['image']}',
          fit: BoxFit.cover,),),)
        ],
      )
    );
  }
}