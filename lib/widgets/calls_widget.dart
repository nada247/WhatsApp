import 'package:flutter/material.dart';

class CallsWidget extends StatelessWidget {
  const CallsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10 , vertical: 5),
        child: Column(children: [
          coverChat("images/1.webp", "Friend", "(3) Today, 12.11 pm") ,
          coverChat("images/2.webp", "Programmer", "(2) Today, 12.11 pm") ,
          coverChat("images/3.webp", "Backend", "(1) Today, 11.05 am") ,
          coverChat("images/11.webp", "Friend", "(4) Today, 10.15 pm") ,
          coverChat("images/12.png", "Programmer", "(2) Today, 12.11 am") ,
          coverChat("images/4.jpg", "Programmer2", "(3) Today, 01.25 pm"),
          coverChat("images/5.jpg", "Friend", "(3) Today, 12.11 am"),
          coverChat("images/6.jpg", "Best Friend", "(1) Today, 12.56 pm"),
        ],),
      ),
    );
  }
  Widget coverChat(image , name, time){
    return Container(
          margin: EdgeInsets.symmetric(vertical: 10.5),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: Image.asset(image,
                  height: 60,
                  width: 60,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(padding: EdgeInsets.only(left: 17),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name , style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    ),
                    SizedBox(height: 8,),
                    Row(
                      children: [
                        Icon(Icons.call_made , color: Colors.green,size: 19,),
                        SizedBox(width: 5,),
                        Text(time , style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Colors.black54,
                            fontSize: 16
                        ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Spacer(),
              Icon(Icons.call , color: Colors.green ,size: 20,)
            ],
          ),
    );
  }
}
