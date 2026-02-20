import 'package:flutter/material.dart';

class StatusWidget extends StatefulWidget {
  const StatusWidget({super.key});

  @override
  State<StatusWidget> createState() => _StatusWidgetState();
}

class _StatusWidgetState extends State<StatusWidget> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
        child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey ,width: 3),
                  borderRadius: BorderRadius.circular(40)
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(40),
                  child: Image.asset('images/9.jpg' ,
                    height: 58 , width: 58, fit: BoxFit.cover,),
                ),
              ),
          Padding(
            padding:EdgeInsets.only(left: 10),
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('My Status',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                SizedBox(height:7,),
                Text('Today, 11:30 am ',style: TextStyle(fontSize: 15),),
              ],
            ),
          ),
              Spacer(),
              Icon(Icons.more_vert , color: Colors.teal[800],),
            ],
          ),
          SizedBox(height: 12,),
          Container(
            alignment: Alignment.centerLeft,
            child: Text('Recent Updates',style:
            TextStyle( color: Colors.black.withValues(alpha: 0.6),
                fontWeight: FontWeight.w500,fontSize: 16),),
          ),

          for(int i=4;i<9;i++)

          Container(
      margin: EdgeInsets.symmetric(vertical: 12),
      child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(1.5),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.green ,width: 3),
                    borderRadius: BorderRadius.circular(40)
                ),
                child: ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: Image.asset("images/$i.jpg",
                 height: 60,
                 width: 60,
                  fit: BoxFit.cover,
                 ),
                             ),
              ),
          Padding(padding: EdgeInsets.only(left: 20),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Friend" , style: TextStyle(
                 fontSize: 18,
                  fontWeight: FontWeight.bold,
            ),
        ),
        SizedBox(height: 8,),
        Text('Today 1:35' ,style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.black54
        ),),
        ],
      ),
          ),

          ]
          ),
          ),
          ])
    );
  }
}