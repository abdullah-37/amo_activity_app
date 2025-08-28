import 'package:amo/screens/set_goals.dart';
import 'package:amo/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';

class profileScreen extends StatefulWidget {
  const profileScreen({super.key});

  @override
  State<profileScreen> createState() => _profileScreenState();
}

class _profileScreenState extends State<profileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 40),

              // First two texts aligned to start
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        fontFamily: 'Inter',
                        text: 'Profile Set Up',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF03314B),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      SizedBox(height: 4),
                      CustomText(
                        text: 'Add your details 1 of 3',
                        fontFamily: 'Inter',
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFB7BCCA),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Center this title
              CustomText(
                text: 'Add Your Details',
                fontSize: 30,
                fontFamily: 'Inter',
                fontWeight: FontWeight.bold,
                color: Color(0xFF03314B),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),

              SizedBox(height: 10),

              // Center the avatar
              Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(
                    radius: 65,
                    backgroundImage: AssetImage("assets/images/avatar.png"),
                  ),
                  Positioned(
                    bottom: -10,
                    child: Image.asset(
                      "assets/images/delete.png",
                      width: 40,
                      height: 40,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 30),

              // Center the button
              CustomButton(
                text: 'Change Picture',
                fontFamily: 'Inter',
                fontWeight: FontWeight.bold,
                buttonTextSize: 18,
                onPressed: () {
                  // Handle sign in logic
                },
                isLoading: false,
                textColor: Colors.white,
                height: 52,
                width: 144,
                backgroundColor: const Color(0xFF6FA636),
                borderColor: Colors.transparent,
                borderRadius: 15,
              ),

              SizedBox(height: 20),

              // Age text aligned to start
              Padding(
                padding: const EdgeInsets.only(left: 25, right: 25),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: CustomText(
                        text: 'Age',
                        textAlign: TextAlign.start,
                        fontSize: 16,
                        color: Colors.black,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 5),
                    CustomTextField(
                      controller: TextEditingController(),
                      hintText: "Age",
                      bgColor: Colors.white54,
                      hintTextColor: Color(0xFFB7BCCA),
                      color: Colors.grey.shade200,
                      borderRadius: 25,
                      keyboardType: TextInputType.number,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: CustomText(
                        text: 'Gender',
                        textAlign: TextAlign.start,
                        fontSize: 16,
                        color: Colors.black,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 5),
                    CustomTextField(
                      controller: TextEditingController(),
                      hintText: "Gender",
                      hintTextColor: Color(0xFFB7BCCA),
                      bgColor: Colors.white54,
                      color: Colors.grey.shade200,
                      borderRadius: 25,
                      keyboardType: TextInputType.number,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: CustomText(
                        text: 'Height',
                        textAlign: TextAlign.start,
                        fontSize: 16,
                        color: Colors.black,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 5),
                    CustomTextField(
                      controller: TextEditingController(),
                      hintText: "Height",
                      hintTextColor: Color(0xFFB7BCCA),
                      bgColor: Colors.white54,
                      color: Colors.grey.shade200,
                      borderRadius: 25,
                      keyboardType: TextInputType.number,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: CustomText(
                        text: 'Weight',
                        textAlign: TextAlign.start,
                        fontSize: 16,
                        color: Colors.black,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 5),
                    CustomTextField(
                      controller: TextEditingController(),
                      hintText: "Weight",
                      bgColor: Colors.white54,
                      hintTextColor: Color(0xFFB7BCCA),
                      color: Colors.grey.shade200,
                      borderRadius: 25,
                      keyboardType: TextInputType.number,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: CustomText(
                        text: 'Health Goals',
                        textAlign: TextAlign.start,
                        fontSize: 16,
                        color: Colors.black,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 5),
                    CustomTextField(
                      controller: TextEditingController(),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.all(17.0),
                        child: Image.asset(
                          "assets/images/dropicon.png",
                          height: 4,
                          width: 4,
                        ),
                      ),
                      hintText: "Goals ",
                      bgColor: Colors.white54,
                      hintTextColor: Color(0xFFB7BCCA),
                      color: Colors.grey.shade200,
                      borderRadius: 25,
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 25,
                      ),
                      child: SizedBox(
                        height: 52,
                        width: 310,
                        child: CustomButton(
                          text: 'Next',
                          buttonTextSize: 23,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.bold,
                          backgroundColor: Color(0xFF6FA636),
                          textColor: Colors.white,
                          borderColor: Colors.transparent,
                          borderRadius: 15,
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => GoalsPage(),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
