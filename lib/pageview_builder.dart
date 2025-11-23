import 'dart:async';
import 'package:flutter/material.dart';
import 'package:internship_asessment/static%20data/static_data.dart';

class PageviewBuilder extends StatefulWidget {
  const PageviewBuilder({super.key});

  @override
  State<PageviewBuilder> createState() => _PageviewBuilderState();
}

class _PageviewBuilderState extends State<PageviewBuilder> {
  final PageController _controller = PageController();
  int currentPage = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 3), (Timer t) {
      if (currentPage < ads.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }

      _controller.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: PageView.builder(
        controller: _controller,
        itemCount: ads.length,
        itemBuilder: (ctx, index) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.black,
            ),
            child: SizedBox(
              child: ads[index].image,
            ),
          );
        },
      ),
    );
  }
}
