import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'data.dart';

class MainDashboard extends StatefulWidget {
  final SharedPreferences prefs;
  final bool isPashto;
  final VoidCallback onToggleLanguage;

  const MainDashboard({
    super.key,
    required this.prefs,
    required this.isPashto,
    required this.onToggleLanguage,
  });

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  int index = 0;
  final notifications = FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    _configureNotifications();
  }

  Future<void> _configureNotifications() async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Kabul'));
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await notifications.initialize(
      const InitializationSettings(android: android),
    );
    final androidPlugin =
        notifications.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    await androidPlugin?.requestNotificationsPermission();
  }

  Future<void> scheduleDailyReminder() async {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      19,
    );
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    await notifications.zonedSchedule(
      1,
      'Loqman English Academy',
      widget.isPashto ? 'نن خپل درس شروع کړئ.' : 'Time for your daily lesson.',
      scheduled,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_lesson',
          'Daily lessons',
          channelDescription: 'Daily learning reminder',
          importance: Importance.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      CoursesTab(prefs: widget.prefs, isPashto: widget.isPashto),
      VocabTab(prefs: widget.prefs, isPashto: widget.isPashto),
      AiTutorTab(prefs: widget.prefs, isPashto: widget.isPashto),
      ProgressTab(prefs: widget.prefs, isPashto: widget.isPashto),
    ];

    if (!widget.prefs.containsKey('reminder_configured')) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await scheduleDailyReminder();
        await widget.prefs.setBool('reminder_configured', true);
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isPashto
              ? 'لقمان انګلیسي اکاډمي'
              : 'Loqman English Academy',
        ),
        actions: [
          TextButton.icon(
            onPressed: widget.onToggleLanguage,
            icon: const Icon(Icons.language),
            label: Text(widget.isPashto ? 'English' : 'پښتو'),
          ),
        ],
      ),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.school),
            label: widget.isPashto ? 'کورسونه' : 'Courses',
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book),
            label: widget.isPashto ? 'لغاتونه' : 'Vocab',
          ),
          NavigationDestination(
            icon: const Icon(Icons.smart_toy),
            label: widget.isPashto ? 'AI ښوونکی' : 'AI Tutor',
          ),
          NavigationDestination(
            icon: const Icon(Icons.analytics),
            label: widget.isPashto ? 'پرمختګ' : 'Progress',
          ),
        ],
      ),
    );
  }
}

class VocabTab extends StatefulWidget {
  final SharedPreferences prefs;
  final bool isPashto;

  const VocabTab({super.key, required this.prefs, required this.isPashto});

  @override
  State<VocabTab> createState() => _VocabTabState();
}

class _VocabTabState extends State<VocabTab> {
  @override
  Widget build(BuildContext context) {
    final words = widget.prefs.getStringList('vocabulary') ?? <String>[];
    if (words.isEmpty) {
      return Center(
        child: Text(
          widget.isPashto
              ? 'تر اوسه هیڅ لغتونه خوندي شوي نه دي.'
              : 'No saved words yet.',
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: words.length,
      itemBuilder: (context, index) => Card(
        child: ListTile(
          leading: const CircleAvatar(child: Icon(Icons.bookmark)),
          title: Text(words[index]),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              words.removeAt(index);
              await widget.prefs.setStringList('vocabulary', words);
              setState(() {});
            },
          ),
        ),
      ),
    );
  }
}

class AiTutorTab extends StatefulWidget {
  final SharedPreferences prefs;
  final bool isPashto;

  const AiTutorTab({
    super.key,
    required this.prefs,
    required this.isPashto,
  });

  @override
  State<AiTutorTab> createState() => _AiTutorTabState();
}

class _AiTutorTabState extends State<AiTutorTab> {
  final messageController = TextEditingController();
  final keyController = TextEditingController();
  final chat = <Map<String, String>>[];
  bool sending = false;

  @override
  void initState() {
    super.initState();
    keyController.text = widget.prefs.getString('gemini_api_key') ?? '';
  }

