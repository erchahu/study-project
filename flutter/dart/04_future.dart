// Future<String> getName() async {

//   await Future.delayed(Duration(seconds: 3));

//   return 'John';
// }

// void main() async {
//   print('Start…………');
//   final name = await getName();

//   print('End…………, $name');
// }

/**
 * 练习：写一个 `Future<String> delayedSpeak(Dog dog)` 函数，
 * 函数体里先 `await Future.delayed(const Duration(seconds: 1))`，再 `return dog.speak()`。
 * 在 `void main() async` 里创建一个 `Dog`，先打印 `waiting...`，再 `await delayedSpeak(dog)`，最后把结果打印出来。
 */

class Animal {
  String name;

  Animal({required this.name});

  String speak () {
    return 'Animal $name is speaking';
  }
}

class Dog extends Animal {
  Dog({ required super.name });

  @override
  String speak() {
    return 'Dog $name is speaking';
  }
}

Future<String> delayedSpeak(Dog dog) async {

  await Future.delayed(Duration(seconds: 3));

  return dog.speak();
}

void main () async {
  print('waiting...');
  final dog = Dog(name: 'Rex');
  final result = await delayedSpeak(dog);
  print(result);


  print(grade(95));
  print(grade(85));
  print(grade(75));
  print(grade(65));
  print(grade(55));
  print(grade(45));
  print(grade(35));
  print(grade(25));
  print(grade(15));

  final scores = [95, 85, 75, 65, 55, 45, 35, 25, 15];
  for (var score in scores) {
    print('$score: ${grade(score)}');
  }

  print(upperName('Luna'));
  print(upperName(null));

  String? title = null;
  title ??= 'Dart';
  print(title);
}


String grade(int score) {
  if (score < 0) {
    assert(score >= 0, 'score must be greater than 0');
  }
  if (score > 100) {
    assert(score <= 100, 'score must be smaller than 100');
  }
  
  if (score >= 90) {
    return 'A';
  }
  if (score >= 80) {
    return 'B';
  }
  if (score >= 70) {
    return 'C';
  }
  if (score >= 60) {
    return 'D';
  }
  return 'F';
}

/**
 * 写一个 `String upperName(String? name)`。
 * 如果 `name` 不是 `null`，用 `if` 提升后返回 `name.toUpperCase()`；
 * 如果是 `null`，返回 `'UNKNOWN'`。不要用 `!`。
 * 在 `void main()` 里分别传入 `'Luna'` 和 `null` 并打印。另
 * 外再声明一个 `String? title`，先保持 `null`，然后写 `title ??= 'Dart'`，再打印 `title`。
 */

String upperName(String? name) {
  if (name != null) {
    return name.toUpperCase();
  }
  return 'UNKNOWN';
}