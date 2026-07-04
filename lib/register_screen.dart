import 'package:flutter/material.dart';
import 'package:travello_app/routes.dart';

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<RegisterScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();

  bool isPasswordVisible = false;
  bool checkBox = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 61),
                Image.asset('assets/images/image_1.png'),
                SizedBox(height: 26),
                Text(
                  'Get Started',
                  style: TextStyle(fontSize: 36, fontWeight: .w900),
                ),
                Text('by creating a free account.'),
                SizedBox(height: 80),
                TextFormField(
                  controller: name,
                  validator: (value) =>
                      value!.length >= 3 ? null : "Please enter a valid name",
                  decoration: InputDecoration(
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(color: Colors.red, width: 1),
                    ),
                    labelText: "Full name",
                    fillColor: Color(0xffF3F3F3),
                    filled: true,
                    suffixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: 10),
                TextFormField(
                  controller: email,
                  validator: (value) => EmailValidator(value!).isValidEmail()
                      ? null
                      : "Please enter a valid email",
                  decoration: InputDecoration(
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(color: Colors.red, width: 1),
                    ),
                    labelText: "Valid email",
                    fillColor: Color(0xffF3F3F3),
                    filled: true,
                    suffixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: 10),
                TextFormField(
                  controller: phone,
                  validator: (value) => value!.length == 11
                      ? null
                      : "Please enter a valid phone number",
                  decoration: InputDecoration(
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(color: Colors.red, width: 1),
                    ),
                    labelText: "Phone number",
                    fillColor: Color(0xffF3F3F3),
                    filled: true,
                    suffixIcon: Icon(Icons.phone_android),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: 10),
                TextFormField(
                  controller: password,
                  validator: (value) => value!.length < 8
                      ? "Password must be at least 8 characters long"
                      : null,
                  decoration: InputDecoration(
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(color: Colors.red, width: 1),
                    ),
                    labelText: "Strong password",
                    fillColor: Color(0xffF3F3F3),
                    filled: true,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  obscureText: isPasswordVisible ? false : true,
                ),
                Row(
                  children: [
                    Checkbox(
                      value: checkBox,
                      onChanged: (value) => setState(() {
                        checkBox = !checkBox;
                      }),
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'By checking the box you agree to our ',
                            style: TextStyle(fontSize: 9, fontWeight: .w400),
                          ),
                          TextSpan(
                            text: 'Terms ',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: .w400,
                              color: Colors.red,
                            ),
                          ),
                          TextSpan(
                            text: 'and ',
                            style: TextStyle(fontSize: 9, fontWeight: .w400),
                          ),
                          TextSpan(
                            text: 'Conditions',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: .w400,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 123),
                InkWell(
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(Routes.loginScreen);
                    }
                  },
                  child: Container(
                    width: .infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffFF3951),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: EdgeInsetsGeometry.symmetric(vertical: 11.5),
                      child: Text(
                        'Next',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: .w600,
                          color: Colors.white,
                        ),
                        textAlign: .center,
                      ),
                    ),
                  ),
                ),

                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      'Already a member ?',
                      style: TextStyle(fontSize: 16, fontWeight: .w500),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushReplacementNamed(Routes.loginScreen);
                      },
                      child: Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .w500,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
