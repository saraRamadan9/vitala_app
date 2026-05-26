import '../model/message.dart';

class ChatController {
  List<Message> messages = [];

  ChatController() {
    messages.add(
      Message(
        text:
            " مرحبًا بك في فيتالا!\n"
            "أنا مساعدك الطبي الذكي \n\n"
            "أقدر أساعدك في:\n"
            "•  حجز دكتور\n"
            "• طلب أدوية من الصيدلية\n"
            "• توجيه لعمل تحاليل\n"
            "•  استشارة طبية مبدئية\n\n"
            "اكتب الاعراض اللي عندك  أو اختر من الاقتراحات ",
        isUser: false,
      ),
    );
  }

  void sendMessage(String text) {
    messages.add(Message(text: text, isUser: true));

    final response = getBotReply(text);

    messages.add(
      Message(
        text: response["text"]!,
        isUser: false,
        action: response["action"],
      ),
    );
  }

  Map<String, String> getBotReply(String message) {
    message = message.toLowerCase();

  
    if (message.contains("ما هو") ||
        message.contains("فيتالا") ||
        message.contains("عن التطبيق")) {
      return {
        "text":
            " فيتالا هو تطبيق طبي ذكي يساعدك في:\n"
            "• حجز دكاترة \n"
            "• طلب أدوية \n"
            "• عمل تحاليل \n"
            "• استشارات مبدئية ",
      };
    }

    
    if (message.contains("دكتور") ||
        message.contains("طبيب") ||
        message.contains("حجز")) {
      return {
        "text":
            " تمام، هوجهك لصفحة حجز الطبيب\n"
            "اختار التخصص المناسب لحالتك",
        "action": "doctor_booking",
      };
    }

 
    if (message.contains("دواء") ||
        message.contains("صيدلية") ||
        message.contains("علاج")) {
      return {
        "text":
            " يمكنك طلب الأدوية من الصيدلية داخل التطبيق\n"
            "لو الدواء مش متوفر، تقدر تطلبه وسنقوم بإشعارك عند توفره ",
        "action": "pharmacy",
      };
    }

    
    if (message.contains("دوخة") ||
        message.contains("دوار") ||
        message.contains("حاسس بدوخة") ||
        message.contains("تعب") ||
        message.contains("إرهاق")) {
      return {
        "text":
            " الأعراض دي ممكن تكون بسبب:\n"
            "• أنيميا\n"
            "• انخفاض ضغط الدم\n"
            "• قلة النوم\n"
            "• الجفاف أو سوء التغذية\n\n"

            " نصائح مبدئية:\n"
            "• خذ قسط من الراحة \n"
            "• اشرب سوائل كفاية \n"
            "• تناول وجبة خفيفة متوازنة \n"
            "• ممكن مسكن بسيط لو في صداع (حسب حالتك)\n\n"

            " لو الأعراض مستمرة:\n"
            "من الافضل زياره الدكتور \n\n"

            "التخصص المناسب:\n"
            "باطنة\n",
        "action": "doctor_booking",
      };
    }

  
    if (message.contains("صداع")) {
      return {
        "text":
            "الصداع غالبًا سببه:\n"
            "• توتر\n"
            "• قلة نوم\n"
            "• إجهاد العين\n\n"

            " نصائح:\n"
            "• راحة في مكان هادئ\n"
            "• شرب مياه\n"
            "• تقليل الموبايل\n\n"

            " لو مستمر:\n"
            "التخصص المناسب: مخ وأعصاب",
        "action": "doctor_booking",
      };
    }

   
    if (message.contains("برد") || message.contains("سخونية")) {
      return {
        "text":
            " غالبًا نزلة برد بسيطة\n\n"
            " نصائح:\n"
            "• سوائل دافئة\n"
            "• راحة\n"
            "• خافض حرارة عند الحاجة\n\n"
            "لو زادت الأعراض → باطنة",
        "action": "doctor_booking",
      };
    }


    if (message.contains("عايز تحليل")) {
      return {
        "text":
            " اه تقدر تحجز التحاليل من هنا :\n",

        "action": "lab",
      };
    }


   
    return {
      "text":
          " أنا مساعد طبي مبدئي\n"
          "أقدر أساعدك في الأعراض البسيطة أو توجيهك للطبيب المناسب\n\n"
          "لو الحالة قوية أو مستمرة → الأفضل زيارة مختص ",
    };
  }
}