class Message {
  final String text;
  final bool isUser;
  final String? action; 

  Message({
    required this.text,
    required this.isUser,
    this.action,
  });
}