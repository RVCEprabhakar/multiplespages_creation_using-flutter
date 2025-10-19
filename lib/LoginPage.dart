import 'package:flutter/material.dart';
import 'ContactPage.dart';



void main()=>runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: LoginPage(),
  routes: {
    '/contact': (context) => const ContactPage(),
  },

));
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final TextEditingController  usernameController =TextEditingController();
  final TextEditingController  passwardcontoller =TextEditingController();

  void Login(){
    String username = usernameController.text;
    String passward = passwardcontoller.text;

     if(username == "admin" && passward == "12345"){
       ScaffoldMessenger.of(context).showSnackBar(
         const SnackBar(content: Text('Login successful'),
           backgroundColor: Colors.green,
         )
         );
       Navigator.pushNamed(context, '/contact');
     }
     else{
       ScaffoldMessenger.of(context).showSnackBar(
         const SnackBar(
           content: Text('Login failed'),
           backgroundColor: Colors.red,
         ),

         );
     }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Page',
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
            color:Colors.amberAccent,
          ),

        ),
        centerTitle: true,
        backgroundColor: Colors.grey[900],
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(
                hintText: 'Enter username',
                border: OutlineInputBorder(),

              ),
            ),
            const SizedBox(height: 12.0),
            TextField(
              controller: passwardcontoller,
              decoration: const InputDecoration(
                hintText: 'Enter passward',
                border: OutlineInputBorder(),
              ),

            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: Login,
              style: ElevatedButton.styleFrom(
               backgroundColor: Colors.black,
                padding: EdgeInsets.all(10.0),
              ),
              child: const Text(
                "Login",
                style: TextStyle(color: Colors.amberAccent, fontSize: 18),
              ),
            )
            
            

          ],
        ),
      )


    );
  }
}
