import 'package:flutter/material.dart';
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
          titleTextStyle:TextStyle(color: Colors.white),
          title:Text('Settings',
            style: TextStyle(
                fontSize: 25,fontWeight: FontWeight.w500),)),

      body:SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(vertical:15),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(40),
                    child: Image.asset('images/9.jpg',
                      height: 55,width: 55,fit: BoxFit.cover,),
                  ),
                ),
                Padding(
                  padding:EdgeInsets.only(left: 20),
                  child:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Nada',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                      SizedBox(
                        height:3,
                      ),
                      Text('❤️',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500,color: Colors.black54),)
                    ],
                  ),
                ),
              ],
            ),
            Divider(height: 0.5 , color: Colors.grey[200],),
            SizedBox(height: 15,),
            ListTile(
              title:Text("Account",
                style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
              subtitle: Text("Privacy, Security, Change number"),
              leading: Padding(
                padding: EdgeInsets.only(top: 6),
                child:Icon(Icons.key) ,
              ),
            ),
            ListTile(
              title:Text("Chats",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
              subtitle: Text("Theme, Wallpapers, Chat history"),
              leading: Padding(
                padding: EdgeInsets.only(top: 6),
                child:Icon(Icons.chat) ,
              ),
            ),
            ListTile(
              title:Text("Notifications",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
              subtitle: Text("Message, Group & Call tones"),
              leading: Padding(
                padding: EdgeInsets.only(top: 6),
                child:Icon(Icons.notifications) ,
              ),
            ),
            ListTile(
              title:Text("Storage and Data",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
              subtitle: Text("Network usage, auto-download"),
              leading: Padding(
                padding: EdgeInsets.only(top: 6),
                child:Icon(Icons.circle_outlined) ,
              ),
            ),
            ListTile(
              title:Text("Help",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
              subtitle: Text("Help center,Contact Us , Privacy , Policy "),
              leading: Padding(
                padding: EdgeInsets.only(top: 6),
                child:Icon(Icons.help) ,
              ),
            ),
            ListTile(
              title:Text("Invite a Friend",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
              leading: Padding(
                padding: EdgeInsets.only(top: 6),
                child:Icon(Icons.people_alt) ,
              ),
            ),
            Padding(
              padding:EdgeInsets.symmetric(vertical: 80),
              child: Column(
                children: [
                  Text("form",style: TextStyle(fontSize: 15),),
                  Text('facebook',style:TextStyle(fontSize: 15,fontWeight: FontWeight.bold) ,)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}