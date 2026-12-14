import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(LoqmanAcademyApp(prefs: prefs));
}

class LoqmanAcademyApp extends StatefulWidget {
  final SharedPreferences prefs;
  const LoqmanAcademyApp({super.key, required this.prefs});

  @override
  State<LoqmanAcademyApp> createState() => _LoqmanAcademyAppState();
}

class _LoqmanAcademyAppState extends State<LoqmanAcademyApp> {
  bool _isPashto = false;

  void _toggleLanguage() {
    setState(() {
      _isPashto = !_isPashto;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loqman English Academy',
      debugShowCheckedModeBanner: false,
      locale: _isPashto ? const Locale('ps', 'AF') : const Locale('en', 'US'),
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('ps', 'AF'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D47A1),
          secondary: const Color(0xFF00897B),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: MainDashboard(
        prefs: widget.prefs,
        isPashto: _isPashto,
        onToggleLanguage: _toggleLanguage,
      ),
    );
  }
}

// ==================== DATA MODELS ====================
class Question {
  final String questionEn;
  final String questionPs;
  final List<String> options;
  final int correctIndex;

  Question({
    required this.questionEn,
    required this.questionPs,
    required this.options,
    required this.correctIndex,
  });
}

class Lesson {
  final String id;
  final String category; // 'A1-B2', 'IELTS', 'Clinical'
  final String subCategory;
  final String titleEn;
  final String titlePs;
  final String contentEn;
  final String contentPs;
  final List<Map<String, String>> vocabulary;
  final String homeworkEn;
  final String homeworkPs;
  final List<Question> quiz;

