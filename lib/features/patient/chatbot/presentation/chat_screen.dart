import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';

import '../controller/chat_controller.dart';
import '../model/message.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatController chatController = ChatController();
  final TextEditingController controller = TextEditingController();

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      chatController.sendMessage(text);
    });

    controller.clear();
  }

  void handleAction(String? action) {
    if (action == "pharmacy") {
      context.push("/pharmacy");
    } else if (action == "doctor_booking") {
      context.push("/appointment");
    } else if (action == "lab") {
      context.push("/labs");
    }
   
  }

  @override
  Widget build(BuildContext context) {
    List<Message> messages = chatController.messages;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Vitala AI Assistant",
          style: TextStyle(
            color: AppColors.primarycolor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: CustomBackButton(color: AppColors.primarycolor),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];

                return Row(
                  mainAxisAlignment: msg.isUser
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (!msg.isUser) ...[
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: AppColors.primarycolor,
                        backgroundImage: const AssetImage("assets/ai.png"),
                      ),
                      const SizedBox(width: 8),
                    ],

                    Column(
                      crossAxisAlignment: msg.isUser
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.all(12),
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.7,
                          ),
                          decoration: BoxDecoration(
                            color: msg.isUser
                                ? const Color(0xff737D85)
                                : AppColors.primarycolor,
                            borderRadius: msg.isUser
                                ? const BorderRadius.only(
                                    topLeft: Radius.circular(15),
                                    topRight: Radius.circular(15),
                                    bottomLeft: Radius.circular(15),
                                    bottomRight: Radius.zero,
                                  )
                                : const BorderRadius.only(
                                    topLeft: Radius.circular(15),
                                    topRight: Radius.circular(15),
                                    bottomLeft: Radius.zero,
                                    bottomRight: Radius.circular(15),
                                  ),
                          ),
                          child: Text(
                            msg.text,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ),

                        if (!msg.isUser && msg.action != null)
                          GestureDetector(
                            onTap: () => handleAction(msg.action),
                            child: Container(
                              margin: const EdgeInsets.only(top: 4),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                "فتح القسم",
                                style: TextStyle(
                                  color: AppColors.primarycolor,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),

                    if (msg.isUser) ...[
                      const SizedBox(width: 8),
                      const CircleAvatar(
                        radius: 18,
                        backgroundImage: AssetImage("assets/person.png"),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),

          Container(
            height: 45,
            margin: const EdgeInsets.only(bottom: 5),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                suggestionChip("ما هو فيتالا"),
                suggestionChip("أريد دكتور"),
                suggestionChip("أحتاج دواء"),
                suggestionChip("حاسس بدوخة"),
                suggestionChip("عايز تحليل"),
              ],
            ),
          ),

          SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.black12)),
              ),
              child: CustomTextField(
                label: "",
                fillColor: const Color(0xffF1F5F9),
                hinttext: "اكتب عرضك أو سؤالك الطبي...",
                controller: controller,
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () => sendMessage(controller.text),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget suggestionChip(String text) {
    return GestureDetector(
      onTap: () => sendMessage(text),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xff737D85),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}