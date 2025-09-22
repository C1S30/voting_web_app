import 'package:flutter/material.dart';
import 'package:glass/glass.dart';
import 'package:janus/core/utils/auth_button.dart';
import 'package:janus/core/utils/auth_textfield.dart';
import 'package:janus/core/utils/logo.dart';
import 'package:janus/providers/main_provider.dart';
import 'package:janus/providers/auth_provider.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';
import 'package:simple_icons/simple_icons.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  final TextEditingController cfmpasswordCtrl = TextEditingController();

  bool showUserSuffixIcon = false;
  bool showPwdSuffixIcon = false;
  bool obscureText = true;
  bool agreeTerms = false;

  late AuthProvider authProvider;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void toggleUserSuffixIcon(String? value) {
    setState(() {
      showUserSuffixIcon = emailCtrl.text.isNotEmpty;
    });
  }

  void userSuffixIconTap() => emailCtrl.clear();

  void togglePwdSuffixIcon(String? value) {
    setState(() {
      showPwdSuffixIcon = passwordCtrl.text.isNotEmpty;
    });
  }

  void passwordSuffixIconTap() {
    setState(() {
      obscureText = !obscureText;
    });
  }

  void toggleCheckbox(value) {
    setState(() {
      agreeTerms = !agreeTerms;
    });
  }

  void clearControllers() {
    emailCtrl.clear();
    passwordCtrl.clear();
    cfmpasswordCtrl.clear();
  }


  @override
  Widget build(BuildContext context) {

    return Consumer2<MainProvider, AuthProvider>(
      builder: (context, appstate, authProvider, child) {
        return Scaffold(
          body: Stack(
            alignment: Alignment.centerRight,
            children: [
              // Background image
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage("assets/bck.jpg"),
                  ),
                ),
              ),

              // Dark gradient overlay for readability
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),

              // Glass blur effect
              Container(color: Colors.black26).asGlass(blurX: 10, blurY: 1),

              // LEFT-HAND SIDE TEXT
              Row(
                children: [
                  Expanded(
                    // width: 400,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 100),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 240),
                      
                          Text.rich(appstate.isRegistering 
                            ? TextSpan(
                              text: "Claim Your Vote.\nShape Tomorrow."
                            ) 
                            : TextSpan(
                              text: "Your Vote.\nYour Voice.\nMake it Count.",
                            ),
                            style: TextStyle(
                              color: Colors.white, fontSize: 42,
                              fontWeight: FontWeight.w800, height: 1.2,
                              fontFamily: "Aladin"
                            ),
                            textAlign: TextAlign.center,
                          ),
                      
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              SizedBox(
                                width: 50,
                                child: Divider(color: Colors.deepOrange, endIndent: 5),
                              ),
                              Text("ψ", style: TextStyle(color: Colors.white, fontSize: 20)),
                              SizedBox(
                                width: 50,
                                child: Divider(color: Colors.deepOrange, indent: 5),
                              )
                            ],
                          ),
                          const SizedBox(height: 25),
                                        
                          Text.rich(appstate.isRegistering 
                            ? TextSpan(
                              text: "\"The world will not be destroyed by those who do evil but by those\nwho will watch them without doing anything\" ~ Albert Einstein"
                            ) 
                            : TextSpan(
                              text: "\"You're nobody's dorway but your own, and the only one who gets to tell you how your story ends is you\" ~ Seanan McGuire",
                            ),
                            style: TextStyle(color: Colors.white70, fontSize: 18, height: 1.5),
                            textAlign: TextAlign.center,
                          )
                                        
                        ],
                      ),
                    ),
                  ),
                  
                  // LOGIN PANEL (RIGHT SIDE)
                  Container(
                    padding: EdgeInsets.only(left: 40, top: 20, bottom: 20),
                    width: 500, color: Colors.black54,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Logo(),
                            const Spacer(),
                            MouseRegion(
                              cursor: SystemMouseCursors.click,
                              child: Container(
                                margin: EdgeInsets.only(right: 30),
                                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.deepOrange, width: .5),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Symbols.language, size: 20, color: Colors.deepOrange),
                                    const SizedBox(width: 5),
                                    Text("Language", style: TextStyle(color: Colors.white, fontSize: 20)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                  
                        const SizedBox(height: 50),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 30),
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text.rich(
                                      TextSpan(
                                        text: !appstate.isRegistering ? "Welcome back" : "Hello there",
                                        style: TextStyle(fontSize: 40, color: Colors.white),
                                        children: [
                                          TextSpan(
                                            text: "!",
                                            style: TextStyle(color: Colors.deepOrange, fontSize: 40),
                                          )
                                        ],
                                      ),
                                    ),
                                    Text(
                                      !appstate.isRegistering
                                          ? "Please enter your details to continue"
                                          : "Create an account to get started",
                                      style: TextStyle(color: Colors.white, fontSize: 17),
                                    ),
                                    const SizedBox(height: 30),
                                                  
                                    Text("*Email", style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white, fontSize: 21)),
                                    const SizedBox(height: 3),
                                    AuthTextfield(
                                      controller: emailCtrl,
                                      prefixIcon: Symbols.person,
                                      onChanged: toggleUserSuffixIcon,
                                      onSuffixTap: userSuffixIconTap,
                                      suffixIcon: showUserSuffixIcon ? Symbols.cancel : null,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {return "Email is required";}
                              
                                        // Simple email regex pattern
                                        final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
                                        if (!emailRegex.hasMatch(value)) {
                                          return "Enter a valid email address";
                                        }
                                        return null;
                                      }
                                    ),
                                                  
                                    const SizedBox(height: 15),
                                    if (!appstate.isRegistering) ...[
                                      Text("*Password", style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white, fontSize: 21)),
                                      AuthTextfield(
                                        controller: passwordCtrl,
                                        obscureText: obscureText,
                                        prefixIcon: Symbols.key,
                                        onChanged: togglePwdSuffixIcon,
                                        onSuffixTap: passwordSuffixIconTap,
                                        suffixIcon: showPwdSuffixIcon
                                          ? (!obscureText ? Symbols.visibility : Symbols.visibility_off)
                                          : null,
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return "Password is required";
                                          } else if (value.length < 6) {
                                            return "Password must be at least 6 characters";
                                          }
                                          return null;
                                        },
                                      ),
                                    ],
                                                  
                                    if (appstate.isRegistering) ...[
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text("*Password", style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white, fontSize: 21)),
                                                AuthTextfield(
                                                  controller: passwordCtrl,
                                                  obscureText: obscureText,
                                                  prefixIcon: Symbols.key,
                                                  onChanged: togglePwdSuffixIcon,
                                                  onSuffixTap: passwordSuffixIconTap,
                                                  suffixIcon: showPwdSuffixIcon
                                                    ? (!obscureText ? Symbols.visibility : Symbols.visibility_off)
                                                    : null,
                                                  validator: (value) {
                                                    if (value == null || value.isEmpty) {
                                                      return "Password is required";
                                                    } else if (value.length < 6) {
                                                      return "Password must be at least 6 characters";
                                                    }
                                                    return null;
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 15),
                                                  
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text("*Confirm Password", style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white, fontSize: 21)),
                                                AuthTextfield(
                                                  controller: cfmpasswordCtrl,
                                                  obscureText: obscureText,
                                                  prefixIcon: Symbols.key,
                                                  onChanged: togglePwdSuffixIcon,
                                                  onSuffixTap: passwordSuffixIconTap,
                                                  suffixIcon: showPwdSuffixIcon
                                                    ? (!obscureText ? Symbols.visibility : Symbols.visibility_off)
                                                    : null,
                                                  validator: (value) {
                                                    if (passwordCtrl.text.isNotEmpty && value!.isEmpty) {
                                                      return "Confirm your password";
                                                    } else if (passwordCtrl.text.isEmpty && value!.isNotEmpty || passwordCtrl.text.isEmpty && value!.isEmpty) {
                                                      return "Password is required";
                                                    }
                                                    return null;
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                    const SizedBox(height: 5),
                                    if (appstate.isRegistering)
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Checkbox(
                                            value: agreeTerms,
                                            hoverColor: Colors.white12,
                                            activeColor: Colors.deepOrange,
                                            onChanged: toggleCheckbox,
                                            side: BorderSide(color: Colors.white),
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(1)),
                                          ),
                                          Expanded(
                                            child: Text.rich(
                                              TextSpan(
                                                text: "By accepting this, you agree to the ",
                                                style: TextStyle(color: Colors.white54, fontSize: 16),
                                                children: [
                                                  TextSpan(
                                                    text: "Terms and Conditions",
                                                    style: TextStyle(fontWeight: FontWeight.w500, color: Colors.deepOrange, fontSize: 18),
                                                  ),
                                                  TextSpan(
                                                    text: " governing the use of this site.",
                                                    style: TextStyle(color: Colors.white54, fontSize: 16),
                                                  )
                                                ],
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    if (!appstate.isRegistering)
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          MouseRegion(
                                            cursor: SystemMouseCursors.click,
                                            child: Text(
                                              "Forgot Password? ",
                                              style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white, fontSize: 18),
                                            ),
                                          ),
                                        ],
                                      ),
                                    const SizedBox(height: 20),
                                    Row(
                                      children: [
                                        AuthButton(
                                          text: "Log in",
                                          actionIcon: !appstate.isRegistering ? Symbols.keyboard_double_arrow_right_rounded : null,
                                          backgroundColor: appstate.isRegistering ? Colors.white : Colors.deepOrange,
                                          textColor: appstate.isRegistering ? Colors.deepOrange : Colors.white,
                                          onPressed: () {
                                            if (!appstate.isRegistering) {
                                              if (_formKey.currentState!.validate()) {
                                                authProvider.login(
                                                  emailCtrl.text.toLowerCase().trim(), 
                                                  passwordCtrl.text.toLowerCase().trim()
                                                );
                                              }
                                            } else {
                                              clearControllers();
                                              appstate.toggleRegistering();
                                            }
                                          }
                                        ),
                                        const SizedBox(width: 15),
                                
                                        AuthButton(
                                          text: "Register",
                                          actionIcon: appstate.isRegistering ? Symbols.keyboard_double_arrow_right_rounded : null,
                                          backgroundColor: !appstate.isRegistering ? Colors.white : Colors.deepOrange,
                                          textColor: !appstate.isRegistering ? Colors.deepOrange : Colors.white,
                                          onPressed: () {
                                            if (appstate.isRegistering) {
                                              if (_formKey.currentState!.validate()) {
                                                authProvider.signUp(
                                                  emailCtrl.text.toLowerCase().trim(), 
                                                  passwordCtrl.text.toLowerCase().trim()
                                                );
                                              }
                                            }
                                            else {
                                              clearControllers();
                                              appstate.toggleRegistering();
                                            }
                                          }
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 15),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SizedBox(width: 100, child: Divider(color: Colors.deepOrange, endIndent: 15)),
                                        Text("or", style: TextStyle(color: Colors.white, fontSize: 20)),
                                        SizedBox(width: 100, child: Divider(color: Colors.deepOrange, indent: 15)),
                                      ],
                                    ),
                                    const SizedBox(height: 15),
                                    MaterialButton(
                                      padding: EdgeInsets.symmetric(vertical: 20),
                                      onPressed: () => authProvider.googleSignIn(),
                                      color: Colors.white12,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(SimpleIcons.google, size: 20, color: Colors.deepOrange),
                                          const SizedBox(width: 8),
                                          Text("Continue with Google", style: TextStyle(color: Colors.white, fontSize: 20)),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),

        );
      },
    );
  }
}
