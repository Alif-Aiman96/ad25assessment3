import 'package:ad254a/signin2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignUpPage2 extends StatefulWidget {
  const SignUpPage2({super.key});

  @override
  State<SignUpPage2> createState() => _SignUpPage2State();
}

class _SignUpPage2State extends State<SignUpPage2> {

  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  final auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register'),
      actions: [
        IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => SignInPage2()));
        }, icon: Icon(Icons.input))
      ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 20,),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Email'
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              obscureText: true,
              controller: passwordController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Password'
              ),
            ),
            SizedBox(height: 40,),
            ElevatedButton(onPressed: () async{
              try{
                final userCredential = await auth.createUserWithEmailAndPassword(
                    email: emailController.text,
                    password: passwordController.text
                );

                final user = userCredential.user;

                if(user== null){
                  throw Exception('Registration Failed!');
                }

              }catch(e){print('Error: ${e}');}
            }, child: Text('Submit'))
          ],
        ),
      ),
    );
  }
}
