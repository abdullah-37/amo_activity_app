import 'package:amo/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class articleScreen extends StatefulWidget {
  const articleScreen({super.key});

  @override
  State<articleScreen> createState() => _articleScreenState();
}

class _articleScreenState extends State<articleScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Article'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Image.asset("assets/images/settings.png"),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Color(0xFFB4E7FD),
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: AssetImage("assets/images/health.png"),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Color(0xFFFFF9B2),
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: AssetImage("assets/images/fasting.png"),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Color(0xFFF2FFB8),
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: AssetImage("assets/images/nutrition.png"),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Color(0xFFC4FFC9),
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: AssetImage("assets/images/lorem.png"),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                CustomText(
                  text: 'Health',
                  fontSize: 24,
                  color: Colors.black,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  fontFamily: "JosefinSans",
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Container(
                    height: 155,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        fit: BoxFit.contain,
                        alignment: Alignment.topLeft,
                        image: AssetImage("assets/images/cont_img.png"),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 10,
                        right: 10,
                        top: 15,
                        bottom: 15,
                      ),
                      child: Column(
                        children: [
                          CustomText(
                            text: 'Lorem ipsum dolor sit amet, consectetur',
                            fontWeight: FontWeight.bold,
                            fontFamily: "JosefinSans",
                            fontSize: 16,
                            color: Colors.black,
                            overflow: TextOverflow.visible,
                            maxLines: 2,
                          ),
                          SizedBox(height: 10),
                          CustomText(
                            text:
                                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed',
                            fontWeight: FontWeight.bold,
                            fontFamily: "JosefinSans",
                            fontSize: 16,
                            color: Color(0xFF808080),
                            overflow: TextOverflow.visible,
                            maxLines: 2,
                          ),
                          SizedBox(height: 10),
                          Image.asset("assets/images/like.png"),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
