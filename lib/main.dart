import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const StudentDashboardApp());
}

// =====================================================
// 1. COLOR PALETTE
// =====================================================

class AppColors {
  static const background = Color(0xFFFAFAFE);
  static const card = Color(0xFFFFFFFF);
  static const primary = Color(0xFF6C4EC1);
  static const lavender = Color(0xFFEFECFD);
  static const darkPurple = Color(0xFF463E70);
  static const mutedPurple = Color(0xFF887FA6);
  static const border = Color(0xFFCDCDCD);
  static const success = Color(0xFF4A9B78);
  static const orange = Color(0xFFE9A34B);
}

// =====================================================
// 2. APPLICATION
// =====================================================

class StudentDashboardApp extends StatelessWidget {
  const StudentDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          surface: AppColors.card,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.darkPurple,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: AppColors.card,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

// =====================================================
// 3. DATA MODEL
// =====================================================

class Course {
  final String name;
  final String code;
  final String lecturer;
  final int credits;
  final double progress;
  final IconData icon;

  const Course({
    required this.name,
    required this.code,
    required this.lecturer,
    required this.credits,
    required this.progress,
    required this.icon,
  });
}

const List<Course> courses = [
  Course(
    name: 'Pemrograman Perangkat Bergerak',
    code: 'PPB',
    lecturer: 'Mobile Development Lecturer',
    credits: 3,
    progress: 0.75,
    icon: Icons.phone_android,
  ),
  Course(
    name: 'Kecerdasan Buatan',
    code: 'AI',
    lecturer: 'Artificial Intelligence Lecturer',
    credits: 3,
    progress: 0.60,
    icon: Icons.smart_toy_outlined,
  ),
  Course(
    name: 'Rekayasa Perangkat Lunak',
    code: 'RPL',
    lecturer: 'Software Engineering Lecturer',
    credits: 3,
    progress: 0.85,
    icon: Icons.code,
  ),
  Course(
    name: 'Basis Data',
    code: 'BD',
    lecturer: 'Database Lecturer',
    credits: 3,
    progress: 0.45,
    icon: Icons.storage,
  ),
];

// =====================================================
// 4. MAIN SCREEN & GLOBAL STATE
// =====================================================

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  int counter = 0;
  bool isFavorite = false;

  String studentName = 'Student Name';
  String studentNim = '1234567890';
  String studentMajor = 'Teknik Informatika';
  String studentClass = 'Class A';

  void incrementCounter() {
    setState(() {
      counter++;
    });
  }

  void decrementCounter() {
    setState(() {
      if (counter > 0) counter--;
    });
  }

  void resetCounter() {
    setState(() {
      counter = 0;
    });
  }

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  void updateProfile(
    String name,
    String nim,
    String major,
    String studentClassValue,
  ) {
    setState(() {
      studentName = name;
      studentNim = nim;
      studentMajor = major;
      studentClass = studentClassValue;
    });
  }

