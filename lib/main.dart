import 'package:flutter/material.dart';
import 'AboutPage.dart';
import 'ContactPage.dart';
import 'HelpPage.dart';
import 'LogoutPage.dart';
import 'SettingsPage.dart';
import 'LoginPage.dart';



void main()=>runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: Home(),
  initialRoute: '/',
  routes: {
    '/about': (context) => const AboutPage(),
    '/contact': (context) => const ContactPage(),
    '/settings': (context) => const SettingsPage(),
    '/help': (context) => const HelpPage(),
    '/logout': (context) => const LogoutPage(),
    '/login': (context) => const LoginPage(),

  },

));
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

    List<String>users=[];
  final TextEditingController controller =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('this is the app',
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
            color: Colors.amberAccent,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
       leading: PopupMenuButton<String>(
         icon: const Icon(Icons.menu),
         onSelected: (value){
           if(value == 'about'){
             Navigator.pushNamed(context, '/about');
           }
           else if(value == 'contact'){
             Navigator.pushNamed(context, '/contact');

           }
           else if(value == 'settings'){
             Navigator.pushNamed(context, '/settings');
           }
           else if(value == 'help'){
             Navigator.pushNamed(context, '/help');
           }
           else if(value == 'logout'){
             Navigator.pushNamed(context, '/logout');
           }
           else if(value == 'login'){
             Navigator.pushNamed(context, '/login');

           }

         },
         itemBuilder: (context)=>[
           PopupMenuItem(
             value: 'about',
             child: Text('about'),
           ),
           PopupMenuItem(
             value: 'contact',
             child: Text('contact'),
           ),
           PopupMenuItem(
             value: 'settings',
             child: Text('settings'),
           ),
           PopupMenuItem(
             value: 'help',
             child: Text('help'),
           ),
           PopupMenuItem(
             value: 'logout',
             child: Text('logout'),
           ),
           PopupMenuItem(
             value: 'login',
             child: Text('login'),
           ),
         ],
       ),
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: EdgeInsets.all(20.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,

                    decoration: const InputDecoration(
                      hintText: 'Enter the text',
                      border: OutlineInputBorder(),

                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.add),
                  onPressed: (){
                    if(controller.text.isNotEmpty){
                      setState(() {
                        users.add(controller.text);
                        controller.clear();
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context,index)=>ListTile(
                title: Text(users[index]),
                trailing: IconButton(
                  icon: Icon(Icons.delete,color: Colors.red),
                  onPressed: (){
                    setState(() {
                      users.removeAt(index);
                    });
                  },
                ),
            )
            ),
          )
        ],
      ),

    );
  }
}
