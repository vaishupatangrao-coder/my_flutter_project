import '../models/quiz_model.dart';

final List<Quiz> weeklyQuizzes = [
  Quiz(
    id: 'w1_flutter_basics',
    title: 'Weekly Test #1',
    topic: 'Flutter Basics & Dart',
    questions: [
      Question(
        id: 'q1',
        text: 'What is Flutter primarily used for?',
        options: [
          'Web back-end development',
          'Cross-platform UI development',
          'Video game engine',
          'Embedded systems firmware'
        ],
        correctOptionIndex: 1,
        explanation: 'Flutter is Google\'s UI toolkit for building natively compiled applications for mobile, web, and desktop from a single codebase.'
      ),
      Question(
        id: 'q2',
        text: 'Which programming language is used for Flutter development?',
        options: ['Java', 'Kotlin', 'Swift', 'Dart'],
        correctOptionIndex: 3,
        explanation: 'Dart is the language used to write Flutter apps, developed by Google.'
      ),
      Question(
        id: 'q3',
        text: 'What do we call a UI element in Flutter?',
        options: ['Component', 'View', 'Widget', 'Module'],
        correctOptionIndex: 2,
        explanation: 'Everything in Flutter is a Widget!'
      ),
      Question(
        id: 'q4',
        text: 'What is the function used to start a Flutter app?',
        options: ['startApp()', 'runApp()', 'executeApp()', 'main()'],
        correctOptionIndex: 1,
        explanation: 'We call runApp(const MyApp()) in the main() function to start the app.'
      ),
      Question(
        id: 'q5',
        text: 'Which command is used to get dependencies in a Flutter project?',
        options: ['flutter get', 'flutter run', 'flutter pub get', 'flutter build'],
        correctOptionIndex: 2,
        explanation: 'flutter pub get downloads the packages mentioned in pubspec.yaml.'
      ),
      Question(
        id: 'q6',
        text: 'What is the root of most Flutter applications?',
        options: ['MaterialApp', 'Scaffold', 'Container', 'SizedBox'],
        correctOptionIndex: 0,
        explanation: 'MaterialApp is the common root that provides routing, themes, and localization.'
      ),
      Question(
        id: 'q7',
        text: 'Which widget is used for styling and spacing?',
        options: ['Row', 'Column', 'Container', 'Stack'],
        correctOptionIndex: 2,
        explanation: 'Container allows you to customize positioning, size, padding, and decoration.'
      ),
      Question(
        id: 'q8',
        text: 'How do you update the UI in a StatefulWidget?',
        options: ['update()', 'refresh()', 'setState()', 'rebuild()'],
        correctOptionIndex: 2,
        explanation: 'setState() notifies the framework that the internal state has changed and needs a rebuild.'
      ),
      Question(
        id: 'q9',
        text: 'Which layout widget aligns children horizontally?',
        options: ['Column', 'Stack', 'Row', 'Center'],
        correctOptionIndex: 2,
        explanation: 'Row displays its children in a horizontal array.'
      ),
      Question(
        id: 'q10',
        text: 'What is the purpose of "pubspec.yaml" file?',
        options: ['To write Dart code', 'To manage project metadata and dependencies', 'To design UI', 'To store app data'],
        correctOptionIndex: 1,
        explanation: 'The pubspec file is used to define project details, version, and external packages.'
      ),
    ],
    durationMinutes: 10,
  ),
  Quiz(
    id: 'w2_flutter_ui',
    title: 'Weekly Test #2',
    topic: 'Flutter UI & Layouts',
    questions: [
      Question(
        id: 'q1',
        text: 'Which widget provides a default app bar and body structure?',
        options: ['MaterialApp', 'AppBar', 'Scaffold', 'SafeArea'],
        correctOptionIndex: 2,
        explanation: 'Scaffold provides a high-level structure with slots for AppBar, Drawers, and FloatingActionButton.'
      ),
      Question(
        id: 'q2',
        text: 'What does the "Expanded" widget do?',
        options: ['Makes the widget invisible', 'Forces a child to fill available space', 'Spins the widget', 'Adds a border'],
        correctOptionIndex: 1,
        explanation: 'Expanded expands a child of a Row, Column, or Flex so that the child fills the available space.'
      ),
      Question(
        id: 'q3',
        text: 'Which widget is used to avoid hardware notches and status bars?',
        options: ['Padding', 'SafeArea', 'SizedBox', 'ClipRect'],
        correctOptionIndex: 1,
        explanation: 'SafeArea indents its child by sufficient padding to avoid intrusions by the operating system.'
      ),
      Question(
        id: 'q4',
        text: 'How many children can a "Column" widget have?',
        options: ['Exactly one', 'Zero', 'Two', 'Unlimited (Multiple)'],
        correctOptionIndex: 3,
        explanation: 'Column takes a "children" list property, allowing multiple widgets vertically.'
      ),
      Question(
        id: 'q5',
        text: 'What is the main axis for a "Column" widget?',
        options: ['Horizontal', 'Vertical', 'Diagonal', 'Z-axis'],
        correctOptionIndex: 1,
        explanation: 'For a Column, the main axis is vertical. For a Row, it is horizontal.'
      ),
    ],
    durationMinutes: 8,
  ),
];
