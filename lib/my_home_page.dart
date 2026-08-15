import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_7/answers_rects.dart';
import 'package:flutter_application_7/quiz_painter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// تأكد من استيراد حزمة الـ RSuperellipse إذا كنت تستخدمها
// import 'package:better_rounded_rect/...';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _answersController;
  late AnimationController _containerController;

  bool? isCorrect;
  List<Color> circleColors = [];
  int? selectedIndex;
  late String choosenAnswer;
  final List<String> questions = [
    ' ما هي عاصمة فرنسا؟',
    'ما هو أكبر كوكب في المجموعة الشمسية؟',
    'كم عدد اللاعبين الأساسيين لفريق كرة القدم في الملعب؟',
    'من هو الصحابي الذي لُقِّب بالفاروق؟',
    ' ما هو الحيوان الذي يُسمى بسفينة الصحراء؟',
    'ما البحر الذي يفصل بين قارة أوروبا وأفريقيا؟',
    ' في أي دولة تقع الأهرامات؟',
    'ما هي السورة التي توجد بها أطول آية في القرآن الكريم؟',
    'ما هو الحيوان الذي يمتلك ثلاثة قلوب؟',
    'ما هو الكوكب الذي يُعرف باسم الكوكب الأحمر؟',
    'كم عدد قارات العالم؟',
    'من النبي الذي ابتلعه الحوت؟',
    'ما اسم العملة الرسمية في دولة قطر؟',
    'كم عدد ألوان قوس قزح؟',
    'ما هي عاصمة اليابان؟',
    'ما هي أعلى قمة جبلية في العالم؟',
    'ما العضو المسؤول عن ضخ الدم في جسم الإنسان؟',
    'ما اسم العملية التي تقوم فيها النباتات بصنع غذائها؟',
    'ما هي أسرع وسيلة انتقال للكهرباء؟',
    'كم عدد أسنان الإنسان البالغ؟'
        'من أول من استخدم البوصلة في الملاحة؟',
    'من هو مخترع المصباح الكهربائي؟',
    'من هو أول إنسان صعد إلى الفضاء؟',
  ];

  final List<List<String>> answers = [
    ['باريس', 'لندن', 'روما', 'القاهره'],
    ['الأرض ', 'المشتري', 'زحل', 'بلوتو'],
    ['7', '9', '5', '11'],
    ['عمر بن الخطاب', 'ابوبكر الصديق', 'علي بن ابي طالب', 'بلال بن رباح'],
    ['الثعلب', 'الجمل', 'الحصان', 'الذئب'],
    ['البحر الاسوود', 'البحر الابيض المتوسط', 'البحر الاحمر', 'البحر الاسود'],
    ['مصر', 'السعوديه', 'فرنسا', 'العراق'],
    ['سورة الجن', 'سورة النساء', 'سورة آل عمران', 'سورة البقرة'],
    ['الثعلب', 'الدلفين', 'الأخطبوط', 'الحوت'],
    ['زحل', 'عطارد', 'المريخ', 'الزهرة'],
    ['4', '8', '10', '7'],
    [
      'النبي يونس عليه السلام',
      'النبي نوح عليه السلام',
      'النبي يوسف عليه السلام',
      'النبي سليمان عليه السلام',
    ],
    ['الدولار', 'الدرهم', 'الريال القطري', 'الدينار'],
    ['4', '8', '10', '7'],
    ['باريس', 'طوكيو', 'لوس انجلوس', 'لندن'],
    ['جبل تاهات', 'جبل سيكيم', 'جبل ايفرست', 'جبل دينالي'],
    ['المرئ', 'القلب', 'الرئه', 'الامعاء'],
    ['عملية التكسير', 'عملية الشهيق', 'عملية البناء الضوئي', 'عملية التكاثر'],
    ['النحاس', 'البلاستيك', 'الحديد', 'الماء'],
    ['19', '40', '32', '25'],
    ['الانجليز', 'الصينيون', 'اليابانيون', 'الهنود'],
    ['توماس إديسون', 'بيب جوارديولا', 'مجدي يعقوب', 'حسن الاسمر'],
    ['كريستيانو', 'هتلر', 'كريستوفر كولمبوس', 'يوري غاغارين'],
  ];
  final List<String> questionsImages = [
    'assets/images/france.jpg',
    'assets/images/sky.jpg',
    'assets/images/football.jpg',
    'assets/images/islamic.jpg',
    'assets/images/animals.jpg',
    'assets/images/sea.jpg',
    'assets/images/pyramids.jpg',
    'assets/images/Quran.jpg',
    'assets/images/fish.jpg',
    'assets/images/red.jpg',
    'assets/images/map.jpg',
    'assets/images/yunus.jpg',
    'assets/images/qata.jpg',
    'assets/images/colors.png',
    'assets/images/japan.jpg',
    'assets/images/everest.jpg',
    'assets/images/body.jpg',
    'assets/images/plants.jpg',
    'assets/images/elec.jpg',
    'assets/images/dentist.jpg',
    'assets/images/bosla.jpg',
    'assets/images/lamba.jpg',
    'assets/images/makok.jpg',
  ];
  List<String> correctAnswers = [
    'باريس',
    'المشتري',
    '11',
    'عمر بن الخطاب',
    'الجمل',
    'البحر الابيض المتوسط',
    'مصر',
    'سورة البقرة',
    'الأخطبوط',
    'المريخ',
    '7',
    'النبي يونس عليه السلام',
    'الريال القطري',
    '7',
    'طوكيو',
    'جبل ايفرست',
    'القلب',
    'عملية البناء الضوئي',
    'النحاس',
    '32',
    'الصينيون',
    'توماس إديسون',
    'يوري غاغارين',
  ];
  int index = 0;
  late AudioPlayer player = AudioPlayer();
  late AudioPlayer timerPlayer = AudioPlayer();
  bool isTimerSoundPlayed = false;

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
    //timerPlayer = AudioPlayer();

    player.setReleaseMode(ReleaseMode.stop);
    timerPlayer.setReleaseMode(ReleaseMode.stop);

    // تشغيل صوت البدء عند فتح الصفحة
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await player.setSource(AssetSource('sounds/fail.mp3'));
      await player.resume();
    });

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _answersController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );

    _containerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _answersController.reverse(from: 1.0);
    _containerController.reverse(from: 1.0);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _answersController.dispose();
    _containerController.dispose();
    player.dispose();
    timerPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: AnimatedBuilder(
                animation: Listenable.merge([_answersController, _controller]),
                builder: (_, _) => CustomPaint(
                  painter: QuizPainter(
                    animationValue: _controller.value,
                    answersValue: _answersController.value,
                    isCorrect: isCorrect,
                    selectedIndex: selectedIndex,
                    questionsLength: questions.length,
                    circleColors: circleColors,
                  ),
                ),
              ),
            ),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (child, animation) {
                final curved = CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                );
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 1),
                    end: Offset.zero,
                  ).animate(curved),
                  child: child,
                );
              },
              child: LayoutBuilder(
                key: ValueKey<int>(index),
                builder: (context, constraints) {
                  List<Rect> rects = answersRects(constraints);
                  final Size biggest = constraints.biggest;
                  return Stack(
                    children: [
                      PositionedTransition(
                        rect: RelativeRectTween(
                          begin: RelativeRect.fromSize(
                            Rect.fromLTWH(
                              biggest.width * 0.01,
                              biggest.height * 0.4,
                              biggest.width * 0.8,
                              biggest.height / 2,
                            ),
                            biggest / 3,
                          ),
                          end: RelativeRect.fromSize(
                            Rect.fromLTWH(
                              -130.w,
                              135.h,
                              biggest.width * 0.8,
                              biggest.height / 2,
                            ),
                            questions[index].length > 20
                                ? biggest * 0.1
                                : biggest * 0.00001,
                          ),
                        ).animate(_controller),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 310.w,
                              child: Text(
                                questions[index],
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                ),
                              ),
                            ),
                            SizedBox(height: 15.h),
                            AnimatedContainer(
                              duration: Duration(milliseconds: 500),
                              height: 175.h * _containerController.value,
                              width: 240.w * _containerController.value,
                              curve: Easing.linear,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                image: DecorationImage(
                                  image: AssetImage(questionsImages[index]),
                                  opacity: _containerController.value,
                                  filterQuality: FilterQuality.high,
                                  fit: BoxFit.fill,
                                  onError: (exception, stackTrace) {},
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // الإجابات
                      ...List.generate(rects.length, (i) {
                        return Positioned.fromRect(
                          rect: rects[i],
                          child: Center(
                            child: TextButton(
                              onPressed: () {
                                choosenAnswer = answers[index][i];
                                if (choosenAnswer == correctAnswers[index]) {
                                  setState(() {
                                    player.stop();
                                    player.play(
                                      AssetSource('sounds/corre.mp3'),
                                    );

                                    isCorrect = true;
                                    selectedIndex = i;
                                    circleColors.add(Colors.green);
                                  });
                                } else {
                                  setState(() {
                                    player.stop();
                                    player.play(
                                      AssetSource('sounds/wrong.mp3'),
                                    );
                                    isCorrect = false;
                                    selectedIndex = i;
                                    circleColors.add(Colors.red);
                                  });
                                }

                                Future.delayed(Duration(milliseconds: 400), () {
                                  setState(() {
                                    if (index < questions.length - 1) {
                                      index++;
                                      isCorrect = null;
                                    } else {
                                      index = 0;
                                      isCorrect = null;
                                    }

                                    isTimerSoundPlayed = false;
                                  });

                                  _controller.forward(from: 0.0);
                                  _answersController.stop();
                                  timerPlayer.stop();
                                  _answersController.reverse(from: 1.0);
                                  _containerController.reverse(from: 1.0);
                                });
                              },
                              child: Text(
                                answers[index][i],
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
