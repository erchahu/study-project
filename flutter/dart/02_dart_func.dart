void main() {
  print(sayHello(name: 'Sera'));

  print(printScore('Sera', 98));
  print(printScore('John'));

  final user1 = formatUser(name: 'Sera', age: 18, email: 'sera@example.com');
  print(user1);
  final user2 = formatUser(name: 'Sera', age: 18);
  print(user2);

  main1();
}

String sayHello({ required String name }) {
  return 'Hello, $name!';
}

String printScore(String name, [int score = 0]) {
  return 'Hello, $name! Your score is $score.';
}

/**
 * - 用命名参数：`name` 是必传的 `String`，`age` 是必传的 `int`，`email` 是可选的 `String?`，默认 `null`
 * - 返回一句字符串。有 email 时返回 `Sera, 18, sera@example.com` 这种格式；没有 email 时返回 `Sera, 18, not set`
 * - 在 `main()` 里分别用有 email 和没有 email 两种方式调用，并 `print` 结果
 */
String formatUser({ required String name, required int age, String? email }) {
  return '$name, $age, ${email ?? 'no set'}';
}

main1 () {
  print('main1');
}