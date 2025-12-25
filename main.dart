import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Flutter Tasks')),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Task1(),
              Divider(),
              Task2(),
              Divider(),
              Task3(),
              Divider(),
              Task4(),
              Divider(),
              Task5(),
              Divider(),
              Task6(),
            ],
          ),
        ),
      ),
    );
  }
}

// Task 1
class Task1 extends StatefulWidget {
  @override
  _Task1State createState() => _Task1State();
}

class _Task1State extends State<Task1> {
  String reversed = '';
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          onChanged: (val) => setState(() => reversed = val.split('').reversed.join()),
          decoration: InputDecoration(labelText: 'Введіть текст'),
        ),
        Text('Обернений: $reversed')
      ],
    );
  }
}

// Task 2
class Task2 extends StatefulWidget {
  @override
  _Task2State createState() => _Task2State();
}

class _Task2State extends State<Task2> {
  final aController = TextEditingController();
  final bController = TextEditingController();
  String result = '';

  void calculate() {
    final a = double.tryParse(aController.text) ?? 0;
    final b = double.tryParse(bController.text) ?? 0;
    setState(() => result = (a - (a * b / 100)).toString());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: aController, decoration: InputDecoration(labelText: 'Число')), 
        TextField(controller: bController, decoration: InputDecoration(labelText: 'Відсотки')),
        ElevatedButton(onPressed: calculate, child: Text('Обчислити')),
        Text('Результат: $result')
      ],
    );
  }
}

// Task 3
class Task3 extends StatefulWidget {
  @override
  _Task3State createState() => _Task3State();
}

class _Task3State extends State<Task3> {
  String input = '';
  Color btnColor = Colors.red;

  void updateColor(String val) {
    final num = int.tryParse(val) ?? 0;
    setState(() {
      if (num < 30) btnColor = Colors.red;
      else if (num <= 70) btnColor = Colors.yellow;
      else btnColor = Colors.green;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          onChanged: updateColor,
          decoration: InputDecoration(labelText: 'Введіть число'),
          keyboardType: TextInputType.number,
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(backgroundColor: btnColor),
          child: Text('Кнопка'),
        )
      ],
    );
  }
}

// Task 4
class Task4 extends StatefulWidget {
  @override
  _Task4State createState() => _Task4State();
}

class _Task4State extends State<Task4> {
  String result = '';
  final controller = TextEditingController();

  void convertBinary() {
    try {
      final decimal = int.parse(controller.text, radix: 2);
      setState(() => result = decimal.toString());
    } catch (_) {
      setState(() => result = 'Невірне бінарне число');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: controller, decoration: InputDecoration(labelText: 'Бінарне число')),
        ElevatedButton(onPressed: convertBinary, child: Text('Конвертувати')),
        Text('Десяткове: $result')
      ],
    );
  }
}

// Task 5
class Task5 extends StatefulWidget {
  @override
  _Task5State createState() => _Task5State();
}

class _Task5State extends State<Task5> {
  bool isEven = false;
  bool div3 = false;
  bool div5 = false;

  void checkConditions(String val) {
    final n = int.tryParse(val);
    setState(() {
      isEven = n != null && n % 2 == 0;
      div3 = n != null && n % 3 == 0;
      div5 = n != null && n % 5 == 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            onChanged: checkConditions,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Число'),
          ),
        ),
        Checkbox(value: isEven, onChanged: null),
        Checkbox(value: div3, onChanged: null),
        Checkbox(value: div5, onChanged: null),
      ],
    );
  }
}

// Task 6
class Task6 extends StatefulWidget {
  @override
  _Task6State createState() => _Task6State();
}

class _Task6State extends State<Task6> {
  int days = 1;

  String getDayWord(int n) {
    if (n == 1) return 'день';
    if (n >= 2 && n <= 4) return 'дні';
    return 'днів';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$days ${getDayWord(days)}'),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () => setState(() => days++), child: Text('^')),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: () => setState(() => days = (days > 1) ? days - 1 : 1),
              child: Text('v'),
            )
          ],
        )
      ],
    );
  }
}
