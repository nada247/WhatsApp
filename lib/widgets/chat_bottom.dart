import 'package:flutter/material.dart';

class ChatBottom extends StatelessWidget {
  const ChatBottom({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65,

      child: Row(
        children: [
          Container(
            margin: EdgeInsets.all(5),
            padding: EdgeInsets.symmetric(vertical: 5 , horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                Icon(Icons.emoji_emotions_outlined ,
                  color: Colors.black38, size:30 ,),
                SizedBox(width: 10,),
                Container(
                  width: 150,
                  child: TextFormField(
                    style: TextStyle(fontSize: 19),
                    decoration: InputDecoration(
                      hintText: "Message",
                      border: InputBorder.none
                    ),
                  ),
                ),
                
                Icon(Icons.attach_file , color: Colors.black38,),
                SizedBox(width: 15,),
                Icon(Icons.camera_alt , color: Colors.black38, size: 30,)
                
              ],
            ),

          ), 
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.teal[800] , 
              borderRadius: BorderRadius.circular(30),
            ),
            child: Icon(Icons.keyboard_voice , color: Colors.white, size: 30,),
          )
          
        ],
      ),
    );
  }
}
