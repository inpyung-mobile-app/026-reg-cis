import 'package:flutter/material.dart';

import 'dart:math';

import 'package:test_1/pages/B_home.dart';

class MovePage extends StatefulWidget {
  final DateTime birth;  //생일 정보
  final Map card;   //카드 정보

  const MovePage({super.key, required this.birth, required this.card});

  @override
  State<MovePage> createState() => _MovePageState();
}

class _MovePageState extends State<MovePage> {
  bool moved = false;  // false면 처음 모습, true면 이동한 모습

  @override
  void initState() {    // 1.5초 뒤 moved를 true로 바꿔줌
    super.initState();
    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted)
      setState(()=> moved = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final card = widget.card;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          //가운데 위 로고
          AnimatedPositioned(   // 위치와 크기가 바뀌면 천천히 이동함
            duration: Duration(milliseconds: 700),
            curve: Curves.easeInOut,
            left: moved ? 155 : (w - 90) / 2,
            top: moved ? 46 : 40,
            width: 65,
            child: Image.asset('assets/graphic.png'),
          ),
          //로고 아래 카드 번호와 이름
          Positioned(
            left: 0,
            right: 0,
            top: 126,
            child: AnimatedOpacity(
              duration: Duration(milliseconds: 300),
              opacity: moved ? 0 : 1,
              child: Text(
                '${card['number']}번 ${card['name']}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'NanumMyeongjo',
                  color: Colors.white,
                  fontSize: 17,
                ),
              ),
            ),
          ),
          //가운데 카드 그림
          AnimatedPositioned(
            duration: Duration(milliseconds: 1200),
            curve: Curves.easeOutCubic,
            left: moved ? 35 : (w - 218) / 2,
            top: moved ? 49 : 269,
            width: moved ? 110 : 218,
            height: moved ? 157 : 311,
            child: TweenAnimationBuilder<double>(  // y축으로 회전 시켜줌
              duration: Duration(milliseconds: 1200),
              curve: Curves.easeOutCubic,
              tween: Tween(begin: 0, end: moved ? -2 * pi : 0.0),
              builder: (_, a, child) => Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.002)
                  ..rotateY(a),
                child: child,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/tarot_cards/${card['image']}',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            left: 163,
            top: 98,
            right: 0,
            child: AnimatedOpacity(  // moved에 따라 투명도를 천천히 바꿈
              duration: Duration(milliseconds: 600),
              opacity: moved ? 1 : 0,
              child: Text(
                '${widget.birth.year}년 ${widget.birth.month}월 ${widget.birth.day}일생,'
                '\n\n당신의 소울카드는\n${card['number']}번 ${card['name']} 입니다.',
                style: TextStyle(
                  fontFamily: 'NanumMyeongjo',
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.8,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          //moved가 true가 되면 나타나는 소울카드 설명
          Positioned(
            left: 16,
            right: 16,
            top: 278,
            child: AnimatedOpacity(
              duration: Duration(milliseconds: 600),
              opacity: moved ? 1 : 0,
              child: Text(
                // 글에 \n이 있으면 그대로, 없으면 쉼표와 마침표 뒤에서 줄바꿈
                card['storytelling'].contains('\n')
                    ? card['storytelling']
                    : card['storytelling'].replaceAll('. ', '.\n'),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'NanumMyeongjo',
                  color: Colors.white,
                  fontSize: 15,
                  letterSpacing: -0.3,
                  height: 2.3,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 80,
            child: AnimatedOpacity(
              duration: Duration(milliseconds: 600),
              opacity: moved ? 1 : 0,
              child: GestureDetector(   // moved일 때만 눌려서 홈으로 가게 해줌
                onTap: moved ? () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => BHome()),
                  (r) => false) : null,
                child: Container(
                  width: 52.3,
                  height: 52.3,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white),
                  ),
                  child: Icon(Icons.close, color: Colors.white, size: 30),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
