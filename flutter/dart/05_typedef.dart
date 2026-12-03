// typedef User = (String name, int age);

// User makeUser(String name, int age) {
//   return (name, age);
// }

// void main() {
//   final (name, age) = makeUser('Luna', 81);
//   print(name); // Luna
//   print(age);  // 81
// }

/**
 * 练习：
 * 写一个 `(String, int) makeUser(String name, int age)`，返回一个 Record。
 * 在 `void main()` 里调用它，并用 `final (name, age) = ...` 拆开。
 * 再用 `switch` 表达式根据 `age` 得到 `'adult'`（`>= 18`）或 `'minor'`（其他情况），把名字、年龄和这个标签打印出来。
 * 另外声明 `typedef ScoreMap = Map<String, int>;`，创建一个包含至少两个分数的 `ScoreMap` 并打印。
 */

(String, int) makeUser(String name, int age) {
  return (name, age);
}

typedef ScoreMap = Map<String, int>;

void main() {
  final (name, age) = makeUser('Luna', 22);
  String label = switch (age) {
    >= 18 => 'adult',
    _ => 'minor',
  };
  print('$name, $age, $label');

  ScoreMap scores = { 'math': 90, 'english': 88 };
  print(scores);
}