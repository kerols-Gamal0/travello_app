import 'package:flutter/material.dart';
import 'package:travello_app/routes.dart';

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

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
                  'Welcome back',
                  style: TextStyle(fontSize: 36, fontWeight: .w900),
                ),
                Text('sign in to access your account'),
                SizedBox(height: 80),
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
                    labelText: "Enter your email",
                    fillColor: Color(0xffF3F3F3),
                    filled: true,
                    suffixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: 12),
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
                    labelText: "Password",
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
                    Expanded(
                      child: Text(
                        'Remember me',
                        style: TextStyle(fontSize: 14, fontWeight: .w400),
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Forget password ?',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: .w400,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 207),
                InkWell(
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(Routes.homeScreen);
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
                      'New member ?',
                      style: TextStyle(fontSize: 16, fontWeight: .w500),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushReplacementNamed(Routes.registerScreen);
                      },
                      child: Text(
                        'Register now ',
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
