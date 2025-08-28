import 'package:amo/screens/logIn_screen.dart';
import 'package:amo/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:amo/widgets/custom_button.dart';

class onBoarding extends StatefulWidget {
  const onBoarding({super.key});

  @override
  State<onBoarding> createState() => _onBoardingState();
}

class _onBoardingState extends State<onBoarding> {
  bool isLoading = false;
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;

  final List<Map<String, String>> _slides = [
    {
      "image": "assets/images/slide1.png",
      "title": "Eat Healthy",
      "subtitle": "Maintaining good health should be the primary focus of everyone."
    },
    {
      "image": "assets/images/slide2.png",
      "title": "Healthy Recipes",
      "subtitle": "Browse thousands of healthy recipes from all over the world."
    },
    {
      "image": "assets/images/slide3.png",
      "title": "Track Your Health",
      "subtitle": "With amazing inbuilt tools you can track your progress."
    },
  ];
  @override
  Widget build(BuildContext context) {


    void initState() {
      super.initState();

      // ✅ Auto page slider
      _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
        if (_currentPage < _slides.length - 1) {
          _currentPage++;
        } else {
          _currentPage = 0; // loop back to first
        }

        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      });
    }


    @override
    void dispose() {
      _timer?.cancel();
      _pageController.dispose();
      super.dispose();
    }

    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: Column(
        children: [
          const SizedBox(height: 80),
          // ✅ Logo at top center
          Center(
            child: Image.asset(
              "assets/images/logo.png",
              height: 120,
              width: 120,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 40),

          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _slides.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      _slides[index]["image"]!,
                      height: 200,
                      width: 200,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _slides[index]["title"]!,
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30.0),
                      child: Text(
                        _slides[index]["subtitle"]!,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 10),
           Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_slides.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  height: 10,
                  width: _currentPage == index ? 20 : 10,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? const Color(0xFFFF8473)
                        : const Color(0xFFFFC0B8),
                    borderRadius: BorderRadius.circular(5),
                  ),
                );
              }),
            ),


          const SizedBox(height: 30),

          Padding(
            padding: const EdgeInsets.only(bottom: 30,left: 20,right: 20),
            child: SizedBox(
              height: 70,
              width: 290,
              child: CustomButton(
                text: "Get Started",
                buttonTextSize: 20,
                fontFamily: 'Inter',
                backgroundColor: const Color(0xFF6FA636),
                textColor: Colors.white,
                borderColor: const Color(0xFF6FA636),
                borderRadius: 15,
                isLoading: isLoading,
                onPressed: () async {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SignIn()));
                  // setState(() => isLoading = true);
                  // await Future.delayed(const Duration(seconds: 2));
                  // setState(() => isLoading = false);
                },
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(text: 'Already have an Account?', fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis, maxLines: 2),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignIn()));
                    },
                    child: CustomText(text: 'Sign In', fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6FA636), textAlign: TextAlign.center, overflow: TextOverflow.ellipsis, maxLines: 1)),
              ),
            ],

          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

