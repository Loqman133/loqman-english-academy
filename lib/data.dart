class VocabularyWord {
  final String word;
  final String pashto;
  final String example;

  const VocabularyWord(this.word, this.pashto, this.example);
}

class QuizQuestion {
  final String english;
  final String pashto;
  final List<String> options;
  final int answer;

  const QuizQuestion(
    this.english,
    this.pashto,
    this.options,
    this.answer,
  );
}

class Lesson {
  final String id;
  final String category;
  final String subtitle;
  final String titleEnglish;
  final String titlePashto;
  final String contentEnglish;
  final String contentPashto;
  final List<VocabularyWord> vocabulary;
  final String homeworkEnglish;
  final String homeworkPashto;
  final List<QuizQuestion> quiz;

  const Lesson({
    required this.id,
    required this.category,
    required this.subtitle,
    required this.titleEnglish,
    required this.titlePashto,
    required this.contentEnglish,
    required this.contentPashto,
    required this.vocabulary,
    required this.homeworkEnglish,
    required this.homeworkPashto,
    required this.quiz,
  });
}

const academyLessons = <Lesson>[
  Lesson(
    id: 'a1_1',
    category: 'A1-B2',
    subtitle: 'A1 Grammar & Conversation',
    titleEnglish: 'Lesson 1: Present Simple',
    titlePashto: 'لومړی درس: ساده حال زمانه',
    contentEnglish:
        'We use the Present Simple for habits, routines, and facts. Use I/you/we/they + base verb. Use he/she/it + verb with -s or -es. Example: I study every evening. She studies at 7 PM.',
    contentPashto:
        'ساده حال زمانه د عادتونو، ورځنیو کارونو او ثابت حقایقو لپاره کارېږي. له I، you، we او they سره ساده فعل راځي؛ له he، she او it سره فعل ته معمولا -s یا -es ورګډېږي.',
    vocabulary: [
      VocabularyWord('routine', 'ورځنی کار', 'My routine starts at 6 AM'),
      VocabularyWord('habit', 'عادت', 'Reading is a healthy habit'),
    ],
    homeworkEnglish: 'Write five sentences about your daily routine.',
    homeworkPashto: 'د خپل ورځني مهالوېش په اړه پنځه جملې ولیکئ.',
    quiz: [
      QuizQuestion(
        'Which sentence is correct?',
        'کومه جمله سمە ده؟',
        ['He study daily', 'He studies daily'],
        1,
      ),
      QuizQuestion(
        'Present Simple is used for:',
        'ساده حال زمانه د څه لپاره ده؟',
        ['Past events', 'Habits and routines'],
        1,
      ),
    ],
  ),
  Lesson(
    id: 'a1_2',
    category: 'A1-B2',
    subtitle: 'A1 Vocabulary',
    titleEnglish: 'Lesson 2: Family and Home',
    titlePashto: 'دوهم درس: کورنۍ او کور',
    contentEnglish:
        'Learn words for family relationships and rooms. Example: mother, father, sister, brother, kitchen, living room, bedroom.',
    contentPashto:
        'د کورنۍ اړیکو او کور د برخو لپاره انگلیسي لغات زده کړئ؛ مثل mother، father، sister، brother او bedroom.',
    vocabulary: [
      VocabularyWord('sister', 'خور', 'My sister is a student'),
      VocabularyWord('kitchen', 'پخلنځی', 'We cook in the kitchen'),
    ],
    homeworkEnglish: 'Describe your family in five sentences.',
    homeworkPashto: 'د خپلې کورنۍ په اړه پنځه جملې ولیکئ.',
    quiz: [
      QuizQuestion('Your mother’s daughter is your:', 'د خپلې مور خور/لور داچه ده؟',
          ['Sister', 'Brother'], 0),
      QuizQuestion('Where do we cook?', 'پخه چېرته کوو؟',
          ['Kitchen', 'Bedroom'], 0),
    ],
  ),
  Lesson(
    id: 'a2_1',
    category: 'A1-B2',
    subtitle: 'A2 Grammar',
    titleEnglish: 'Lesson 3: Past Simple',
    titlePashto: 'دریم درس: تېر زمانه',
    contentEnglish:
        'Use the Past Simple for completed actions in the past. Regular verbs add -ed. Irregular verbs have a special form. Example: I watched a video. I went home.',
    contentPashto:
        'تېره ساده زمانه د تیرو بشپړو شوو کړنو لپاره ده. اکثر منظم فعلونه -ed اخلي، خو بی‌منظم فعلونه ځانګړې بڼه لري.',
    vocabulary: [
      VocabularyWord('completed', 'بشپړ شوی', 'The task was completed'),
      VocabularyWord('visited', 'لیدنه وکړه', 'I visited my uncle'),
    ],
    homeworkEnglish: 'Write about what you did yesterday.',
    homeworkPashto: 'د پرونۍ په اړه ولیکئ چې څه وکړل.',
    quiz: [
      QuizQuestion('Past form of go:', 'د go تېر بڼه:',
          ['goed', 'went'], 1),
      QuizQuestion('Yesterday is a past-time word:', 'Yesterday د تیري وخت نښه ده:',
          ['Yes', 'No'], 0),
    ],
  ),
  Lesson(
    id: 'b1_1',
    category: 'A1-B2',
    subtitle: 'B1 Reading & Writing',
    titleEnglish: 'Lesson 4: Comparisons',
    titlePashto: 'څلورم درس: پرتله',
    contentEnglish:
        'Use comparatives for two things and superlatives for three or more. Example: this book is better, this book is the best.',
    contentPashto:
        'د دوه شیانو د پرتلې لپاره comparative او د درې یا ډیر شیانو لپاره superlative کاروئ.',
    vocabulary: [
      VocabularyWord('better', 'غوره', 'This method is better'),
      VocabularyWord('best', 'تر ټولو غوره', 'Practice is the best preparation'),
    ],
    homeworkEnglish: 'Compare two ways of learning English.',
    homeworkPashto: 'د انګلیسي زده‌کړې دوه لارې پرتله کړئ.',
    quiz: [
      QuizQuestion('Comparative of good:', 'د good پرتلو بڼه:',
          ['gooder', 'better'], 1),
      QuizQuestion('Superlative of good:', 'د good برترین بڼه:',
          ['best', 'goodest'], 0),
    ],
  ),
  Lesson(
    id: 'b1_2',
    category: 'A1-B2',
    subtitle: 'B1 Speaking',
    titleEnglish: 'Lesson 5: Opinions',
    titlePashto: 'پنځم درس: نظر بیانول',
    contentEnglish:
        'Express opinions clearly: I think, In my opinion, From my perspective. Give a reason and an example.',
    contentPashto:
        'خپل نظر واضح بیان کړئ: I think، In my opinion، From my perspective؛ بیا دلیل او بېلګه ورکړئ.',
    vocabulary: [
      VocabularyWord('perspective', 'لید', 'From my perspective, practice matters'),
      VocabularyWord('argument', 'دلیل', 'That is a strong argument'),
    ],
    homeworkEnglish: 'Give your opinion about online learning.',
    homeworkPashto: 'د آنلاین زده‌کړې په اړه خپل نظر ورکړئ.',
    quiz: [
      QuizQuestion('Which phrase gives an opinion?', 'کوم عبارت نظر بیانوي؟',
          ['In my opinion', 'According to the timetable'], 0),
      QuizQuestion('A strong opinion should include:', 'قوي نظر کې باید څه وي؟',
          ['Reason and example', 'Only one word'], 0),
    ],
  ),
  Lesson(
    id: 'b2_1',
    category: 'A1-B2',
    subtitle: 'B2 Listening & Writing',
    titleEnglish: 'Lesson 6: Academic Paragraphs',
    titlePashto: 'شپږم درس: علمي پراګراف',
    contentEnglish:
        'A strong paragraph contains a topic sentence, supporting evidence, analysis, and a concluding sentence.',
    contentPashto:
        'يو قوي پراګراف کې موضوعي جمله، دليل، تحلیل او پای جمله شاملې وي.',
    vocabulary: [
      VocabularyWord('evidence', 'دليل', 'Use evidence to support the claim'),
      VocabularyWord('analysis', 'تحلیل', 'The analysis explains the result'),
    ],
    homeworkEnglish: 'Write a 120-word paragraph with evidence.',
    homeworkPashto: 'د دليل په کارولو سره ۱۲۰ کلمي پراګراف ولیکئ.',
    quiz: [
      QuizQuestion('A paragraph should begin with:', 'پراګراف باید له څه پیل شي؟',
          ['Topic sentence', 'References'], 0),
      QuizQuestion('Evidence means:', 'Evidence څه ته وايي؟',
          ['Support for a claim', 'A list of jokes'], 0),
    ],
  ),
  Lesson(
    id: 'ielts_1',
    category: 'IELTS',
    subtitle: 'Writing Task 2',
    titleEnglish: 'IELTS 1: Opinion Essays',
    titlePashto: 'آیلټس ۱: د نظر مقالي',
    contentEnglish:
        'For Task 2, spend 40 minutes and write at least 250 words. Paraphrase the question, state your position, explain reasons, and use a clear conclusion.',
    contentPashto:
        'د Task 2 لپاره ۴۰ دقیقې وکاروئ او لږترلږه ۲۵۰ کلمې ولیکئ. پوښتنه په خپلو الفاظو بیان کړئ او واضح پایله ولیکئ.',
    vocabulary: [
      VocabularyWord('paraphrase', 'په نورو الفاظو بیانول',
          'Paraphrase the question'),
      VocabularyWord('mitigate', 'کمول', 'A policy may mitigate anxiety'),
    ],
    homeworkEnglish: 'Plan a 250-word opinion essay for the first 10 minutes.',
    homeworkPashto: 'د لومړیو ۱۰ دقیقو کې د ۲۵۰ کلمې مقالې پلان جوړ کړئ.',
    quiz: [
      QuizQuestion('Minimum Task 2 word count:',
          'د Task 2 لږترلږه کلمې',
          ['150 words', '250 words'], 1),
      QuizQuestion('A question should be:', 'پوښتنه باید په څه ډول بیان شي؟',
          ['Copied exactly', 'Paraphrased'], 1),
    ],
  ),
  Lesson(
    id: 'ielts_2',
    category: 'IELTS',
    subtitle: 'Speaking',
    titleEnglish: 'IELTS 2: Speaking Part 2',
    titlePashto: 'آیلټس ۲: د خبرو دوهمه برخه',
    contentEnglish:
        'Use the Part 2 one-minute preparation to plan: who, what, when, where, why, and the result. Speak continuously and add specific details.',
    contentPashto:
        'د دويمې برخې لپاره د يوه دقیقې مهالوېش وکاروئ: څوک، څه، کله، چیرته، ولې او پایله.',
    vocabulary: [
      VocabularyWord('coherent', 'منظم', 'Give a coherent answer'),
      VocabularyWord('elaborate', 'تفصيل ورکول', 'Elaborate with an example'),
    ],
    homeworkEnglish: 'Describe a person who influenced your education.',
    homeworkPashto: 'هغه کس تشریح کړئ چې په ستاسې په زده‌کړه اغېز کړی وي.',
    quiz: [
      QuizQuestion('Part 2 preparation time:',
          'د دويمې برخې د چمتووالي وخت:',
          ['1 minute', '10 minutes'], 0),
      QuizQuestion('A good answer should:', 'ښه ځواب باید:',
          ['Be specific', 'Use only one word'], 0),
    ],
  ),
  Lesson(
    id: 'ielts_3',
    category: 'IELTS',
    subtitle: 'Listening & Reading',
    titleEnglish: 'IELTS 3: Identifying Information',
    titlePashto: 'آیلټس ۳: د معلوماتو پېژندنه',
    contentEnglish:
        'Before listening or reading, underline key words and predict possible synonyms. Do not add information that is not stated in the text.',
    contentPashto:
        'د اوریدلو یا لوستلو څخه مخکې کلیدي ټکي وټاکئ او احتمالي مترادفونه وړاندوینه کړئ.',
    vocabulary: [
      VocabularyWord('synonym', 'مترادف', 'Find a synonym for the keyword'),
      VocabularyWord('predict', 'وړاندې وښودل', 'Predict the answer type'),
    ],
    homeworkEnglish: 'Complete a practice passage and review every error.',
    homeworkPashto: 'یو تمرینی متن بشپړ کړئ او هر تېروتنه بیا وګورئ.',
    quiz: [
      QuizQuestion('Before reading, you should:',
          'د لوستلو مخکې باید:',
          ['Underline key words', 'Guess the first answer'], 0),
      QuizQuestion('Do not:', 'مه کوئ:',
          ['Add unstated information', 'Check spelling'], 0),
    ],
  ),
  Lesson(
    id: 'clin_1',
    category: 'Clinical',
    subtitle: 'Clinical Psychology',
    titleEnglish: 'Clinical 1: Assessment',
    titlePashto: 'کلینیکي ۱: ارزيابي',
    contentEnglish:
        'A clinical assessment collects history, presenting problems, risk factors, protective factors, and current functioning. Use objective, professional language.',
    contentPashto:
        'کلینیکي ارزيابي تاریخچه، اصلی ستونزه، خطر عوامل، محافظتي عوامل او اوسني فعالت راټولوي.',
    vocabulary: [
      VocabularyWord('anhedonia', 'د خوښۍ له لاسه ورکول',
          'Anhedonia is a symptom of depression'),
      VocabularyWord('comorbidity', 'هم‌مهاله ناروغي',
          'Depression has high comorbidity with anxiety'),
    ],
    homeworkEnglish: 'Write a short case formulation with four sections.',
    homeworkPashto: 'د څلور برخو کیسه جوړول ولیکئ.',
    quiz: [
      QuizQuestion('Anhedonia means:', 'Anhedonia څه ته وايي؟',
          ['Inability to feel pleasure', 'Loss of vision'], 0),
      QuizQuestion('Comorbidity means:', 'Comorbidity څه ته وايي؟',
          ['Two or more disorders', 'Complete recovery'], 0),
    ],
  ),
  Lesson(
    id: 'clin_2',
    category: 'Clinical',
    subtitle: 'CBT',
    titleEnglish: 'Clinical 2: Cognitive Behavioural Therapy',
    titlePashto: 'کلینیکي ۲: ادراکي-رفتاري درملنه',
    contentEnglish:
        'CBT explores how thoughts, emotions, and behaviours interact. A thought record identifies the situation, automatic thought, emotion, evidence, and a balanced alternative.',
    contentPashto:
        'CBT بررسی کوي چې افکار، احساسات او رفتار څنګه یو بل سره اړیکه لري. د فکرونو یادښت وضعیت، اتومات فکر، احساس او متوازن بدیل راڅرګندوي.',
    vocabulary: [
      VocabularyWord('cognitive distortion', 'ناسم ادراکي تحریف',
          'Catastrophizing is a cognitive distortion'),
      VocabularyWord('automatic thought', 'اتومات فکر',
          'The first automatic thought may be biased'),
    ],
    homeworkEnglish: 'Complete a five-column thought record.',
    homeworkPashto: 'د پنځه ستونونو فکرونو یادښت بشپړ کړئ.',
    quiz: [
      QuizQuestion('CBT examines the relationship between:',
          'CBT کوم اړیکه برسي؟',
          ['Thoughts, emotions and behaviour', 'Medication and diet only'], 0),
      QuizQuestion('A balanced alternative thought should be:',
          'متوازن بدیل فکر باید:',
          ['Evidence-based', 'Always positive'], 0),
    ],
  ),
  Lesson(
    id: 'clin_3',
    category: 'Clinical',
    subtitle: 'Research Methods',
    titleEnglish: 'Clinical 3: Academic Case Reports',
    titlePashto: 'کلینیکي ۳: علمي کیسې لیکنه',
    contentEnglish:
        'Academic case reports describe context, assessment, intervention, outcomes, ethics, and limitations. Protect client confidentiality and use informed consent.',
    contentPashto:
        'علمي کیسې د وضعیت، ارزيابي، مداوا، پایلو، اخلاقيات او محدودیتونو توضیح کوي. د مراجع محرميت او رضایت محافظت کړئ.',
    vocabulary: [
      VocabularyWord('confidentiality', 'محرميت',
          'Confidentiality protects private information'),
      VocabularyWord('informed consent', 'مطلع رضایت',
          'Informed consent requires clear explanation'),
    ],
    homeworkEnglish: 'Outline an ethical clinical case report.',
    homeworkPashto: 'د اخلاقي کلینیکي کیس راپور خاکه جوړ کړئ.',
    quiz: [
      QuizQuestion('Client information must be:',
          'د مراجع معلومات باید:',
          ['Confidential', 'Posted publicly'], 0),
      QuizQuestion('Informed consent means:',
          'مطلع رضایت څه ته وايي؟',
          ['Permission after clear information', 'A guarantee of cure'], 0),
    ],
  ),
];
