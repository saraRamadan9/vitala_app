// import 'package:flutter/material.dart';

// class ChatScreen extends StatefulWidget {
//   const ChatScreen({super.key});

//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {

 

//   final TextEditingController messageController =
//       TextEditingController();

//   String messageText = "";

//   late String currentUser;

//   @override
//   void initState() {
//     super.initState();


//     currentUser = "user1"; 
//     currentUser = "user2"; 
//   }

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(

//       backgroundColor: Colors.white,

//       body: SafeArea(
//         child: Column(
//           children: [

//             Container(
//               height: 220,
//               width: double.infinity,

//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Color(0xff0A2A73),
//                     Color(0xff021B52),
//                   ],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),

//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(40),
//                 ),
//               ),

//               child: Stack(
//                 children: [

//                   Positioned(
//                     right: -70,
//                     top: -40,

//                     child: Container(
//                       width: 250,
//                       height: 250,

//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(.12),
//                         shape: BoxShape.circle,
//                       ),
//                     ),
//                   ),

//                   Padding(
//                     padding: const EdgeInsets.all(20),

//                     child: Column(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.start,

//                       children: [

//                         Row(
//                           mainAxisAlignment:
//                               MainAxisAlignment.spaceBetween,

//                           children: [

//                             IconButton(
//                               onPressed: () {},
//                               icon: const Icon(
//                                 Icons.menu,
//                                 color: Colors.white,
//                               ),
//                             ),

//                             Row(
//                               children: [

//                                 IconButton(
//                                   onPressed: () {},
//                                   icon: const Icon(
//                                     Icons.call,
//                                     color: Colors.white,
//                                   ),
//                                 ),

//                                 IconButton(
//                                   onPressed: () {},
//                                   icon: const Icon(
//                                     Icons.videocam,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),

//                         const SizedBox(height: 10),

//                         Row(
//                           children: [

//                             Stack(
//                               children: [

//                                 const CircleAvatar(
//                                   radius: 38,
//                                   backgroundImage: NetworkImage(
//                                     "https://i.pravatar.cc/300",
//                                   ),
//                                 ),

//                                 Positioned(
//                                   bottom: 3,
//                                   right: 3,

//                                   child: Container(
//                                     width: 15,
//                                     height: 15,

//                                     decoration: BoxDecoration(
//                                       color: Colors.green,
//                                       shape: BoxShape.circle,
//                                       border: Border.all(
//                                         color: Colors.white,
//                                         width: 2,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             const SizedBox(width: 15),

//                             Column(
//                               crossAxisAlignment:
//                                   CrossAxisAlignment.start,

//                               children: [

//                                 const Text(
//                                   "Connecting with",
//                                   style: TextStyle(
//                                     color: Colors.white70,
//                                     fontSize: 14,
//                                   ),
//                                 ),

//                                 const SizedBox(height: 4),

//                                 const Text(
//                                   "Dr. Laila Hossam",
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 24,
//                                   ),
//                                 ),

//                                 const SizedBox(height: 8),

//                                 Row(
//                                   children: [

//                                     ...List.generate(
//                                       5,
//                                       (index) => const Icon(
//                                         Icons.star,
//                                         color: Colors.amber,
//                                         size: 18,
//                                       ),
//                                     ),

//                                     const SizedBox(width: 8),

//                                     const Text(
//                                       "5.0",
//                                       style: TextStyle(
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // ================= CHAT AREA =================
//             Expanded(
//               child: Container(

//                 width: double.infinity,

//                 decoration: const BoxDecoration(
//                   color: Color(0xffF3F4F8),

//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(40),
//                     topRight: Radius.circular(40),
//                   ),
//                 ),

//                 child: Column(
//                   children: [

//                     const SizedBox(height: 25),

//                     const Padding(
//                       padding: EdgeInsets.symmetric(
//                         horizontal: 20,
//                       ),

//                       child: Align(
//                         alignment: Alignment.centerLeft,

//                         child: Text(
//                           "Message from Doctor (2)",

//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ),
//                     ),

//                     // const SizedBox(height: 20),

//                     // // ================= MESSAGES =================
//                     // Expanded(
//                     //   child: StreamBuilder<QuerySnapshot>(

//                     //     stream: _firestore
//                     //         .collection("messages")
//                     //         .orderBy("time", descending: false)
//                     //         .snapshots(),

//                         // builder: (context, snapshot) {

//                           // if (!snapshot.hasData) {
//                           //   return const Center(
//                           //     child: CircularProgressIndicator(),
//                           //   );
//                           // }

//                           // final messages =
//                           //     snapshot.data!.docs;

//                           // return ListView.builder(

//                           //   padding: const EdgeInsets.symmetric(
//                           //     horizontal: 15,
//                           //   ),

//                             // itemCount: messages.length,

//                             // itemBuilder: (context, index) {

//                             //   final message =
//                             //       messages[index].data()
//                             //           as Map<String, dynamic>;

//                             //   final text = message["text"];
//                             //   final sender = message["sender"];

//                               // bool isMe = sender == currentUser;

//                               // return Padding(
//                               //   padding: const EdgeInsets.only(
//                               //     bottom: 15,
//                               //   ),

//                                 child: Row(
//                                   mainAxisAlignment: isMe
//                                       ? MainAxisAlignment.end
//                                       : MainAxisAlignment.start,

//                                   crossAxisAlignment:
//                                       CrossAxisAlignment.end,

//                                   children: [

//                                     if (!isMe)
//                                       const CircleAvatar(
//                                         radius: 18,
//                                         backgroundImage: NetworkImage(
//                                           "https://i.pravatar.cc/300",
//                                         ),
//                                       ),

//                                     if (!isMe)
//                                       const SizedBox(width: 8),

//                                     Flexible(
//                                       child: Container(
//                                         padding: const EdgeInsets.symmetric(
//                                           horizontal: 18,
//                                           vertical: 14,
//                                         ),

//                                         decoration: BoxDecoration(
//                                           color: isMe
//                                               ? Colors.grey
//                                               : const Color(0xff123E91),

//                                           borderRadius:
//                                               BorderRadius.only(
//                                             topLeft:
//                                                 const Radius.circular(25),
//                                             topRight:
//                                                 const Radius.circular(25),
//                                             bottomLeft: Radius.circular(
//                                                 isMe ? 25 : 0),
//                                             bottomRight: Radius.circular(
//                                                 isMe ? 0 : 25),
//                                           ),
//                                         ),

//                                         child: Text(
//                                           text,
//                                           style: const TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 15,
//                                           ),
//                                         ),
//                                       ),
//                                     ),

//                                     if (isMe)
//                                       const SizedBox(width: 8),

//                                     if (isMe)
//                                       const CircleAvatar(
//                                         radius: 18,
//                                         backgroundImage: NetworkImage(
//                                           "https://i.pravatar.cc/301",
//                                         ),
//                                       ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           );
//                         },
//                       ),
//                     ),

//                     // ================= INPUT =================
//                     Container(

//                       margin: const EdgeInsets.all(12),

//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 15,
//                       ),

//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(30),
//                       ),

//                       child: Row(
//                         children: [

//                           Expanded(
//                             child: TextField(
//                               controller: messageController,
//                               onChanged: (value) {
//                                 messageText = value;
//                               },
//                               decoration: const InputDecoration(
//                                 hintText: "Type here...",
//                                 border: InputBorder.none,
//                               ),
//                             ),
//                           ),

//                           IconButton(
//                             onPressed: () async {

//                               if (messageText.trim().isEmpty) return;

//                               // await _firestore
//                               //     .collection("messages")
//                               //     .add({
//                               //   "text": messageText.trim(),
//                               //   "sender": currentUser,
//                               //   "time": FieldValue.serverTimestamp(),
//                               // });

//                               messageController.clear();
//                               messageText = "";
//                             },

//                             icon: const Icon(
//                               Icons.send,
//                               color: Colors.grey,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }