import 'package:amo/screens/logIn_screen.dart';
import 'package:amo/screens/profile_screen.dart';
import 'package:amo/widgets/custom_text.dart';
import 'package:amo/widgets/custom_textfield.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

import '../widgets/custom_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController datecontroller = TextEditingController();

  bool isChecked = false;
  Country selectedCountry = Country(
    phoneCode: "92",
    countryCode: "PK",
    e164Sc: 0,
    geographic: true,
    level: 1,
    name: "Pakistan",
    example: "Pakistan",
    displayName: "Pakistan",
    displayNameNoCountryCode: "PK",
    e164Key: "",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 60),
              IconButton(onPressed: () {}, icon: const Icon(Icons.arrow_back)),
              const SizedBox(height: 30),
              CustomText(
                text: 'Register',
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: Colors.black,
                textAlign: TextAlign.start,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              SizedBox(height: 15),
              CustomText(
                text: 'Create an account to continue!',
                fontSize: 12,
                color: Color(0xFF6C7278),
                textAlign: TextAlign.start,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              const SizedBox(height: 15),
              CustomTextField(
                controller: TextEditingController(),
                // 👈 reuse same controller
                hintText: "Enter your name",
                bgColor: Colors.white54,
                color: Colors.grey.shade200,
                keyboardType: TextInputType.name,
                borderRadius: 10,
              ),
              const SizedBox(height: 15),

              CustomTextField(
                controller: TextEditingController(),
                // 👈 reuse same controller
                hintText: "Enter your email",
                bgColor: Colors.white54,
                color: Colors.grey.shade200,
                keyboardType: TextInputType.emailAddress,
                borderRadius: 10,
              ),
              const SizedBox(height: 15),

              CustomTextField(
                controller: TextEditingController(),
                hintText: "Enter your password",
                bgColor: Colors.white54,
                suffixIcon: Image.asset(
                  "assets/images/eye.png",
                  height: 18,
                  width: 18,
                ),
                keyboardType: TextInputType.visiblePassword,
                borderRadius: 10,
              ),
              const SizedBox(height: 15),
              GestureDetector(
                onTap: () async {
                  // Hide keyboard
                  FocusScope.of(context).unfocus();

                  // Show date picker
                  final DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1900),
                    lastDate: DateTime(2100),
                  );

                  if (picked != null) {
                    // Format and set the date
                    String formattedDate =
                        "${picked.day}/${picked.month}/${picked.year}";
                    datecontroller.text = formattedDate;
                  }
                },
                child: AbsorbPointer(
                  // Add this to prevent keyboard
                  child: CustomTextField(
                    controller: datecontroller,
                    hintText: "Pick date",
                    keyboardType: TextInputType.datetime,
                    bgColor: Colors.white54,
                    suffixIcon: Image.asset(
                      "assets/images/calender.png",
                      height: 18,
                      width: 18,
                    ),
                    borderRadius: 10,
                  ),
                ),
              ),
              SizedBox(height: 15),
              Container(
                height: 50, // adjust height as needed
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white54,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    // Country picker button
                    InkWell(
                      onTap: () {
                        showCountryPicker(
                          context: context,
                          showPhoneCode: true,
                          onSelect: (Country country) {
                            setState(() {
                              selectedCountry = country;
                            });
                          },
                        );
                      },
                      child: Row(
                        children: [
                          Text(
                            "${selectedCountry.flagEmoji} ${selectedCountry.phoneCode}",
                            style: const TextStyle(fontSize: 16),
                          ),
                          const Icon(Icons.arrow_drop_down),
                        ],
                      ),
                    ),

                    // Vertical Divider
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      width: 1,
                      height: 50,
                      color: Colors.grey,
                    ),

                    // Phone number input
                    Expanded(
                      child: TextField(
                        controller: TextEditingController(),
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          hintText: "Enter your phone number",
                          border: InputBorder.none, // remove inner border
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 8),

              GestureDetector(
                onTap: () {
                  setState(() {
                    isChecked = !isChecked; // toggle on text tap
                  });
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min, // removes extra row space
                  children: [
                    Checkbox(
                      value: isChecked,
                      onChanged: (bool? newValue) {
                        setState(() {
                          isChecked = newValue ?? false;
                        });
                      },
                      activeColor: Color(0xFF6FA636),
                      visualDensity: const VisualDensity(
                        horizontal: -4,
                        vertical: -4,
                      ),
                      // shrink padding
                      materialTapTargetSize:
                          MaterialTapTargetSize
                              .shrinkWrap, // removes extra tap target
                    ),
                    const SizedBox(width: 2), // tiny spacing
                    const Text(
                      "Terms & Conditions",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              SizedBox(
                height: 70,
                child: SizedBox(
                  height: 48,
                  width: 325,
                  child: CustomButton(
                    text: 'Register',
                    buttonTextSize: 25,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const profileScreen(),
                        ),
                      );
                    },
                    isLoading: false,
                    textColor: Colors.white,
                    backgroundColor: const Color(0xFF6FA636),
                    borderColor: Colors.transparent,
                    borderRadius: 10,
                  ),
                ),
              ),

              SizedBox(
                height: 150,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 30,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: 'Already have an Account? ',
                            fontSize: 15,
                            color: Colors.black,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SignIn(),
                                ),
                              );
                            },
                            child: CustomText(
                              text: 'Log in',
                              fontSize: 15,
                              color: Color(0xFF6FA636),
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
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
