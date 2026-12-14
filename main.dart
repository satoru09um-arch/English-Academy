import 'package:flutter/material.dart';

void main() => runApp(const EnglishAcademyApp());

class EnglishAcademyApp extends StatelessWidget {
  const EnglishAcademyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'English Academy',
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3157C8)), useMaterial3: true),
    home: const HomePage(),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const units = [
    'Hello!', 'Your world', 'All about you', 'Family and friends',
    'Things I like!', 'Every day', 'Favourite things', 'Home sweet home',
    'Past times', 'We had a good time!', 'We can do it!', 'Thank you very much!',
    "What's happening now?", "Let's go!"
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('English Academy'), centerTitle: true),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Салом! Хуш омадӣ ба English Academy', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8), const Text('98 рӯз • 14 Unit • Ҳар рӯз 5–6 калима'),
        const SizedBox(height: 14), const LinearProgressIndicator(value: 0),
        const SizedBox(height: 6), const Text('Пешрафт: 0 аз 98 рӯз'),
      ]))),
      const SizedBox(height: 12),
      const Text('Китоби якум — Beginner', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      ...List.generate(units.length, (i) => Card(child: ListTile(
        leading: CircleAvatar(child: Text('${i + 1}')),
        title: Text('Unit ${i + 1}: ${units[i]}'),
        subtitle: Text('7 рӯз • Санҷиши Unit дар рӯзи 7'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => UnitPage(number: i + 1, title: units[i]))),
      ))),
      const SizedBox(height: 12),
      Card(child: ListTile(leading: const Icon(Icons.record_voice_over), title: const Text('Омӯзгори AI'), subtitle: const Text('Суҳбат бо овоз ва матн — баъди пайваст кардани сервер'), onTap: () => showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Омӯзгори AI'), content: const Text('Ин қисми барнома ҳоло намунавӣ аст. Барои суҳбати воқеии овозӣ сервер ва калиди API лозим мешавад.'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Фаҳмо'))])))),
    ]),
  );
}

class UnitPage extends StatelessWidget {
  const UnitPage({super.key, required this.number, required this.title});
  final int number;
  final String title;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Unit $number')),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      Text(title, style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      const Text('Ин Unit 7 рӯз дорад. Ҳар рӯз 5–6 калима, такрор ва мини-тест меомӯзӣ.'),
      const SizedBox(height: 16),
      ...List.generate(7, (i) => Card(child: ListTile(leading: CircleAvatar(child: Text('${i + 1}')), title: Text('Рӯзи ${i + 1}'), subtitle: Text(i == 6 ? 'Такрор ва санҷиши Unit' : 'Калимаҳо, мисолҳо ва мини-тест'), onTap: () => showDialog(context: context, builder: (_) => AlertDialog(title: Text('Рӯзи ${i + 1}'), content: const Text('Маводи пурраи дарс дар марҳилаи навбатӣ илова мешавад.'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Хуб'))])))),
      const SizedBox(height: 12),
      const Text('Қоида: барои гузаштан ба Unit-и нав бояд аз санҷиш ҳадди ақал 60/100 хол гирӣ.'),
    ]),
  );
}
