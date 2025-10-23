import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:resapp/pages/auth_service.dart';
import 'package:resapp/pages/sign_up.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController controllerEmail = TextEditingController();
  TextEditingController controllerPassword = TextEditingController();
  String errorMessage = '';
  @override

   void dispose() {
    controllerEmail.dispose();
    controllerPassword.dispose();
    super.dispose();
 }

 void signIn () async {
  try {
    await authService.value.signIn(
      email: controllerEmail.text, 
      password: controllerPassword.text);
      popPage();
  }  on FirebaseAuthException catch (e) {
    setState(() {
      errorMessage = e.message ?? 'there is an error';
    });

 }}

 void popPage () {
  Navigator.pop(context);
 }

  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.brown[100],
      appBar: AppBar(backgroundColor: Colors.transparent,),
      body: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('LOGIN' , style: TextStyle(fontSize: 40),),
          Padding(
            padding: const EdgeInsets.all(60),
            child: TextFormField(
              controller: controllerEmail,
              decoration: const InputDecoration(
                labelText: 'Email',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(60),
            child: TextFormField(
              obscureText: true,
              controller: controllerPassword,
              decoration: InputDecoration(
                labelText: 'Password'
              ),
            ),
          ),
          Text(errorMessage ,style: TextStyle(color: Colors.red[400]),),
          Align(
            alignment: AlignmentGeometry.centerRight,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: TextButton(
                onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) {return SignUpPage();}));}, 
                child: Text('create account', style: TextStyle(fontSize: 30),)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextButton(onPressed: signIn, child: Text('done' , style: TextStyle(fontSize: 30),)),
          )


      ],),
    );
  }
}