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
  final String category;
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

final List<Lesson> academyLessons = [
  Lesson(
    id: 'eng_1',
    category: 'A1-B2',
    subCategory: 'A1 - Grammar & Daily Conversation',
    titleEn: 'Lesson 1: Present Simple & Daily Introductions',
    titlePs: 'لومړی درس: ساده حال زمانه او ورځنۍ پېژندګلوي',
    contentEn: 'The Present Simple tense describes habits and daily routines. Example: "I study clinical psychology every evening at 7 PM." Add -s or -es for he, she, it.',
    contentPs: 'ساده حال زمانه د عادتونو او ورځنیو کارونو لپاره کارول کېږي. بېلګه: "زه هر ماښام په ۷ بجو کلینیکي ارواپوهنه لولم."',
    vocabulary: [
      {'word': 'Routine', 'ps': 'ورځنی عادت', 'ex': 'My morning routine starts at 6 AM.'},
      {'word': 'Fluent', 'ps': 'روان (په ژبه کې)', 'ex': 'She speaks fluent English and Pashto.'},
      {'word': 'Determine', 'ps': 'پرېکړه کول', 'ex': 'Hard work determines your success.'},
    ],
    homeworkEn: 'Write 5 sentences about your daily study routine.',
    homeworkPs: 'د خپل ورځني مطالعې مهالوېش په اړه ۵ جملې ولیکئ.',
    quiz: [
      Question(questionEn: 'Which sentence is correct?', questionPs: 'کومه جمله سمه ده؟', options: ['He study daily.', 'He studies daily.', 'He studying daily.'], correctIndex: 1),
      Question(questionEn: 'Present Simple is used for:', questionPs: 'ساده حال زمانه د څه لپاره ده؟', options: ['Habits and routines', 'Past events', 'Future only'], correctIndex: 0),
      Question(questionEn: 'What does "Fluent" mean?', questionPs: 'د "Fluent" معنا څه ده؟', options: ['Slow', 'Smooth and accurate', 'Difficult'], correctIndex: 1),
      Question(questionEn: 'She ___ English every day.', questionPs: 'سمه بڼه انتخاب کړئ:', options: ['learn', 'learns', 'learning'], correctIndex: 1),
      Question(questionEn: 'Negative of "They work":', questionPs: 'د "They work" منفي بڼه:', options: ['They does not work', 'They do not work', 'They not work'], correctIndex: 1),
    ],
  ),
  Lesson(
    id: 'eng_2',
    category: 'A1-B2',
    subCategory: 'B1/B2 - Academic Writing',
    titleEn: 'Lesson 2: Academic Paragraphs & Cohesive Devices',
    titlePs: 'دویم درس: د علمي پراګرافونو جوړښت',
    contentEn: 'An academic paragraph needs a Topic Sentence, Supporting Evidence, and a Conclusion. Use linking words like Furthermore and Nevertheless.',
    contentPs: 'علمي پراګراف درې برخې لري: موضوعي جمله، شواهد او پایله. د جملو تړلو لپاره له Furthermore او Nevertheless کار واخلئ.',
    vocabulary: [
      {'word': 'Cohesive', 'ps': 'تړلی / منسجم', 'ex': 'A cohesive essay is easy to follow.'},
      {'word': 'Nevertheless', 'ps': 'سره له دې هم', 'ex': 'The exam was hard; nevertheless, he passed.'},
      {'word': 'Hypothesis', 'ps': 'فرضیه', 'ex': 'Researchers tested their hypothesis.'},
    ],
    homeworkEn: 'Write a 100-word paragraph on academic research.',
    homeworkPs: 'د علمي څېړنو پر اهمیت ۱۰۰ کلمې ولیکئ.',
    quiz: [
      Question(questionEn: 'First sentence of a paragraph:', questionPs: 'د پراګراف لومړۍ جمله:', options: ['Conclusion', 'Topic sentence', 'Footnote'], correctIndex: 1),
      Question(questionEn: 'Which word shows contrast?', questionPs: 'کومه کلمه تضاد ښيي؟', options: ['Furthermore', 'Nevertheless', 'Similarly'], correctIndex: 1),
      Question(questionEn: 'What is a Hypothesis?', questionPs: 'فرضیه څه ده؟', options: ['Proven law', 'Testable assumption', 'Book title'], correctIndex: 1),
      Question(questionEn: 'Cohesive devices:', questionPs: 'تړونکې کلمې:', options: ['Connect ideas', 'End the book', 'Delete text'], correctIndex: 0),
      Question(questionEn: 'B2 writers avoid:', questionPs: 'د B2 لیکوال باید ډډه وکړي له:', options: ['Clear structure', 'Slang in essays', 'Linking words'], correctIndex: 1),
    ],
  ),
  Lesson(
    id: 'ielts_1',
    category: 'IELTS',
    subCategory: 'Writing Task 2 & Speaking Part 3',
    titleEn: 'IELTS Lesson 1: Opinion Essays & PEEL Method',
    titlePs: 'د آیلټس لومړی درس: مقالې او تحلیلي خبرې',
    contentEn: 'IELTS Writing Task 2 requires at least 250 words in 40 minutes. Paraphrase the prompt in your introduction. Use PEEL in Speaking Part 3.',
    contentPs: 'په آیلټس دویمه مقاله کې باید په ۴۰ دقیقو کې ۲۵۰ کلمې ولیکئ. پوښتنه په خپلو الفاظو ولیکئ او په خبرو کې PEEL میتود وکاروئ.',
    vocabulary: [
      {'word': 'Paraphrase', 'ps': 'په خپلو الفاظو بیانول', 'ex': 'Always paraphrase the prompt.'},
      {'word': 'Mitigate', 'ps': 'کمول / راټیټول', 'ex': 'Therapy can mitigate anxiety.'},
      {'word': 'Ubiquitous', 'ps': 'هر ځای موجود', 'ex': 'Smartphones are ubiquitous.'},
    ],
    homeworkEn: 'Paraphrase: Mental health education should be mandatory.',
    homeworkPs: 'په خپلو الفاظو ولیکئ: د رواني روغتیا زده‌کړه باید جبري وي.',
    quiz: [
      Question(questionEn: 'Minimum words for Task 2:', questionPs: 'د دویمې مقالې لږ تر لږه کلمې:', options: ['150', '250', '500'], correctIndex: 1),
      Question(questionEn: 'Mitigate means:', questionPs: 'د Mitigate معنا:', options: ['Increase', 'Reduce', 'Ignore'], correctIndex: 1),
      Question(questionEn: 'PEEL stands for:', questionPs: 'PEEL د څه مخفف دی؟', options: ['Point, Explain, Example, Link', 'Read, Edit, End, Learn', 'Pause, Speak'], correctIndex: 0),
      Question(questionEn: 'Copy prompt word-for-word?', questionPs: 'آیا پوښتنه کټ مټ کاپي کړو؟', options: ['Yes', 'No, paraphrase it', 'Always'], correctIndex: 1),
      Question(questionEn: 'Time for Task 2:', questionPs: 'د دویمې مقالې وخت:', options: ['20 mins', '40 mins', '60 mins'], correctIndex: 1),
    ],
  ),
  Lesson(
    id: 'clin_1',
    category: 'Clinical',
    subCategory: 'CBT & DSM-5 Terminology',
    titleEn: 'Clinical English 1: CBT & Psychological Assessment',
    titlePs: 'کلینیکي انګلیسي ۱: ادراکي-رفتاري درملنه',
    contentEn: 'Cognitive Behavioural Therapy (CBT) restructures cognitive distortions. Case Note: "Client presented with persistent anhedonia and somatic anxiety symptoms."',
    contentPs: 'ادراکي-رفتاري درملنه (CBT) ناسم فکري تحریفونه سموي. کلینیکي یادښت: "مراجع د دوامداره بې‌خوندۍ او بدني اضطراب نښې درلودې."',
    vocabulary: [
      {'word': 'Anhedonia', 'ps': 'د خوښۍ احساس له لاسه ورکول', 'ex': 'Anhedonia is a symptom of depression.'},
      {'word': 'Cognitive Distortion', 'ps': 'ادراکي تحریف', 'ex': 'Catastrophizing is a distortion.'},
      {'word': 'Comorbidity', 'ps': 'هم‌مهاله ناروغۍ', 'ex': 'Depression shows comorbidity with anxiety.'},
      {'word': 'Prognosis', 'ps': 'د ناروغۍ راتلونکی اټکل', 'ex': 'Early therapy improves prognosis.'},
    ],
    homeworkEn: 'Explain Comorbidity with a DSM-5 example.',
    homeworkPs: 'د Comorbidity اصطلاح په یوه کلینیکي بېلګه کې تشریح کړئ.',
    quiz: [
      Question(questionEn: 'Anhedonia means:', questionPs: 'Anhedonia څه ته وایي؟', options: ['Excessive sleep', 'Inability to feel pleasure', 'Memory loss'], correctIndex: 1),
      Question(questionEn: 'CBT focuses on:', questionPs: 'د CBT تمرکز پر څه دی؟', options: ['Dreams only', 'Cognitive distortions & behaviour', 'Surgery'], correctIndex: 1),
      Question(questionEn: 'Comorbidity means:', questionPs: 'د Comorbidity معنا:', options: ['No symptoms', 'Two or more disorders together', 'Recovery'], correctIndex: 1),
      Question(questionEn: 'Prognosis is:', questionPs: 'Prognosis څه شی دی؟', options: ['Likely course/outcome', 'Brain scan', 'Form'], correctIndex: 0),
      Question(questionEn: 'Physical symptoms from stress:', questionPs: 'له رواني فشار څخه بدني نښې:', options: ['Somatic symptoms', 'Placebo', 'Bias'], correctIndex: 0),
    ],
  ),
];
