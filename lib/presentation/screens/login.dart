import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_project/core/utils/colors_manager.dart';
import 'package:firebase_project/logic/login/cubit.dart';
import 'package:firebase_project/logic/login/state.dart';
import 'package:firebase_project/presentation/screens/home_screen.dart';
import 'package:firebase_project/presentation/screens/signup.dart';
import 'package:firebase_project/presentation/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Login extends StatelessWidget {
  Login({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {
          if (state is LoginSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Successfully".tr()),
                backgroundColor: ColorsManager.primary,
              ),
            );
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
          } else if (state is LoginErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: ColorsManager.primary,
              ),
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Scaffold(
              body: Padding(
                padding: const EdgeInsets.only(left: 10, right: 10, top: 20),
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: InkWell(
                          onTap: () {
                            context.read<LoginCubit>().changeLanguage(context);
                          },
                          child: Text(
                            (context.locale.languageCode == "en")
                                ? "Translate To Arabic".tr()
                                : "Translate To English".tr(),
                            style: TextStyle(
                              color: ColorsManager.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                "Log in".tr(),
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: "OpenSans",
                                ),
                              ),
                              Text(
                                "Sign up".tr(),
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: "OpenSans",
                                ),
                              ),
                            ],
                          ),
                          Divider(
                            color: Colors.black,
                            indent: 50,
                            endIndent: 210,
                            thickness: 3,
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Your Email".tr(),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          fontFamily: "OpenSans",
                        ),
                      ),
                      TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          hintText: "Enter your email".tr(),
                          hintStyle: TextStyle(
                            fontSize: 15,
                            fontFamily: "OpenSans",
                            color: Colors.grey,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 20,
                            horizontal: 30,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey.shade400),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey.shade400),
                          ),
                        ),
                      ),
                      Text(
                        "Password".tr(),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          fontFamily: "OpenSans",
                        ),
                      ),
                      TextFormField(
                        controller: passwordController,
                        decoration: InputDecoration(
                          suffixIcon: Icon(
                            Icons.visibility_off,
                            size: 25,
                            color: Colors.grey,
                          ),
                          hintText: "Enter your password".tr(),
                          hintStyle: TextStyle(
                            fontSize: 16,
                            fontFamily: "OpenSans",
                            color: Colors.grey,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 20,
                            horizontal: 30,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey.shade400),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey.shade400),
                          ),
                        ),
                        obscureText: true,
                      ),

                      Padding(
                        padding: const EdgeInsets.only(left: 230),
                        child: Text(
                          "Forgot password?".tr(),
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: "Inter",
                            color: ColorsManager.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      AppButton(
                        function: () {
                          context.read<LoginCubit>().login(
                            email: emailController.text,
                            password: passwordController.text,
                          );
                        },
                        text: "Continue".tr(),
                        loadingState: (state is LoginLoadingState),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 20,
                        children: [
                          Container(
                            width: 120,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                            ),
                          ),
                          Text(
                            "Or".tr(),
                            style: TextStyle(
                              fontSize: 20,
                              fontFamily: "OpenSans",
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Container(
                            width: 120,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 30),
                        height: 60,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 10,
                          children: [
                            Icon(Icons.apple, size: 40),
                            Text(
                              "Login with Apple".tr(),
                              style: TextStyle(
                                fontSize: 20,
                                fontFamily: "Inter",
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 10,
                          children: [
                            Image.asset(
                              "assets/images/google_icon.png",
                              width: 30,
                              fit: BoxFit.cover,
                            ),
                            Text(
                              "Login with Google".tr(),
                              style: TextStyle(
                                fontSize: 20,
                                fontFamily: "Inter",
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don’t have an account? ".tr(),
                            style: TextStyle(
                              fontSize: 20,
                              fontFamily: "OpenSans",
                              color: Colors.grey,
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Signup(),
                                ),
                              );
                            },
                            child: Text(
                              "Sign Up".tr(),
                              style: TextStyle(
                                fontSize: 20,
                                fontFamily: "OpenSans",
                                color: ColorsManager.primary,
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
        },
      ),
    );
  }
}
