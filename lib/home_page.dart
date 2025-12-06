import 'package:flutter/material.dart';
import 'package:flutter_application_1/details.dart';
import 'package:flutter_application_1/profile_page.dart';
import 'package:flutter_application_1/text_page.dart';
// stl

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Appbar"),
        backgroundColor:  Colors.pinkAccent,
        foregroundColor: Colors.white,

        // leading: Icon(Icons.home),
        actions: [
          IconButton(icon: const Icon(Icons.edit), onPressed: () {}),

          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
        
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Flutter",
                style: TextStyle(
                  color: Colors.pinkAccent,
                  fontSize: 25,
                  fontWeight: FontWeight.bold  
                ),
                ),

                SizedBox(width: 30,),

                Image.asset("asstes/Images/image.png", 
                height: 200, width: 200,)
              ],
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(0, 30, 0, 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
              
                  ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context){
                      return ProfilePage();
                    }
                    ),
                    );
                  }, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: Text("Go to Profile"),
                  ),
              
                  SizedBox(width: 20,),

                  OutlinedButton(onPressed: (){
                     Navigator.push(context, MaterialPageRoute(builder: (context){
                      return Details();
                    }
                    ),
                    );
                  }, child: Text("Go to Details")),
              
                  SizedBox(width: 20,),

                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context){
                      return TextPage();
                    }
                    ),
                    );
                  }, child: Text("Go to Text Page"))
                ],
              ),
            ),
          ],
        )

      ),
      
      drawer: NavigationDrawer(children: 
      [
        UserAccountsDrawerHeader(
          accountName: Text("Bithi Rani Nath"), 
          accountEmail: Text("brn01@gmailcom"),
          currentAccountPicture: Image.network("https://wallpapers.com/images/hd/cute-anime-profile-pictures-ocsp6rlknshumiuw.jpg"),

          decoration: BoxDecoration(gradient: LinearGradient(colors:[
            const Color.fromARGB(255, 56, 62, 131),
            Colors.pinkAccent,
          ] )
          ),
          ),
          
          ListTile(
            leading: Icon(Icons.messenger_outline_outlined),
            title: Text("Message"),
            subtitle: Text("Message here"),
            trailing: Icon(Icons.edit),
          ),
         
          Divider(),

          ListTile(
            leading: Icon(Icons.phone_android),
            title: Text("Phone"),
            subtitle: Text("Call here"),
            trailing: Icon(Icons.edit),
          ),
           Divider(),
          ListTile(
            leading: Icon(Icons.email_sharp),
            title: Text("Email"),
            subtitle: Text("Email here"),
            trailing: Icon(Icons.edit),
          ),
      ]
      ),
    

    floatingActionButton: FloatingActionButton(onPressed: (){},
    backgroundColor:  Colors.pinkAccent,
    foregroundColor: Colors.white,
    child: Icon(Icons.add_alert_sharp),
    ) ,


      
    );
  }
}