  Lesson({
    required this.id,
    required this.category,
    required this.subCategory,
    required this.titleEn,
    required this.titlePs,
    required this.contentEn,
    required this.contentPs,
    required this.vocabulary,
    required this.homeworkEn,
    required this.homeworkPs,
    required this.quiz,
  });
}

// ==================== CURRICULUM DATA ====================
final List<Lesson> academyLessons = [
  // A1-B2 GENERAL ENGLISH
  Lesson(
    id: 'eng_1',
    category: 'A1-B2',
    subCategory: 'A1 - Grammar & Daily Conversation',
    titleEn: 'Lesson 1: Present Simple & Daily Introductions',
    titlePs: 'لومړی درس: ساده حال زمانه او ورځنۍ پېژندګلوي',
    contentEn:
        'The Present Simple tense is used to describe habits, general truths, and daily routines. Example: "I study clinical psychology every evening at 7 PM." Notice how we add -s or -es for third-person singular (he, she, it).',
    contentPs:
        'ساده حال زمانه (Present Simple) د عادتونو، عمومي حقایقو او ورځنیو کارونو د بیانولو لپاره کارول کېږي. بېلګه: "زه هر ماښام په ۷ بجو کلینیکي ارواپوهنه لولم." پام وکړئ چې د درېیم شخص مفرد (he, she, it) لپاره د فعل په پای کې -s یا -es زیاتوو.',
    vocabulary: [
      {'word': 'Routine', 'ps': 'ورځنی عادت / مهالوېش', 'ex': 'My morning routine starts at 6 AM.'},
      {'word': 'Fluent', 'ps': 'روان (په ژبه کې)', 'ex': 'She speaks fluent English and Pashto.'},
      {'word': 'Determine', 'ps': 'پرېکړه کول / ټاکل', 'ex': 'Hard work determines your success.'},
    ],
    homeworkEn: 'Write 5 sentences about your daily study routine using the Present Simple tense.',
    homeworkPs: 'د ساده حال زمانې په کارولو سره د خپل ورځني مطالعې مهالوېش په اړه ۵ جملې ولیکئ.',
    quiz: [
      Question(
        questionEn: 'Which sentence is grammatically correct?',
        questionPs: 'کومه جمله له ګرامري پلوه سمه ده؟',
        options: ['He study every day.', 'He studies every day.', 'He studying every day.'],
        correctIndex: 1,
      ),
      Question(
        questionEn: 'When do we use the Present Simple tense?',
        questionPs: 'موږ کله ساده حال زمانه کاروو؟',
        options: ['For habits and routines', 'Only for past events', 'For future dreams only'],
        correctIndex: 0,
      ),
      Question(
        questionEn: 'What does "Fluent" mean?',
        questionPs: 'د "Fluent" معنا څه ده؟',
        options: ['Slow', 'Able to speak smoothly and accurately', 'Difficult'],
        correctIndex: 1,
      ),
      Question(
        questionEn: 'Choose the correct form: "She ___ English at Loqman Academy."',
        questionPs: 'سمه بڼه انتخاب کړئ: "She ___ English at Loqman Academy."',
        options: ['learn', 'learns', 'learning'],
        correctIndex: 1,
      ),
      Question(
        questionEn: 'Negative form of "They work hard" is:',
        questionPs: 'د "They work hard" منفي بڼه کومه ده؟',
        options: ['They does not work hard', 'They do not work hard', 'They not work hard'],
        correctIndex: 1,
      ),
    ],
  ),
  Lesson(
    id: 'eng_2',
    category: 'A1-B2',
    subCategory: 'B1/B2 - Academic Reading & Writing',
    titleEn: 'Lesson 2: Constructing Complex Academic Paragraphs',
    titlePs: 'دویم درس: د علمي پراګرافونو جوړښت',
    contentEn:
        'A strong B2-level academic paragraph requires three parts: a clear Topic Sentence, Supporting Evidence/Examples, and a Concluding Sentence. Use cohesive devices like "Furthermore," "Consequently," and "Nevertheless."',
    contentPs:
        'د B2 کچې یو پیاوړی علمي پراګراف درې برخې لري: روښانه موضوعي جمله (Topic Sentence)، ملاتړي شواهد او بېلګې، او پایله‌ییزه جمله. د جملو د تړلو لپاره د "Furthermore" (سربېره پر دې) او "Consequently" (په پایله کې) په څېر کلمې وکاروئ.',
    vocabulary: [
      {'word': 'Cohesive', 'ps': 'تړلی / منسجم', 'ex': 'A cohesive essay is easy to follow.'},
      {'word': 'Nevertheless', 'ps': 'سره له دې هم', 'ex': 'The exam was hard; nevertheless, he passed.'},
      {'word': 'Hypothesis', 'ps': 'فرضیه', 'ex': 'Researchers tested their new hypothesis.'},
    ],
    homeworkEn: 'Write a 100-word paragraph explaining why learning English is vital for academic research.',
    homeworkPs: 'په ۱۰۰ کلمو کې یو پراګراف ولیکئ چې ولې د علمي څېړنو لپاره د انګلیسي زده‌کړه اړینه ده.',
    quiz: [
      Question(
        questionEn: 'What is the first sentence of an academic paragraph called?',
        questionPs: 'د علمي پراګراف لومړۍ جملې ته څه ویل کېږي؟',
        options: ['Concluding sentence', 'Topic sentence', 'Footnote'],
        correctIndex: 1,
      ),
      Question(
        questionEn: 'Which word shows contrast?',
        questionPs: 'کومه کلمه تضاد یا مخالفت ښيي؟',
        options: ['Furthermore', 'Nevertheless', 'Similarly'],
        correctIndex: 1,
      ),
      Question(
        questionEn: 'What does "Hypothesis" mean?',
        questionPs: 'د "Hypothesis" معنا څه ده؟',
        options: ['A proven law', 'A testable scientific assumption', 'A book title'],
        correctIndex: 1,
      ),
      Question(
        questionEn: 'Cohesive devices are used to:',
        questionPs: 'تړونکې کلمې (Cohesive devices) د څه لپاره کارول کېږي؟',
        options: ['Connect ideas smoothly', 'End the book', 'Delete sentences'],
        correctIndex: 0,
      ),
      Question(
        questionEn: 'A B2 writer should avoid:',
        questionPs: 'د B2 کچې لیکوال باید له څه شي ډډه وکړي؟',
        options: ['Clear structure', 'Slang in formal essays', 'Linking words'],
        correctIndex: 1,
      ),
    ],
  ),

  // IELTS PREPARATION
  Lesson(
    id: 'ielts_1',
    category: 'IELTS',
    subCategory: 'IELTS Writing Task 2 & Speaking Part 3',
    titleEn: 'IELTS Lesson 1: Opinion Essays & Abstract Speaking',
    titlePs: 'د آیلټس لومړی درس: د نظر مقالې او تحلیلي خبرې',
    contentEn:
        'In IELTS Writing Task 2, you must write at least 250 words in 40 minutes. Structure: Introduction (Paraphrase + Thesis), Body Paragraph 1, Body Paragraph 2, and Conclusion. In Speaking Part 3, extend your answers using PEEL (Point, Explain, Example, Link).',
    contentPs:
        'د IELTS Writing Task 2 په برخه کې باید په ۴۰ دقیقو کې لږ تر لږه ۲۵۰ کلمې ولیکئ. جوړښت: سریزه، لومړی اصلي پراګراف، دویم اصلي پراګراف، او پایله. د Speaking په درېیمه برخه کې خپل ځوابونه د PEEL میتود (نقطه، تشریح، بېلګه، تړاو) له مخې وغځوئ.',
    vocabulary: [
      {'word': 'Paraphrase', 'ps': 'په خپلو الفاظو بیانول', 'ex': 'Always paraphrase the essay prompt.'},
      {'word': 'Mitigate', 'ps': 'کمول / راټیټول', 'ex': 'Early therapy can mitigate anxiety symptoms.'},
      {'word': 'Ubiquitous', 'ps': 'هر ځای موجود', 'ex': 'Smartphones have become ubiquitous in education.'},
    ],
    homeworkEn: 'Paraphrase this IELTS prompt: "Some people believe mental health education should be mandatory in schools."',
    homeworkPs: 'دا د آیلټس پوښتنه په خپلو الفاظو (Paraphrase) ولیکئ: "ځینې خلک باور لري چې په ښوونځیو کې د رواني روغتیا زده‌کړه باید جبري وي."',
    quiz: [
      Question(
        questionEn: 'What is the minimum word count for IELTS Writing Task 2?',
        questionPs: 'د IELTS Writing Task 2 لپاره د کلمو لږ تر لږه شمېر څومره دی؟',
        options: ['150 words', '250 words', '500 words'],
        correctIndex: 1,
      ),
      Question(
        questionEn: 'What does "Mitigate" mean?',
        questionPs: 'د "Mitigate" معنا څه ده؟',
        options: ['Increase', 'Reduce or lessen', 'Ignore'],
        correctIndex: 1,
      ),
      Question(
        questionEn: 'In Speaking Part 3, what does PEEL stand for?',
