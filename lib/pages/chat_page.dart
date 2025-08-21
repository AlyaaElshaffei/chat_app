import 'package:chat_app/constants/colors.dart';
import 'package:chat_app/models/chatModel.dart';
import 'package:chat_app/widgets/ChatBuble.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  ChatPage({super.key, required this.email});
   String? email;
  CollectionReference messages = FirebaseFirestore.instance.collection(
    "messages",
  );
  TextEditingController controller = TextEditingController();
  final scrollContloller = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: pcolor,
        automaticallyImplyLeading: false,
        title: Center(
          child: Text(
            "ScolarChat",
            style: TextStyle(color: SecColor, fontSize: 15),
          ),
        ),
      ),
      backgroundColor: SecColor,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: messages
                    .orderBy("createdAt", descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    List<Chatmodel> messagesList = [];
                    for (var doc in snapshot.data!.docs) {
                      var data = doc.data() as Map<String, dynamic>;
                      if (data.containsKey("message")) {
                        messagesList.add(Chatmodel.fromJison(data));
                      }
                    }
                    return 
                    ListView.builder(
                      controller: scrollContloller,
                      reverse: true,
                      itemCount: messagesList.length,
                      itemBuilder: (context, index) {
                        return messagesList[index].id==email ? 
                        
                         Chatbuble(message: messagesList[index]) : FriendChatbuble(message:  messagesList[index]);
                      },
                    );
                  } else {
                    return Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
            TextField(
              controller: controller,
              onSubmitted: (data) {
                messages.add({
                  'message': data,
                  'createdAt': FieldValue.serverTimestamp(),
                  'id': email
                });
                controller.clear();
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: pcolor),
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      messages.add({
                        'message': controller.text,
                        'createdAt': DateTime.now(),
                        'id':email,
                      });
                      controller.clear();
                      scrollContloller.animateTo(
                        0,
                        duration: Duration(microseconds: 500),
                        curve: Curves.easeIn,
                      );
                    }
                  },
                  icon: Icon(Icons.send),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: pcolor),
                ),
                hintText: "send message",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
