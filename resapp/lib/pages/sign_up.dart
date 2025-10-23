import 'package:flutter/material.dart';
import 'package:resapp/pages/auth_service.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {

 TextEditingController controllerEmail = TextEditingController();
 TextEditingController controllerPassword = TextEditingController();

  @override

    void dispose() {
   controllerEmail.dispose();
   controllerPassword.dispose();
   super.dispose();
}

void createAccount () async {

  await authService.value.createAccount(
    email: controllerEmail.text, 
    password: controllerPassword.text);
    popPage();
}

void popPage () {
  Navigator.pop(context);
}

  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.brown[100],
      appBar: AppBar(backgroundColor: Colors.transparent,),
        body: Column(mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text('SIGN UP' , style: TextStyle(fontSize: 40),),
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
      Padding(
        padding: const EdgeInsets.all(20),
        child: TextButton(onPressed: createAccount, child: Text('Create',style: TextStyle(fontSize: 30),)),
      )
      ])
        );
  }
}