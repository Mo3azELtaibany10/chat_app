import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled/models/message.dart';
import 'package:untitled/pages/login_screen/login_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../components/cht_bubble.dart';

class ChatPage extends StatelessWidget
{

  FirebaseFirestore firestore = FirebaseFirestore.instance;
  CollectionReference messages = FirebaseFirestore.instance.collection('messages');

  TextEditingController controller = TextEditingController();

  ScrollController _scrollController = ScrollController();


  @override
  Widget build(BuildContext context) {
    var email = ModalRoute.of(context)!.settings.arguments;
    return StreamBuilder<QuerySnapshot>(
        stream: messages.orderBy('createdAt',descending: true).snapshots(),
        builder: (context,snapshot) {
     if (snapshot.hasData)
     {
       List<Message> messagesList=[];
       for (int i =0 ; i< snapshot.data!.docs.length;i++)
       {
         messagesList.add(Message.fromJson(snapshot.data!.docs[i]));
       }
       return Scaffold(
         appBar: AppBar(
             automaticallyImplyLeading: false,
             // leading: IconButton(onPressed: ()
             // {
             //   Navigator.pop(context);
             // },
             //   icon: Icon(CupertinoIcons.back),color: Colors.white,),
             backgroundColor: Color(0xff2B475E),
             title: Row(
               mainAxisAlignment: MainAxisAlignment.center,
               children:
               [
                 Image(image: AssetImage('assets/images/graduation.png'),
                   height: 60.0,
                 ),
                 SizedBox(
                   width: 3.0,
                 ),
                 Text('Chat',
                   style: TextStyle(
                       fontSize: 30.0,
                       fontWeight: FontWeight.bold,
                       color: Colors.white
                   ),)
               ],
             )
         ),
         body: Column(
           children: [
             Expanded(
               child: ListView.builder(
                 reverse: true,
                 physics: BouncingScrollPhysics(),
                 controller: _scrollController,
                 itemCount: messagesList.length,
                 itemBuilder: (context, index)
                 {
                   return messagesList[index].id==email? chatBubble(message: messagesList[index],):chatBubbleForFriend(message: messagesList[index]);
                 },
               ),
             ),
             Padding(
               padding: const EdgeInsets.symmetric(
                   horizontal: 10.0,
                   vertical: 5
               ),
               child: TextFormField(
                 keyboardType: TextInputType.visiblePassword,
                 controller: controller,
                 onFieldSubmitted: (data)
                 {
                   if (data.isEmpty) return;
                   messages.add({
                     'messages':data,
                     'createdAt' : DateTime.now(),
                     'id' : email
                   });
                   controller.clear();
                   _scrollController.animateTo(
                     0,
                     curve: Curves.easeIn,
                     duration: const Duration(milliseconds:500),
                   );
                 }
                 ,
                 cursorColor: Color(0xff2B475E),
                 decoration: InputDecoration(
                     suffixIcon: IconButton(
                       onPressed: () {
                         final data = controller.text.trim();
                         if (data.isEmpty) return;

                         messages.add({
                           'messages': data,
                           'createdAt': DateTime.now(),
                           'id': email,
                         });
                         controller.clear();
                         Future.delayed(Duration(milliseconds: 100), () {
                           _scrollController.animateTo(
                             0,
                             duration: Duration(milliseconds: 500),
                             curve: Curves.easeIn,
                           );
                         });
                       },
                       icon: Icon(Icons.send),
                       color: Color(0xff2B475E),
                     ),
                     focusedBorder:OutlineInputBorder(
                         borderRadius: BorderRadius.circular(15.0),
                         borderSide: BorderSide(color: Color(0xff2B475E))
                     ),
                     hintStyle: TextStyle(
                         fontSize: 15,
                         color: Colors.grey
                     ),
                     hintText: 'Type a message',
                     border: OutlineInputBorder(
                         borderRadius: BorderRadius.circular(15)
                     )
                 ),
               ),
             )
           ],
         ),
       );
     }else
     {
       return Text('Loading....');
     }
    }
    );
  }
}


