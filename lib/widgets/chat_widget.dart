import 'package:flutter/material.dart';
import 'package:whatsapp/pages/chat_page.dart';
import 'package:whatsapp/widgets/chat_sample.dart';

class ChatWidget extends StatelessWidget {

  const ChatWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10 , vertical: 5),
        child: Column(children: [
          coverChat("images/1.webp", "Friend", "3" , context) ,
          coverChat("images/2.webp", "Programmer", "2" , context) ,
          coverChat("images/3.webp", "Backend", "1" , context) ,
          coverChat("images/11.webp", "Friend", "8" , context) ,
          coverChat("images/12.png", "Programmer", "4" , context) ,
          coverChat("images/4.jpg", "Programmer2", "2", context),
          coverChat("images/5.jpg", "Friend", "10" , context),
          coverChat("images/6.jpg", "Best Friend", "1" , context),
          coverChat("images/7.jpg", "Friend", "3" , context),
          coverChat("images/8.jpg", "Backend", "2" , context),
          coverChat("images/9.jpg", "Frontend", "3" , context),
          coverChat("images/10.jpg", "FullStack", "1" ,context),
        ],),
      ),
    );
  }
  Widget coverChat(String image, String name, String message, BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatPage(image: image, name: name),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10.5),
        child: Row(
          children: [
            Hero(
              tag: image,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: Image.asset(
                  image,
                  height: 60,
                  width: 60,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Hi, how are you?!', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.black54)),
                ],
              ),
            ),
            Spacer(),
            Column(
              children: [
                Text("11:02", style: TextStyle(fontSize: 15, color: Colors.green, fontWeight: FontWeight.w500)),
                SizedBox(height: 6),
                Container(
                  width: 23,
                  height: 23,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(20)),
                  child: Text(message, style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white, fontSize: 16)),
                ) ,
              ],
            )
          ],
        ),
      ),
    );
  }

}
