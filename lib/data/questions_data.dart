import '../models/question_model.dart';

const List<String> categoriesList = [
  'Dart',
  'Flutter',
  'Git',
  'OOP',
  'Odd & Even',
  'General',
  'Math',
];

final List<Question> seedQuestions = [

  Question(
    category: 'Dart',
    text: 'What is the output of 2 + 2 in Dart?',
    options: ['22', '4', '2+2', 'Error'],
    correctIndex: 1,
  ),
  Question(
    category: 'Dart',
    text: 'Which keyword is used to declare a constant variable in Dart?',
    options: ['final', 'const', 'var', 'let'],
    correctIndex: 1,
  ),
  Question(
    category: 'Dart',
    text: 'Which operator checks equality in Dart?',
    options: ['=', '==', '===', '!=!='],
    correctIndex: 1,
  ),
  Question(
    category: 'Dart',
    text: 'What is the correct type for a list of strings in Dart?',
    options: ['List<String>', 'String<List>', 'Array<String>', 'Strings[]'],
    correctIndex: 0,
  ),
  Question(
    category: 'Dart',
    text: 'What does “null safety” mean in Dart?',
    options: [
      'Variables can never be null',
      'Null is always allowed',
      'Null must be handled explicitly',
      'Null removes type checking'
    ],
    correctIndex: 2,
  ),

  Question(
    category: 'Flutter',
    text: 'Which widget is used for building Material Design apps?',
    options: ['CupertinoApp', 'MaterialApp', 'WidgetApp', 'AppRoot'],
    correctIndex: 1,
  ),
  Question(
    category: 'Flutter',
    text: 'What does setState do in Flutter?',
    options: [
      'Creates a new widget tree file',
      'Updates state and rebuilds the UI',
      'Stops the app',
      'Deletes cache'
    ],
    correctIndex: 1,
  ),
  Question(
    category: 'Flutter',
    text: 'Which widget arranges children vertically?',
    options: ['Row', 'Stack', 'Column', 'Wrap'],
    correctIndex: 2,
  ),
  Question(
    category: 'Flutter',
    text: 'What is a StatefulWidget used for?',
    options: [
      'UI that never changes',
      'UI that depends on state changes',
      'Only for animations',
      'Only for networking'
    ],
    correctIndex: 1,
  ),
  Question(
    category: 'Flutter',
    text: 'Which widget provides a page structure with AppBar and body?',
    options: ['Scaffold', 'Container', 'Center', 'Padding'],
    correctIndex: 0,
  ),
  Question(
    category: 'Flutter',
    text: 'Navigation between screens in Flutter is commonly done using:',
    options: ['Navigator', 'RouterOnly', 'ScreenManager', 'PageStacker'],
    correctIndex: 0,
  ),
  Question(
    category: 'Flutter',
    text: 'What does hot reload do?',
    options: [
      'Reinstalls the app',
      'Restarts the device',
      'Updates code changes without losing state',
      'Deletes build folder'
    ],
    correctIndex: 2,
  ),
  Question(
    category: 'Flutter',
    text: 'Which widget adds empty space with a fixed height/width?',
    options: ['Spacer', 'SizedBox', 'Gapper', 'EmptyBox'],
    correctIndex: 1,
  ),
  Question(
    category: 'Flutter',
    text: 'Which widget centers its child?',
    options: ['Align', 'Center', 'Middle', 'Positioned'],
    correctIndex: 1,
  ),
  Question(
    category: 'Flutter',
    text: 'Which one is NOT a Flutter layout widget?',
    options: ['Row', 'Column', 'Stack', 'Http'],
    correctIndex: 3,
  ),
  Question(
    category: 'Flutter',
    text: 'What is the correct way to start a Flutter app?',
    options: ['runApp()', 'startApp()', 'initApp()', 'launchApp()'],
    correctIndex: 0,
  ),

  Question(
    category: 'General',
    text: 'Which file is the entry point of a Flutter app?',
    options: ['app.dart', 'index.dart', 'main.dart', 'start.dart'],
    correctIndex: 2,
  ),
  Question(
    category: 'General',
    text: 'Which command fetches packages in Flutter?',
    options: ['flutter get', 'flutter pub get', 'flutter packages', 'pub install'],
    correctIndex: 1,
  ),
  Question(
    category: 'General',
    text: 'Where do you usually define app dependencies?',
    options: ['build.gradle', 'pubspec.yaml', 'settings.json', 'manifest.xml'],
    correctIndex: 1,
  ),
  Question(
    category: 'General',
    text: 'Which method is called when a StatefulWidget is first created?',
    options: ['build()', 'initState()', 'dispose()', 'createState()'],
    correctIndex: 1,
  ),

  Question(
    category: 'Git',
    text: 'Which command creates a new Git repository?',
    options: ['git start', 'git init', 'git new', 'git create'],
    correctIndex: 1,
  ),
  Question(
    category: 'Git',
    text: 'Which command uploads commits to GitHub?',
    options: ['git send', 'git push', 'git upload', 'git publish'],
    correctIndex: 1,
  ),

  Question(
    category: 'OOP',
    text: 'Which concept allows one class to inherit from another?',
    options: ['Encapsulation', 'Inheritance', 'Polymorphism', 'Abstraction'],
    correctIndex: 1,
  ),
  Question(
    category: 'OOP',
    text: 'Which concept means “one interface, many implementations”?',
    options: ['Encapsulation', 'Inheritance', 'Polymorphism', 'Compilation'],
    correctIndex: 2,
  ),

  Question(
    category: 'Odd & Even',
    text: 'Which number is even?',
    options: ['7', '11', '14', '9'],
    correctIndex: 2,
  ),
  Question(
    category: 'Odd & Even',
    text: 'Which number is odd?',
    options: ['10', '22', '18', '15'],
    correctIndex: 3,
  ),

  Question(
    category: 'Math',
    text: 'What is 12 × 3?',
    options: ['36', '15', '24', '30'],
    correctIndex: 0,
  ),
  Question(
    category: 'Math',
    text: 'What is the square root of 81?',
    options: ['7', '8', '9', '10'],
    correctIndex: 2,
  ),
];
