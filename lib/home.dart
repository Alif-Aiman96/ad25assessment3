import 'package:ad254a/info.dart';
import 'package:ad254a/myprofile.dart';
import 'package:ad254a/pizza_menu.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home', style: TextStyle(color: Color(0xFFD41616),fontSize: 20),),
        backgroundColor:Colors.blueAccent,
        centerTitle: true,
        leading: Icon(Icons.account_circle),
        actions: [
          Icon(Icons.add),
          IconButton(
              onPressed: (){},
              icon: Icon(Icons.ad_units))
        ],
      ),

      body: Stack(
        children: [
          Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter ,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFD2E312),
                    Colors.orangeAccent
                  ])
          ),
        ),
          SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Image.network(
                    'https://m.media-amazon.com/images/M/MV5BNjczYjZkYzEtOTdhMS00MDBhLWI0NGQtNmY2OWQwNTBiMjJjXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
                    height: 400,
                    width: 250,
                  ),
                ),
                SizedBox(height: 40,),
                Text('Please Select Menu', style: TextStyle(fontSize: 30),),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                          child: ElevatedButton(
                              onPressed: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context) => MyProfilePage()));
                              },
                              child: Text('Profile'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orangeAccent
                            ),)),
                      SizedBox(width: 10,),
                      Expanded(child: ElevatedButton(
                          onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => MyInfoPage()));
                          },
                          child: Text('My Info'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent
                        ),)),
                      SizedBox(width: 10,),
                      Expanded(child: ElevatedButton(
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => PizzaMenuPage()));
                        },
                        child: Text('Pizza'),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orangeAccent
                        ),)),
                    ],),
                ),
              ],
            ),
          ),
        ],

      ),
    );
  }
}
