import 'package:flutter/material.dart';
import 'package:riverpod_tutorial/core/widgets/whitespace/white_space.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../core/resolution/image_res.dart';
import '../../../core/widgets/Text/fading_text.dart';
import '../../../core/widgets/onboardingHeaderText/big_text.dart';
import '../../../routes/route_names.dart';

/*
* image
* title
* sub title
* skip button
* swipe indicator
* */
class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}



class _OnboardingScreen1State extends State<OnboardingScreen1> {

  final pageController = PageController();

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: Color(0xffC67C4E),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            PageView(
              controller: pageController,
              children: [

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(ImageRes.toDo),
                      WhiteSpace(height: 100),
                      BigText(text: "ToDo with Riverpod", size: 30,),
                      WhiteSpace(height: 12),
                      Text(
                        "Welcome!!! Do you want to do a clear super fast with ToDo",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                        ),

                      ),

                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(ImageRes.toDo),
                      WhiteSpace(height: 100),
                      BigText(text: "ToDo with Riverpod", size: 30,),
                      WhiteSpace(height: 12),
                      Text(
                        "Welcome!!! Do you want to do a clear super fast with ToDo",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                        ),

                      ),


                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(

                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, RouteNames.homeScreen);},
                        icon: Icon(Icons.chevron_right_rounded),
                      ),
                      WhiteSpace(width: 10,),
                      FadingText(text: 'skip', color: Color(0xFFFFFFFF),fontSize:18,fontWeight: FontWeight.w600,),


                    ],
                  ),

                 SmoothPageIndicator(controller: pageController, count: 2)
                ],
              ),
            ),
          ]
        ),
      ),
    );
  }
}
