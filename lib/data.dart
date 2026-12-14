class Question {
  final String qEn, qPs;
  final List<String> opts;
  final int ans;
  Question(this.qEn, this.qPs, this.opts, this.ans);
}

class Lesson {
  final String id, cat, sub, tEn, tPs, cEn, cPs, hwEn, hwPs;
  final List<Map<String, String>> vocab;
  final List<Question> quiz;
  Lesson(this.id, this.cat, this.sub, this.tEn, this.tPs, this.cEn, this.cPs, this.vocab, this.hwEn, this.hwPs, this.quiz);
}

final List<Lesson> academyLessons = [
  Lesson(
    'eng_1', 'A1-B2', 'A1 - Grammar & Conversation',
    'Lesson 1: Present Simple & Daily Routines',
    'لومړی درس: ساده حال زمانه او ورځني کارونه',
    'Present Simple describes habits and routines. Example: "I study clinical psychology at 7 PM." Add -s/-es for he, she, it.',
    'ساده حال زمانه د عادتونو او ورځنیو کارونو لپاره کارول کېږي. بېلګه: "زه هر ماښام په ۷ بجو کلینیکي ارواپوهنه لولم."',
    [
      {'w': 'Routine', 'p': 'ورځنی عادت', 'e': 'My routine starts at 6 AM.'},
      {'w': 'Fluent', 'p': 'روان (په ژبه کې)', 'e': 'She speaks fluent English.'},
    ],
    'Write 5 sentences about your daily routine.',
    'د خپل ورځني مهالوېش په اړه ۵ جملې ولیکئ.',
    [
      Question('Correct sentence?', 'سمه جمله کومه ده؟', ['He study daily.', 'He studies daily.'], 1),
      Question('Present Simple is for:', 'ساده حال زمانه د څه لپاره ده؟', ['Habits & routines', 'Past only'], 0),
      Question('Fluent means:', 'د Fluent معنا:', ['Slow', 'Smooth & accurate'], 1),
    ],
  ),
  Lesson(
    'ielts_1', 'IELTS', 'Writing Task 2 & Speaking Part 3',
    'IELTS 1: Opinion Essays & PEEL Method',
    'آیلټس ۱: د نظر مقالې او تحلیلي خبرې',
    'Write at least 250 words in 40 mins for Task 2. Paraphrase the prompt. Use PEEL (Point, Explain, Example, Link) in Speaking.',
    'په دویمه مقاله کې باید په ۴۰ دقیقو کې ۲۵۰ کلمې ولیکئ. پوښتنه په خپلو الفاظو ولیکئ او په خبرو کې PEEL وکاروئ.',
    [
      {'w': 'Paraphrase', 'p': 'په خپلو الفاظو بیانول', 'e': 'Always paraphrase the prompt.'},
      {'w': 'Mitigate', 'p': 'کمول / راټیټول', 'e': 'Therapy can mitigate anxiety.'},
    ],
    'Paraphrase: Mental health education should be mandatory.',
    'په خپلو الفاظو ولیکئ: د رواني روغتیا زده‌کړه باید جبري وي.',
    [
      Question('Minimum words for Task 2?', 'د دویمې مقالې کلمې:', ['150 words', '250 words'], 1),
      Question('Mitigate means:', 'د Mitigate معنا:', ['Reduce', 'Increase'], 0),
      Question('Copy prompt word-for-word?', 'پوښتنه کټ مټ کاپي کړو؟', ['Yes', 'No, paraphrase it'], 1),
    ],
  ),
  Lesson(
    'clin_1', 'Clinical', 'CBT & DSM-5 Terminology',
    'Clinical English 1: CBT & Assessment',
    'کلینیکي انګلیسي ۱: ادراکي-رفتاري درملنه',
    'CBT restructures cognitive distortions. Case Note: "Client presented with persistent anhedonia and somatic anxiety symptoms."',
    'ادراکي-رفتاري درملنه (CBT) ناسم فکري تحریفونه سموي. کلینیکي یادښت: "مراجع د دوامداره بې‌خوندۍ او بدني اضطراب نښې درلودې."',
    [
      {'w': 'Anhedonia', 'p': 'د خوښۍ احساس له لاسه ورکول', 'e': 'Anhedonia is a core symptom of depression.'},
      {'w': 'Comorbidity', 'p': 'هم‌مهاله ناروغۍ', 'e': 'Depression shows high comorbidity with anxiety.'},
    ],
    'Explain Comorbidity with a clinical example.',
    'د Comorbidity اصطلاح په یوه کلینیکي بېلګه کې تشریح کړئ.',
    [
      Question('Anhedonia means:', 'Anhedonia څه ته وایي؟', ['Inability to feel pleasure', 'Memory loss'], 0),
      Question('Comorbidity means:', 'د Comorbidity معنا:', ['Two or more disorders', 'Complete recovery'], 0),
      Question('Physical stress symptoms:', 'بدني رواني نښې:', ['Somatic symptoms', 'Placebo'], 0),
    ],
  ),
];
