import 'package:flutter/material.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/core/utils/navigation/app_routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final deviceSize = MediaQuery.sizeOf(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: deviceSize.width * 0.08,
            vertical: deviceSize.height * 0.12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                AppConstants.loginImage,
                height: deviceSize.height * 0.12,
                color: Colors.blueAccent,
              ),
              SizedBox(height: deviceSize.height * 0.06),

              Text(
                "Login",
                style: themeData.textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Welcome back! Login with your credentials",
                textAlign: TextAlign.center,
                style: themeData.textTheme.titleMedium!.copyWith(
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: deviceSize.height * 0.04),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  hintText: "Email",
                  hintStyle: themeData.textTheme.titleMedium!.copyWith(
                    color: Colors.grey,
                  ),
                  prefixIcon: Icon(Icons.email_outlined, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(color: Colors.blueAccent),
                  ),
                ),
              ),
              SizedBox(height: deviceSize.height * 0.02),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  suffixIcon: Icon(
                    Icons.remove_red_eye_outlined,
                    color: Colors.grey,
                  ),

                  filled: true,
                  fillColor: Colors.grey.shade200,
                  hintText: "Password",
                  hintStyle: themeData.textTheme.titleMedium!.copyWith(
                    color: Colors.grey,
                  ),
                  prefixIcon: Icon(Icons.password_outlined, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(color: Colors.blueAccent),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.only(
                  start: deviceSize.width * 0.42,
                ),
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forgot Password?",
                    textAlign: TextAlign.end,
                    style: themeData.textTheme.titleMedium!.copyWith(
                      color: Colors.blueAccent,
                    ),
                  ),
                ),
              ),
              SizedBox(height: deviceSize.height * 0.02),
              SizedBox(
                width: double.infinity,
                height: deviceSize.height * 0.06,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes.homePage);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  child: Text(
                    "Login",
                    style: themeData.textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: deviceSize.height * 0.02),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Create New Account",
                  textAlign: TextAlign.end,
                  style: themeData.textTheme.titleMedium!.copyWith(
                    color: Colors.blueAccent,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
