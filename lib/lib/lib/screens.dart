import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'data.dart';

class MainDashboard extends StatefulWidget {
  final SharedPreferences prefs;
  final bool isPashto;
  final VoidCallback onToggleLanguage;
  const MainDashboard({super.key, required this.prefs, required this.isPashto, required this.onToggleLanguage});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  int _idx = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      CoursesTab(prefs: widget.prefs, isPashto: widget.isPashto),
      VocabTab(prefs: widget.prefs, isPashto: widget.isPashto),
      AiTutorTab(prefs: widget.prefs, isPashto: widget.isPashto),
      ProgressTab(prefs: widget.prefs, isPashto: widget.isPashto),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isPashto ? 'لقمان انګلیسي اکاډمي' : 'Loqman English Academy', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0D47A1),
        actions: [
          TextButton.icon(
            onPressed: widget.onToggleLanguage,
            icon: const Icon(Icons.language, color: Colors.white),
            label: Text(widget.isPashto ? 'English' : 'پښتو', style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: pages[_idx],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _idx,
        onDestinationSelected: (i) => setState(() => _idx = i),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.school), label: widget.isPashto ? 'کورسونه' : 'Courses'),
          NavigationDestination(icon: const Icon(Icons.menu_book), label: widget.isPashto ? 'لغاتونه' : 'Vocab'),
          NavigationDestination(icon: const Icon(Icons.smart_toy), label: widget.isPashto ? 'AI ښوونکی' : 'AI Tutor'),
          NavigationDestination(icon: const Icon(Icons.analytics), label: widget.isPashto ? 'پرمختګ' : 'Progress'),
        ],
      ),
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
  String _cat = 'ALL';

  bool _unlocked(int i) => i == 0 || (widget.prefs.getInt('score_${academyLessons[i - 1].id}') ?? 0) >= 80;

  @override
  Widget build(BuildContext context) {
    final list = _cat == 'ALL' ? academyLessons : academyLessons.where((l) => l.cat == _cat).toList();
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(8),
          child: Row(
            children: ['ALL', 'A1-B2', 'IELTS', 'Clinical'].map((c) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(label: Text(c), selected: _cat == c, onSelected: (_) => setState(() => _cat = c)),
            )).toList(),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: list.length,
            itemBuilder: (ctx, i) {
              final l = list[i];
              final gIdx = academyLessons.indexOf(l);
              final open = _unlocked(gIdx);
              final sc = widget.prefs.getInt('score_${l.id}') ?? 0;
              return Card(
                child: ListTile(
                  leading: CircleAvatar(backgroundColor: open ? const Color(0xFF0D47A1) : Colors.grey, child: Icon(open ? Icons.play_arrow : Icons.lock, color: Colors.white)),
                  title: Text(widget.isPashto ? l.tPs : l.tEn, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${l.sub} • Score: $sc%'),
                  onTap: () {
                    if (!open) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(widget.isPashto ? 'لږ تر لږه ۸۰٪ نمرې واخلئ!' : 'Need 80% in previous lesson!')));
                      return;
                    }
                    Navigator.push(context, MaterialPageRoute(builder: (_) => LessonScreen(lesson: l, prefs: widget.prefs, isPashto: widget.isPashto))).then((_) => setState(() {}));
                  },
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
  const LessonScreen({super.key, required this.lesson, required this.prefs, required this.isPashto});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  final _tts = FlutterTts();
  final Map<int, int> _ans = {};

  void _submit() async {
    int ok = 0;
    for (int i = 0; i < widget.lesson.quiz.length; i++) {
      if (_ans[i] == widget.lesson.quiz[i].ans) ok++;
    }
    final pct = ((ok / widget.lesson.quiz.length) * 100).round();
    await widget.prefs.setInt('score_${widget.lesson.id}', pct);
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(pct >= 80 ? 'Passed ($pct%)' : 'Try Again ($pct%)'),
        content: Text(pct >= 80 ? 'Next lesson unlocked!' : '80% required to unlock next lesson.'),
        actions: [TextButton(onPressed: () { Navigator.pop(context); if (pct >= 80) Navigator.pop(context); }, child: const Text('OK'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.lesson;
    final saved = widget.prefs.getBool('off_${l.id}') ?? false;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isPashto ? l.tPs : l.tEn),
        actions: [
          IconButton(
            icon: Icon(saved ? Icons.offline_pin : Icons.download),
            onPressed: () async { await widget.prefs.setBool('off_${l.id}', !saved); setState(() {}); },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          ElevatedButton.icon(onPressed: () => _tts.speak(l.cEn), icon: const Icon(Icons.volume_up), label: const Text('Listen English')),
          const SizedBox(height: 8),
          Container(padding: const EdgeInsets.all(10), color: Colors.blue.shade50, child: Text(l.cEn)),
          const SizedBox(height: 10),
          Container(padding: const EdgeInsets.all(10), color: Colors.teal.shade50, child: Text(l.cPs, textDirection: TextDirection.rtl)),
          const SizedBox(height: 14),
          const Text('Vocabulary:', style: TextStyle(fontWeight: FontWeight.bold)),
          ...l.vocab.map((v) => ListTile(
            title: Text('${v['w']} - ${v['p']}'),
            subtitle: Text(v['e'] ?? ''),
            trailing: IconButton(icon: const Icon(Icons.bookmark_add), onPressed: () async {
              final list = widget.prefs.getStringList('vocab') ?? <String>[];
              list.add(jsonEncode(v));
              await widget.prefs.setStringList('vocab', list);
            }),
          )),
          const Divider(),
          Text('Homework: ${widget.isPashto ? l.hwPs : l.hwEn}', style: const TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold)),
          const Divider(),
          ...List.generate(l.quiz.length, (i) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${i + 1}. ${widget.isPashto ? l.quiz[i].qPs : l.quiz[i].qEn}', style: const TextStyle(fontWeight: FontWeight.bold)),
              ...List.generate(l.quiz[i].opts.length, (o) => RadioListTile<int>(
                title: Text(l.quiz[i].opts[o]), value: o, groupValue: _ans[i], onChanged: (v) => setState(() => _ans[i] = v!),
              )),
            ],
          )),
          ElevatedButton(onPressed: _submit, child: const Text('Submit Quiz (80% Pass)')),
        ],
      ),
    );
  }
}

