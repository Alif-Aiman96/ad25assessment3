import 'package:ad254a/myprofile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignInPage2 extends StatefulWidget {
  const SignInPage2({super.key});

  @override
  State<SignInPage2> createState() => _SignInPage2State();
}

class _SignInPage2State extends State<SignInPage2> {

  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  final auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign In'),),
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
                final userCredential = await auth.signInWithEmailAndPassword(
                    email: emailController.text,
                    password: passwordController.text
                );

                final user = userCredential.user;

                if(user == null){
                  throw Exception('User login Unsuccessfull');
                }

                const snackBar = SnackBar(
                    content: Text('Login Successfull!'),
                backgroundColor: Colors.green,
                  showCloseIcon: true,
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                
                
                showDialog(
                    context: context, 
                    builder: (context){
                      return AlertDialog(
                        title: Text('Successfull'),
                        content: Text('You Are Now Logged In'),
                        actions: [TextButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => MyProfilePage()));
                        }, child: Text('OK'))],
                      );
                    }
                );

                

              } on FirebaseAuthException catch(e){

                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(e.message ?? 'Login Failed!'),
                  backgroundColor: Colors.red,
                  showCloseIcon: true,
                ));

              } catch(e){
                print('Error: ${e}');

              const snackBar = SnackBar(
                content: Text('Login Unsuccessfull!'),
                backgroundColor: Colors.red,
                showCloseIcon: true,
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);

              }

            },
                child: Text('Sign In'))
          ],
        ),
      ),
    );
  }
}
