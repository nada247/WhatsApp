import 'package:flutter/material.dart';
import 'package:whatsapp/widgets/chat_bottom.dart';
import 'package:whatsapp/widgets/chat_sample.dart';

class ChatPage extends StatelessWidget {
  final String image;
  final String name;

  const ChatPage({super.key, required this.image, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(65),
        child: AppBar(
          elevation: 0,

          actions: [
            Padding(
              padding: EdgeInsets.only(top: 10,right: 5),
              child: Icon(Icons.videocam,
                  size: 25,
                  color: Colors.white
              ),
            ),

            Padding(
                padding: EdgeInsets.only(top: 10,right: 5),
                child: Icon(Icons.call,
                    size: 25,
                    color: Colors.white
                )
            ),

            Padding(
                padding: EdgeInsets.only(top: 10,right: 5),
                child: Icon(Icons.more_vert,
                    size: 25,
                    color: Colors.white
                )
            )
          ],
          leading: Padding(
            padding: EdgeInsets.only(left:10,top:5),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back, color: Colors.white, size: 25),
            ),
          ),
          title: Padding(
            padding: EdgeInsets.only(top:5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Hero(
                  tag: image,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.asset(image, height: 45, width: 45),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left:10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: TextStyle(fontSize:19, color: Colors.white)),
                      SizedBox(height:5),
                      Text('online', style: TextStyle(fontSize:15, color: Colors.white.withAlpha(200))),
                    ],
                  ),
                ),
              ],
            ),

          ),
        ),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(image), // ممكن تحطي صورة ثانية للخلفية لو تحبي
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.only(top: 10,left: 8,bottom: 80),
          child: Column(
            children: [
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.yellow[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  width: 300,
                  margin: EdgeInsets.only(bottom: 20),
                  padding: EdgeInsets.all(8),
                  child: Text(
                    "Message and call are end-to-end encrypted. No one outside of this chat can read or listen.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13.5,color: Colors.black54),
                  ),
                ),
              ) ,
              //=========================================================
              ChatSample(),
              ChatSample(),
              ChatSample(),
              ChatSample(),

            ],
          ),
        ),
      ),

      bottomSheet: ChatBottom(),

    );
  }
}
