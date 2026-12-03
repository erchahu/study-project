void main() {
  var point = (3, 4);
  print(point.$1); // 3
  print(point.$2); // 4

  var user = (name: 'Luna', age: 81);
  print(user.name); // Luna
  print(user.age);  // 81

  (String, int) makeUser(String name, int age) {
    return (name, age);
  }

  print(makeUser('Luna', 81)); // (Luna, 81)

  final (name, age) = makeUser('Luna', 81);
  print(name); // Luna
  print(age);  // 81

  String label(int age) {
    return switch (age) {
      >= 18 => 'adult',
      >= 13 => 'teenager',
      >= 3 => 'child',
      _ => 'baby',
    };
  }

  label(81); // adult
  label(13); // teenager
  label(3); // child
  label(0); // baby

  var person = ('Luna', 81);
  // if (person case (String name, int age)) {
  //   print('$name, $age');
  // }
  if (person case (String name, int age)) {
    print('$name, $age');
  }
  print(age);  // 81
}