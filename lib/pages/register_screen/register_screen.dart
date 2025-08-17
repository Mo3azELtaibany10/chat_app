import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

import '../chat_page/chat_page.dart';
import '../login_screen/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  String? email;
  String? password;

  bool isObscure = true;

  GlobalKey <FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff2B475E),
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 20),
                    Image(image: AssetImage('assets/images/graduation.png')),
                    SizedBox(height: 10.0),
                    Text(
                      'Scholar Chat',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30.0,
                        fontFamily: 'Pacifico',
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Register',
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 7),
                    TextFormField(
                      validator: (value)
                      {
                        if(value!.isEmpty)
                          return 'Email is Required';
                      },
                      onChanged: (data)
                      {
                        email=data;
                      },
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: TextStyle(color: Colors.white),
                      cursorColor: Colors.white,
                      decoration: InputDecoration(
                        hintText: 'Email',
                        hintStyle: TextStyle(color: HexColor('#aaacaa')),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 12.0),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.blue),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                      maxLines: 1,
                    ),
                    SizedBox(height: 20.0),
                    TextFormField(
                      validator: (data)
                      {
                        if (data!.isEmpty)
                          return 'Password is required';
                      },
                      onChanged: (data)
                      {
                        password=data;
                      },
                      controller: passwordController,
                      obscureText: isObscure,
                      keyboardType: TextInputType.visiblePassword,
                      style: TextStyle(color: Colors.white),
                      cursorColor: Colors.white,
                      decoration: InputDecoration(
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isObscure = !isObscure;
                            });
                          },
                          icon: isObscure
                              ? Icon(CupertinoIcons.eye, color: Colors.white)
                              : Icon(CupertinoIcons.eye_slash,
                              color: Colors.white),
                        ),
                        hintText: 'Password',
                        hintStyle: TextStyle(color: HexColor('#aaacaa')),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 12.0),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.blue),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                      maxLines: 1,
                    ),
                    SizedBox(height: 20.0),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: Colors.white,
                      ),
                      child: MaterialButton(
                        onPressed: ()
                        async {
                          if(formKey.currentState!.validate())
                          {
                            try{
                              await registorUser();
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatPage()));
                            }on FirebaseAuthException catch (e) {
                              if (e.code == 'weak-password') {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
                                Text('Weak Password'),
                                  backgroundColor:Colors.red ,                            ));
                              } else if (e.code == 'email-already-in-use') {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Email already used'),
                                  backgroundColor:Colors.red ,));
                              }
                            }
                          }else
                          {

                          }
                          },
                        child: Text(
                          'Register',
                          style: TextStyle(
                            color: Color(0xff2B475E),
                            fontSize: 30.0,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Do you have an account already?",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15.0,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Login',
                            style: TextStyle(
                              color: HexColor('#7397b1'),
                              fontSize: 17,
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> registorUser() async {
    var auth = FirebaseAuth.instance;
    UserCredential user =await auth.createUserWithEmailAndPassword(
        email: email!,
        password: password!);
  }
}