  void openLearningPage(String page) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) {
          switch (page) {
            case 'Materials':
              return const MaterialsScreen();
            case 'Assignments':
              return const AssignmentsScreen();
            case 'Grades':
              return const GradesScreen();
            default:
              return const MaterialsScreen();
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        studentName: studentName,
        studentNim: studentNim,
        studentMajor: studentMajor,
        studentClass: studentClass,
        counter: counter,
        isFavorite: isFavorite,
        onIncrement: incrementCounter,
        onDecrement: decrementCounter,
        onReset: resetCounter,
        onFavorite: toggleFavorite,
        onOpenLearning: openLearningPage,
        onOpenCourses: () {
          setState(() => selectedIndex = 1);
        },
      ),
      const CoursesScreen(),
      ProfileScreen(
        studentName: studentName,
        studentNim: studentNim,
        studentMajor: studentMajor,
        studentClass: studentClass,
        onSave: updateProfile,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: selectedIndex, children: pages),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        backgroundColor: AppColors.card,
        indicatorColor: AppColors.lavender,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 5. HOME SCREEN
// =====================================================

class HomeScreen extends StatelessWidget {
  final String studentName;
  final String studentNim;
  final String studentMajor;
  final String studentClass;
  final int counter;
  final bool isFavorite;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onReset;
  final VoidCallback onFavorite;
  final Function(String) onOpenLearning;
  final VoidCallback onOpenCourses;

  const HomeScreen({
    super.key,
    required this.studentName,
    required this.studentNim,
    required this.studentMajor,
    required this.studentClass,
    required this.counter,
    required this.isFavorite,
    required this.onIncrement,
    required this.onDecrement,
    required this.onReset,
    required this.onFavorite,
    required this.onOpenLearning,
    required this.onOpenCourses,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Student Dashboard',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkPurple,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => const NotificationDialog(),
                  );
                },
                icon: const Icon(
                  Icons.notifications_none_rounded,
                  color: AppColors.darkPurple,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            'Hello, ${studentName.split(' ').first}! 👋',
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: AppColors.darkPurple,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Welcome back! Ready to learn today?',
            style: TextStyle(color: AppColors.mutedPurple),
          ),

          const SizedBox(height: 25),

          const SectionHeader(title: 'Student Profile'),

          const SizedBox(height: 12),

          StudentCard(
            name: studentName,
            nim: studentNim,
            major: studentMajor,
            studentClass: studentClass,
            isFavorite: isFavorite,
            onFavorite: onFavorite,
          ),

          const SizedBox(height: 25),

          const SectionHeader(title: 'Interactive Counter'),

          const SizedBox(height: 12),

          CounterCard(
            counter: counter,
            onIncrement: onIncrement,
            onDecrement: onDecrement,
            onReset: onReset,
          ),

          const SizedBox(height: 25),

          SectionHeader(
            title: 'Learning Menu',
            action: 'See Courses',
            onAction: onOpenCourses,
          ),

          const SizedBox(height: 12),

          LearningMenu(onTap: onOpenLearning),

          const SizedBox(height: 24),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.lavender,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.auto_awesome, color: AppColors.primary, size: 30),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Keep Learning, Keep Growing! 💜',
                    style: TextStyle(
                      color: AppColors.darkPurple,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 6. SECTION HEADER
// =====================================================

class SectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.darkPurple,
          ),
        ),
        if (action != null)
          TextButton(
            onPressed: onAction,
            child: Text(
              action!,
              style: const TextStyle(color: AppColors.primary),
            ),
          ),
      ],
    );
  }
}

// =====================================================
// 7. STUDENT PROFILE CARD
// =====================================================