class VocabTab extends StatelessWidget {
  final SharedPreferences prefs;
  final bool isPashto;
  const VocabTab({super.key, required this.prefs, required this.isPashto});

  @override
  Widget build(BuildContext context) {
    final list = (prefs.getStringList('vocab') ?? <String>[]).map((e) => jsonDecode(e)).toList();
    if (list.isEmpty) return Center(child: Text(isPashto ? 'کتابتون تش دی' : 'No saved words yet'));
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (_, i) => ListTile(title: Text('${list[i]['w']} - ${list[i]['p']}'), subtitle: Text(list[i]['e'] ?? '')),
    );
  }
}

class AiTutorTab extends StatefulWidget {
  final SharedPreferences prefs;
  final bool isPashto;
  const AiTutorTab({super.key, required this.prefs, required this.isPashto});

  @override
  State<AiTutorTab> createState() => _AiTutorTabState();
}

class _AiTutorTabState extends State<AiTutorTab> {
  final _ctrl = TextEditingController();
  final _keyCtrl = TextEditingController();
  final List<String> _chat = ['AI Tutor Ready! Write an English sentence for grammar check.'];

  Future<void> _send() async {
    final txt = _ctrl.text.trim();
    if (txt.isEmpty) return;
    _ctrl.clear();
    setState(() => _chat.add('You: $txt'));
    final key = widget.prefs.getString('api_key') ?? '';
    if (key.isEmpty) {
      setState(() => _chat.add('AI (Offline): Saved "$txt". Tap key icon above to add free Gemini API key.'));
      return;
    }
    try {
      final res = await http.post(
        Uri.parse('https://googleapis.com'),
        headers: {'Content-Type': 'application/json'},
