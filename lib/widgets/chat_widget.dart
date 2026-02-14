import 'package:flutter/material.dart';

class ChatWidget extends StatelessWidget {
  const ChatWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15 , vertical: 5),
        child: Column(children: [
          coverChat("images/1.webp", "Friend", "3") ,
          coverChat("images/2.webp", "Programmer", "2") ,
          coverChat("images/3.webp", "Backend", "1") ,
          coverChat("images/11.webp", "Friend", "8") ,
          coverChat("images/12.png", "Programmer", "4") ,
          coverChat("images/4.jpg", "Programmer2", "2"),
          coverChat("images/5.jpg", "Friend", "10"),
          coverChat("images/6.jpg", "Best Friend", "1"),
          coverChat("images/7.jpg", "Friend", "3"),
          coverChat("images/8.jpg", "Backend", "2"),
          coverChat("images/9.jpg", "Frontend", "3"),
          coverChat("images/10.jpg", "FullStack", "1"),
        ],),
      ),
    );
  }
  Widget coverChat(image , name, message){
    return
      InkWell(
        onTap: (){},
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: Image.asset(image,
                  height: 65,
                  width: 65,
                ),
              ),
              Padding(padding: EdgeInsets.only(left: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name , style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    ),
                    SizedBox(height: 8,),
                    Text('Hi, how are you?!' ,style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54
                    ),),
                  ],
                ),
              ),
              Spacer(),
              Column(
                children: [
                  Text("11:02" , style: TextStyle(
                      fontSize: 15,
                      color: Colors.green,
                      fontWeight: FontWeight.w500
                  ),),

                  SizedBox(height: 6,),
                  Container(
                    width: 25,
                    height: 25,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: Text(message , style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        fontSize: 16
                    ),),
                  )


                ],
              )
            ],
          ),
        ),
      );
  }
}
