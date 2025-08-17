import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled/models/message.dart';

class chatBubble extends StatelessWidget {
  const chatBubble({
    required this.message,
    super.key,
  });
final Message message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
          padding: EdgeInsets.all(15),
          margin: EdgeInsets.only(right: 40.0,bottom: 17,left: 15),
          decoration: BoxDecoration(
              color: Color(0xff2B475E),
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                  bottomRight: Radius.circular(16)
              )
          ),
          child: Text(
            message.message,
            style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.bold,
                color: Colors.white
            ),)),
    );
  }
}


class chatBubbleForFriend extends StatelessWidget {
  const chatBubbleForFriend({
    required this.message,
    super.key,
  });
  final Message message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
          padding: EdgeInsets.all(15),
          margin: EdgeInsets.only(right: 40.0,bottom: 17,left: 15),
          decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                  bottomLeft: Radius.circular(16)
              )
          ),
          child: Text(
            message.message,
            style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.bold,
                color: Colors.white
            ),)),
    );
  }
}