class StudentCard extends StatelessWidget {
  final String name;
  final String nim;
  final String major;
  final String studentClass;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const StudentCard({
    super.key,
    required this.name,
    required this.nim,
    required this.major,
    required this.studentClass,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 32,
              backgroundColor: AppColors.lavender,
              child: Icon(Icons.person, size: 38, color: AppColors.primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.darkPurple,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    nim,
                    style: const TextStyle(
                      color: AppColors.mutedPurple,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    major,
                    style: const TextStyle(
                      color: AppColors.mutedPurple,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    studentClass,
                    style: const TextStyle(
                      color: AppColors.mutedPurple,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onFavorite,
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.redAccent : AppColors.mutedPurple,
                size: 27,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// 8. INTERACTIVE COUNTER
// =====================================================

class CounterCard extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onReset;

  const CounterCard({
    super.key,
    required this.counter,
    required this.onIncrement,
    required this.onDecrement,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Your Study Counter',
              style: TextStyle(color: AppColors.mutedPurple),
            ),
            const SizedBox(height: 10),
            Text(
              '$counter',
              style: const TextStyle(
                fontSize: 52,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filled(
                  onPressed: onDecrement,
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.lavender,
                    foregroundColor: AppColors.primary,
                  ),
                  icon: const Icon(Icons.remove),
                ),
                const SizedBox(width: 18),
                IconButton.filled(
                  onPressed: onIncrement,
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.add),
                ),
                const SizedBox(width: 18),
                OutlinedButton(onPressed: onReset, child: const Text('Reset')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// 9. LEARNING MENU
// =====================================================

class LearningMenu extends StatelessWidget {
  final Function(String) onTap;

  const LearningMenu({super.key, required this.onTap});

  final List<Map<String, dynamic>> menus = const [
    {
      'title': 'Flutter',
      'icon': Icons.phone_android,
      'color': AppColors.lavender,
    },
    {'title': 'Courses', 'icon': Icons.menu_book, 'color': Color(0xFFFCEEF4)},
    {
      'title': 'Materials',
      'icon': Icons.library_books,
      'color': Color(0xFFEAF3FF),
    },
    {
      'title': 'Assignments',
      'icon': Icons.assignment,
      'color': Color(0xFFFFF3E5),
    },
    {'title': 'Grades', 'icon': Icons.bar_chart, 'color': Color(0xFFEAF7F0)},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: menus.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.65,
      ),
      itemBuilder: (context, index) {
        final menu = menus[index];

        return InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            if (menu['title'] == 'Flutter') {
              showDialog(
                context: context,
                builder: (_) => const FlutterInfoDialog(),
              );
            } else if (menu['title'] == 'Courses') {
              onTap('Courses');
            } else {
              onTap(menu['title']);
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.border.withValues(alpha: 0.5),
              ),
            ),
            padding: const EdgeInsets.all(13),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: menu['color'],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(menu['icon'], color: AppColors.primary, size: 23),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    menu['title'],
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkPurple,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// =====================================================
// 10. COURSES SCREEN
// =====================================================

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'My Courses',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Your Learning Journey 📚',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.darkPurple,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Explore your enrolled courses.',
            style: TextStyle(color: AppColors.mutedPurple),
          ),
          const SizedBox(height: 20),
          ...courses.map((course) => CourseCard(course: course)),
        ],
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final Course course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CourseDetailScreen(course: course),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.lavender,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(course.icon, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkPurple,
                          ),
                        ),
                        Text(
                          '${course.code} • ${course.credits} SKS',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.mutedPurple,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppColors.mutedPurple),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Course Progress',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.mutedPurple,
                    ),
                  ),
                  Text(
                    '${(course.progress * 100).round()}%',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: course.progress,
                backgroundColor: AppColors.lavender,
                color: AppColors.primary,
                minHeight: 7,
                borderRadius: BorderRadius.circular(10),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================
// 11. COURSE DETAIL
// =====================================================

class CourseDetailScreen extends StatelessWidget {
  final Course course;

  const CourseDetailScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Course Details')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.lavender,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(course.icon, size: 55, color: AppColors.primary),
            ),
            const SizedBox(height: 20),
            Text(
              course.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.darkPurple,
              ),
            ),
            const SizedBox(height: 10),
            DetailRow(label: 'Course Code', value: course.code),
            DetailRow(label: 'Credits', value: '${course.credits} SKS'),
            DetailRow(label: 'Lecturer', value: course.lecturer),
            DetailRow(
              label: 'Progress',
              value: '${(course.progress * 100).round()}%',
            ),
            const SizedBox(height: 20),
            const Text(
              'Course Description',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.darkPurple,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'This course provides learning materials, activities, '
              'and assignments to support your academic development.',
              style: TextStyle(height: 1.6, color: AppColors.mutedPurple),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const DetailRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.mutedPurple),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.darkPurple,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 12. PROFILE SCREEN
// =====================================================

class ProfileScreen extends StatelessWidget {
  final String studentName;
  final String studentNim;
  final String studentMajor;
  final String studentClass;
  final Function(String, String, String, String) onSave;

  const ProfileScreen({
    super.key,
    required this.studentName,
    required this.studentNim,
    required this.studentMajor,
    required this.studentClass,
    required this.onSave,
  });

  void editProfile(BuildContext context) {
    final nameController = TextEditingController(text: studentName);
    final nimController = TextEditingController(text: studentNim);
    final majorController = TextEditingController(text: studentMajor);
    final classController = TextEditingController(text: studentClass);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.card,
          title: const Text(
            'Edit Profile',
            style: TextStyle(color: AppColors.darkPurple),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ProfileInput(label: 'Name', controller: nameController),
                ProfileInput(label: 'NIM', controller: nimController),
                ProfileInput(label: 'Major', controller: majorController),
                ProfileInput(label: 'Class', controller: classController),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty ||
                    nimController.text.trim().isEmpty ||
                    majorController.text.trim().isEmpty ||
                    classController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please fill in all fields.')),
                  );
                  return;
                }

                onSave(
                  nameController.text.trim(),
                  nimController.text.trim(),
                  majorController.text.trim(),
                  classController.text.trim(),
                );
                Navigator.pop(dialogContext);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 15),
            const CircleAvatar(
              radius: 55,
              backgroundColor: AppColors.lavender,
              child: Icon(Icons.person, size: 65, color: AppColors.primary),
            ),
            const SizedBox(height: 16),
            Text(
              studentName,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppColors.darkPurple,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Student Account',
              style: TextStyle(color: AppColors.mutedPurple),
            ),
            const SizedBox(height: 25),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    DetailRow(label: 'NIM', value: studentNim),
                    const Divider(color: AppColors.lavender),
                    DetailRow(label: 'Major', value: studentMajor),
                    const Divider(color: AppColors.lavender),
                    DetailRow(label: 'Class', value: studentClass),
                    const Divider(color: AppColors.lavender),
                    const DetailRow(
                      label: 'University',
                      value: 'Institut Teknologi Sepuluh Nopember',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => editProfile(context),
                icon: const Icon(Icons.edit),
                label: const Text('Edit Profile'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileInput extends StatelessWidget {
  final String label;
  final TextEditingController controller;

  const ProfileInput({
    super.key,
    required this.label,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: AppColors.mutedPurple),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}

// =====================================================
// 13. MATERIALS SCREEN
// =====================================================

class MaterialsScreen extends StatelessWidget {
  const MaterialsScreen({super.key});

  final List<Map<String, dynamic>> materials = const [
    {'title': 'Introduction to Flutter', 'icon': Icons.phone_android},
    {'title': 'Dart Programming Basics', 'icon': Icons.code},
    {'title': 'Flutter Widgets', 'icon': Icons.widgets},
    {'title': 'State Management', 'icon': Icons.sync},
    {'title': 'Navigation and Routing', 'icon': Icons.navigation},
  ];

  @override
  Widget build(BuildContext context) {
    return LearningListScreen(
      title: 'Learning Materials',
      subtitle: 'Explore your study resources.',
      items: materials,
    );
  }
}

// =====================================================
// 14. ASSIGNMENTS SCREEN
// =====================================================

class AssignmentsScreen extends StatelessWidget {
  const AssignmentsScreen({super.key});

  final List<Map<String, dynamic>> assignments = const [
    {
      'title': 'Flutter UI Design',
      'subtitle': 'Create a student dashboard interface',
      'icon': Icons.design_services,
    },
    {
      'title': 'Interactive Counter',
      'subtitle': 'Practice StatefulWidget and setState()',
      'icon': Icons.calculate,
    },
    {
      'title': 'Navigation Assignment',
      'subtitle': 'Implement bottom navigation',
      'icon': Icons.navigation,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return LearningListScreen(
      title: 'Assignments',
      subtitle: 'Your academic tasks.',
      items: assignments,
    );
  }
}

// =====================================================
// 15. GRADES SCREEN
// =====================================================

class GradesScreen extends StatelessWidget {
  const GradesScreen({super.key});

  final List<Map<String, dynamic>> grades = const [
    {'title': 'Flutter Fundamentals', 'subtitle': 'A', 'icon': Icons.code},
    {'title': 'Dart Programming', 'subtitle': 'A-', 'icon': Icons.terminal},
    {'title': 'UI Design', 'subtitle': 'B+', 'icon': Icons.palette},
    {'title': 'State Management', 'subtitle': 'A', 'icon': Icons.sync},
  ];

  @override
  Widget build(BuildContext context) {
    return LearningListScreen(
      title: 'My Grades',
      subtitle: 'Your sample academic results.',
      items: grades,
      showArrow: false,
    );
  }
}

// =====================================================
// 16. REUSABLE LEARNING LIST
// =====================================================

class LearningListScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Map<String, dynamic>> items;
  final bool showArrow;

  const LearningListScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.items,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(subtitle, style: const TextStyle(color: AppColors.mutedPurple)),
          const SizedBox(height: 20),
          ...items.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: AppColors.lavender,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    item['icon'] as IconData,
                    color: AppColors.primary,
                  ),
                ),
                title: Text(
                  item['title'] as String,
                  style: const TextStyle(
                    color: AppColors.darkPurple,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  item['subtitle'] as String? ?? '',
                  style: const TextStyle(color: AppColors.mutedPurple),
                ),
                trailing: showArrow
                    ? const Icon(
                        Icons.chevron_right,
                        color: AppColors.mutedPurple,
                      )
                    : Text(
                        item['subtitle'] as String,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 17. NOTIFICATION DIALOG
// =====================================================

class NotificationDialog extends StatelessWidget {
  const NotificationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.card,
      title: const Text(
        'Notifications',
        style: TextStyle(color: AppColors.darkPurple),
      ),
      content: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.menu_book, color: AppColors.primary),
            title: Text('Welcome to Student Dashboard!'),
            subtitle: Text('Start exploring your learning activities.'),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.assignment, color: AppColors.primary),
            title: Text('Stay productive!'),
            subtitle: Text('Remember to complete your assignments.'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}

// =====================================================
// 18. FLUTTER INFO DIALOG
// =====================================================

class FlutterInfoDialog extends StatelessWidget {
  const FlutterInfoDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.card,
      title: const Text(
        'About Flutter',
        style: TextStyle(color: AppColors.darkPurple),
      ),
      content: const Text(
        'Flutter is an open-source UI framework by Google. '
        'It allows developers to build applications using Dart '
        'from a single codebase.',
        style: TextStyle(color: AppColors.mutedPurple, height: 1.5),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Got it'),
        ),
      ],
    );
  }
}