  Future<void> send() async {
    final message = messageController.text.trim();
    if (message.isEmpty || sending) return;
    messageController.clear();
    setState(() {
      chat.add({'role': 'You', 'text': message});
      sending = true;
    });

    final key = keyController.text.trim();
    if (key.isEmpty) {
      setState(() {
        chat.add({
          'role': 'AI Tutor',
          'text': widget.isPashto
              ? 'پرانيستې کار: د خپلې لسېس شده Gemini API key ثبت کړئ؛ پرته له دې AI آنلاین نشي.'
              : 'Offline-safe mode: enter your own Gemini API key to enable online AI. No service is charged automatically.',
        });
        sending = false;
      });
      return;
    }

    await widget.prefs.setString('gemini_api_key', key);
    try {
      final response = await http.post(
        Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$key',
        ),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {
                  'text':
                      'You are an English and clinical psychology tutor. Answer clearly in English and Pashto when useful. Correct grammar and explain the improvement. User: $message',
                },
              ],
            },
          ],
        }),
      );
      if (response.statusCode != 200) {
        throw Exception('API response ${response.statusCode}');
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final reply = data['candidates'][0]['content']['parts'][0]['text']
          as String;
      setState(() {
        chat.add({'role': 'AI Tutor', 'text': reply});
      });
    } catch (_) {
      setState(() {
        chat.add({
          'role': 'AI Tutor',
          'text': widget.isPashto
              ? 'AI آنلاین موجود نه دی. انټرنېټ یا API key وګورئ.'
              : 'AI is unavailable. Check your internet connection and API key.',
        });
      });
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  @override
  void dispose() {
    messageController.dispose();
    keyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: TextField(
            controller: keyController,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Your Gemini API key (optional)',
              border: OutlineInputBorder(),
              hintText: 'Not added by the app',
            ),
          ),
        ),
        Expanded(
          child: chat.isEmpty
              ? Center(
                  child: Text(
                    widget.isPashto
                        ? 'انګلیسي جمله ولیکئ.'
                        : 'Write an English sentence.',
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: chat.length,
                  itemBuilder: (context, index) => Card(
                    child: ListTile(
                      title: Text(chat[index]['role']!),
                      subtitle: Text(chat[index]['text']!),
                    ),
                  ),
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: messageController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Message',
                  ),
                  onSubmitted: (_) => send(),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: sending ? null : send,
                icon: sending
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.send),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ProgressTab extends StatelessWidget {
  final SharedPreferences prefs;
  final bool isPashto;

  const ProgressTab({
    super.key,
    required this.prefs,
    required this.isPashto,
  });

  @override
  Widget build(BuildContext context) {
    final history = prefs.getStringList('attempt_history') ?? <String>[];
    var completed = 0;
    var totalScore = 0;
    for (final lesson in academyLessons) {
      final score = prefs.getInt('score_${lesson.id}') ?? 0;
      if (score >= 80) completed++;
      totalScore += score;
    }
    final average =
        academyLessons.isEmpty ? 0 : (totalScore / academyLessons.length).round();

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Row(
          children: [
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        '$completed',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(isPashto ? 'بشپړ شوي' : 'Completed'),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        '$average%',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(isPashto ? 'منځنۍ نمره' : 'Average'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          isPashto ? 'د ازموینو تاریخچه' : 'Attempt history',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        if (history.isEmpty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              isPashto ? 'تاریخچه نه شتون لري.' : 'No attempts yet.',
            ),
          ),
        ...history.map((raw) {
          final item = jsonDecode(raw) as Map<String, dynamic>;
          return Card(
            child: ListTile(
              leading: const Icon(Icons.history),
              title: Text(item['lesson'].toString()),
              trailing: Text('${item['score']}%'),
              subtitle: Text(item['time'].toString()),
            ),
          );
        }),
      ],
    );
  }
}

class CoursesTab extends StatefulWidget {
  final SharedPreferences prefs;
  final bool isPashto;

  const CoursesTab({super.key, required this.prefs, required this.isPashto});

  @override
  State<CoursesTab> createState() => _CoursesTabState();
}

class _CoursesTabState extends State<CoursesTab> {
  String category = 'ALL';

  bool unlocked(int index) {
    if (index == 0) return true;
    return (widget.prefs.getInt('score_${academyLessons[index - 1].id}') ??
            0) >=
        80;
  }

  @override
  Widget build(BuildContext context) {
    final lessons = category == 'ALL'
        ? academyLessons
        : academyLessons.where((lesson) => lesson.category == category).toList();

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(8),
          child: Row(
            children: ['ALL', 'A1-B2', 'IELTS', 'Clinical'].map((value) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(value),
                  selected: category == value,
                  onSelected: (_) => setState(() => category = value),
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: lessons.length,
            itemBuilder: (context, index) {
              final lesson = lessons[index];
              final globalIndex = academyLessons.indexOf(lesson);
              final open = unlocked(globalIndex);
              final score =
                  widget.prefs.getInt('score_${lesson.id}') ?? 0;
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        open ? const Color(0xFF0D47A1) : Colors.grey,
                    child: Icon(open ? Icons.play_arrow : Icons.lock,
                        color: Colors.white),
                  ),
                  title: Text(
                    widget.isPashto ? lesson.titlePashto : lesson.titleEnglish,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${lesson.subtitle} • ${widget.isPashto ? "نمره" : "Score"}: $score%',
                  ),
                  onTap: open
                      ? () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => LessonScreen(
                                lesson: lesson,
                                prefs: widget.prefs,
                                isPashto: widget.isPashto,
                              ),
                            ),
                          ).then((_) => setState(() {}))
                      : () => ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                widget.isPashto
                                    ? 'لومړی ۸۰٪ نمره ترلاسه کړئ.'
                                    : 'Score at least 80% in the previous lesson.',
                              ),
                            ),
                          ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class LessonScreen extends StatefulWidget {
  final Lesson lesson;
  final SharedPreferences prefs;
  final bool isPashto;

  const LessonScreen({
    super.key,
    required this.lesson,
    required this.prefs,
    required this.isPashto,
  });

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  final tts = FlutterTts();
  final answers = <int, int>{};

  Future<void> submit() async {
    var correct = 0;
    for (var i = 0; i < widget.lesson.quiz.length; i++) {
      if (answers[i] == widget.lesson.quiz[i].answer) correct++;
    }
    final percent = widget.lesson.quiz.isEmpty
        ? 0
        : ((correct / widget.lesson.quiz.length) * 100).round();

    await widget.prefs.setInt('score_${widget.lesson.id}', percent);
    final history =
        widget.prefs.getStringList('attempt_history') ?? <String>[];
    history.insert(
      0,
      jsonEncode({
        'lesson': widget.lesson.id,
        'score': percent,
        'time': DateTime.now().toIso8601String(),
      }),
    );
    await widget.prefs.setStringList(
      'attempt_history',
      history.take(100).toList(),
    );

    if (!mounted) return;
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(percent >= 80
            ? (widget.isPashto ? 'مبارک! تاسې بریالی یاست' : 'Passed')
            : (widget.isPashto ? 'بیا هڅه وکړئ' : 'Try Again')),
        content: Text(
          '$percent% - ${widget.isPashto ? "د لیږد لپاره ۸۰٪ اړین دی." : "80% is required."}',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              if (percent >= 80) Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    final cached = widget.prefs.getBool('offline_${lesson.id}') ?? false;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isPashto ? lesson.titlePashto : lesson.titleEnglish,
        ),
        actions: [
          IconButton(
            tooltip: widget.isPashto ? 'آفلاین' : 'Offline',
            onPressed: () async {
              await widget.prefs.setBool('offline_${lesson.id}', !cached);
              setState(() {});
            },
            icon: Icon(cached ? Icons.offline_pin : Icons.download),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          ElevatedButton.icon(
            onPressed: () => tts.speak(lesson.contentEnglish),
            icon: const Icon(Icons.volume_up),
            label: const Text('Listen in English'),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(lesson.contentEnglish),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              lesson.contentPashto,
              textDirection: TextDirection.rtl,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            widget.isPashto ? 'اهم لغات' : 'Vocabulary',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          ...lesson.vocabulary.map((word) => ListTile(
                title: Text('${word.word} — ${word.pashto}'),
                subtitle: Text(word.example),
                trailing: IconButton(
                  icon: const Icon(Icons.bookmark_add),
                  onPressed: () async {
                    final saved =
                        widget.prefs.getStringList('vocabulary') ?? <String>[];
                    if (!saved.contains(word.word)) {
                      saved.add(word.word);
                      await widget.prefs.setStringList('vocabulary', saved);
                    }
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Saved to vocabulary')),
                    );
                  },
                ),
              )),
          const Divider(),
          Text(
            '${widget.isPashto ? "کورنۍ دنده" : "Homework"}: '
            '${widget.isPashto ? lesson.homeworkPashto : lesson.homeworkEnglish}',
            style: const TextStyle(
              color: Colors.deepOrange,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Divider(),
          ...List.generate(lesson.quiz.length, (i) {
            final question = lesson.quiz[i];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${i + 1}. ${widget.isPashto ? question.pashto : question.english}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                ...List.generate(question.options.length, (option) {
                  return RadioListTile<int>(
                    contentPadding: EdgeInsets.zero,
                    title: Text(question.options[option]),
                    value: option,
                    groupValue: answers[i],
                    onChanged: (value) =>
                        setState(() => answers[i] = value!),
                  );
                }),
              ],
            );
          }),
          ElevatedButton(
            onPressed: submit,
            child: Text(
              widget.isPashto ? 'ازموینه وسپارئ' : 'Submit Quiz',
            ),
          ),
        ],
      ),
    );
  }
}
