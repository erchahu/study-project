// 类
// class User {
//   String name;
//   int age;
//   String? email;

//   User({
//     required this.name,
//     required this.age,
//     this.email,
//   });

//   String describe() {
//     return '$name, $age, ${email ?? 'not set'}';
//   }
// }

// void main() {
//   final user1 = User(name: 'Sera', age: 18, email: 'sera@example.com');
//   final user2 = User(name: 'Sera', age: 18);

//   print(user1.describe()); // Sera, 18, sera@example.com
//   print(user2.describe()); // Sera, 18, not set
//   print(user1.name);       // Sera
// }

// 练习
// class User {
//   final String name;
//   final int age;
//   final String? email;

//   User({
//     required this.name,
//     required this.age,
//     this.email,
//   });

//   String describe() {
//     return '${name}, ${age}, ${email ?? 'not set'}';
//   }

//   bool hasEmail() {
//     return email != null;
//   }
// }

// void main() {
//   final User user1 = User(name: 'John', age: 18, email: 'John@example.com');
//   final User user2 = User(name: 'Luna', age: 81);

//   print(user1.describe()); // John, 18, John@example.com
//   print(user2.describe()); // Luna, 81, not set
//   print(user1.hasEmail()); // true
//   print(user2.hasEmail()); // false
// }

// 继承
// class Person {
//   final String name;

//   Person(this.name);

//   String describe() {
//     return name;
//   }
// }

// class User extends Person {
//   final int age;
//   final String? email;

//   User({
//     required String name,
//     required this.age,
//     this.email,
//   }) : super(name);

//   bool hasEmail() {
//     return email != null;
//   }

//   @override
//   String describe() {
//     return '$name, $age, ${email ?? 'not set'}';
//   }
// }

// void main() {
//   final user = User(name: 'Luna', age: 81);
//   print(user.name);        // Luna，这个字段来自 Person
//   print(user.describe());  // Luna, 81, not set
//   print(user.hasEmail());  // false
// }

// 继承- 练习
/**
 * 练习：写一个 `Animal` 类，
 * 有 `final String name`、一个接收 `name` 的构造函数，以及方法 `String speak()`，返回 `'...'`。
 * 再写 `Dog extends Animal`，构造函数用 `Dog(super.name)` 把名字传给父类，并 `@override` `speak()`，返回 `'Woof, I am $name'`。
 * 在 `main()` 里创建一个 `Dog`，打印它的 `name` 和 `speak()`。把代码或运行结果发给我。
 */

class Animal {
  final String name;

  Animal(this.name);

  String speak() => '...';
}

class Dog extends Animal {
  final String kind;
  final String? color;

  Dog({
    required String name,
    required this.kind,
    this.color,
  }) : super(name);

  @override
  String speak() => 'Woof, I am $name';

  String describe() => 'I am a $kind, my color is ${color ?? 'not set'}';
}

main() {
  final Dog dog = Dog(name: 'ALyu', kind: 'Golden Retriever', color: 'Golden');

  final Dog dog2 = Dog(name: 'Opps', kind: 'Labrador');
  print(dog.name);
  print(dog.speak());
  print(dog.describe());
  print(dog2.name);
  print(dog2.speak());
  print(dog2.describe());
}