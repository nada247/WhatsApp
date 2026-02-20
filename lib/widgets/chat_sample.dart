import 'package:custom_clippers/custom_clippers.dart';
import 'package:flutter/material.dart';

class ChatSample extends StatefulWidget {
  const ChatSample({super.key});

  @override
  State<ChatSample> createState() => _ChatSampleState();
}

class _ChatSampleState extends State<ChatSample> {

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: EdgeInsets.only(right:90),
        child: Container(
          child: ClipPath(
            clipper: UpperNipMessageClipperTwo(MessageType.receive),
            child: Container(
              padding: EdgeInsets.only(top: 10 , bottom: 10 , left: 25 , right: 10),
              decoration: BoxDecoration(
                color: Colors.white,
              ),
              child: Text("Hi ,Who are you ?" ,
                style: TextStyle(fontSize: 17),),
            ),
          ),
        ),
        ),


         Container(
           alignment: Alignment.centerRight,
           margin: EdgeInsets.only(top: 20 , left: 80 , bottom: 15 , right: 10),
           child: ClipPath(
              clipper: UpperNipMessageClipperTwo(MessageType.send),
              child: Container(
                padding:
                EdgeInsets.only(top: 10 , bottom: 10 , left: 20 , right: 20 ),
                decoration: BoxDecoration(
                  color: Colors.lightGreen[100],
                ),
                child: Text("I am fine Thank you , Are you well ?" ,
                  style: TextStyle(fontSize: 17),),
              ),
            ),
          ),

      ],
    );
  }
}
