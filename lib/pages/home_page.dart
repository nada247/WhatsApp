import 'package:flutter/material.dart';
import 'package:whatsapp/pages/settings_page.dart';
import 'package:whatsapp/widgets/calls_widget.dart';
import 'package:whatsapp/widgets/chat_widget.dart';
import 'package:whatsapp/widgets/status_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 1,
      length: 4,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(70),
          child: AppBar(
            elevation: 0,
            title: Padding(
              padding: EdgeInsets.only(top: 15),
              child: Text('WhatsApp',
                style:TextStyle(fontSize: 22 , color: Colors.white),
              ),
            ),
            actions: [
              Padding(padding: EdgeInsets.only(top: 10,right: 15),
                child:Icon(Icons.search,size: 28,color: Colors.white,),
              ),

              PopupMenuButton(
                onSelected: (value) {
                  if(value==5){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> SettingsPage()));
                  }
                },
                elevation: 10,
                color: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 20),
                  iconSize: 28,
                  iconColor: Colors.white,
                  itemBuilder: (context) => [
                    PopupMenuItem(
                        value: 1,
                        child: Text("New Group" , style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500
                        ),
                        ),
                    ) ,

                    PopupMenuItem(
                      value: 2,
                      child: Text("New broadcast" , style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500
                      ),
                      ),
                    ),

                    PopupMenuItem(
                      value: 3,
                      child: Text("Linked devices" , style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500
                      ),
                      ),
                    ),

                    PopupMenuItem(
                      value: 4,
                      child: Text("Started messages" , style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500
                      ),
                      ),
                    ),

                    PopupMenuItem(
                      value: 5,
                      child: Text("Settings" , style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500
                      ),
                      ),
                    ),
                  ],
              ),
            ],
          ),
        ),

        body: Column(
          children: [
            Container(
              color: Colors.teal[800],
              child: TabBar(
                  indicatorColor: Colors.white,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorWeight: 4,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white70,
                  dividerColor: Colors.teal[800],

                  labelStyle: TextStyle(
                      fontSize: 19 ,fontWeight: FontWeight.bold),
                  tabs:[
                    //1
                    Tab( icon: Icon(Icons.camera_alt ,),),

                    //2
                    Container(
                      width: 75,
                      child: Tab(
                        child: Row(
                          children: [
                            Text("Chats"),
                            SizedBox(width: 5,),
                            Container(
                              height: 20,
                              width: 20,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10)
                              ),
                              child: Text("10" , style:
                              TextStyle(color: Colors.teal[800] , fontSize: 14),),
                            )
                          ],
                        ),
                      ),
                    ),

                    //3
                    Container(width: 70, child: Text("Status" ,),) ,

                    //4
                    Container(width: 70, child: Text("Calls",),),
                  ]
              ),
            ),
            //========================================
            Flexible(
                flex: 1,
                child: TabBarView(children: [
                  //camera
                  Container( color: Colors.black,),
                  //chats
                  ChatWidget(),
                  //status
                  StatusWidget(),
                  //calls
                  CallsWidget(),
            ]))

          ],
        ),
        
        floatingActionButton: FloatingActionButton(
            onPressed: (){} , 
        backgroundColor: Colors.teal[800],
          child: Icon(Icons.message , color: Colors.white,),
        ),

      ),
    );
  }
}