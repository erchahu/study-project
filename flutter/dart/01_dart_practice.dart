void main() {
  var isReady = true;
  if (isReady) {
    print('Ready to go! ${isReady.runtimeType}');
  }

  String name = 'Sera';
  int age = 20;
  double score = 98.5;
  bool isLearning = true;
  final date = DateTime.now();

  print("$name is $age, score is $score, $isLearning is very good, $date");

  const pi = 3.14;
  final radius = 10;
  double area = pi * radius * radius;
  print("The area of the circle is $area");

  /**
   * List is a collection of objects that are ordered and indexed.
   */
  List<String> fruits = ['apple', 'banana', 'cherry'];
  print('fruits: $fruits');
  fruits.add('orange');
  print('fruits add: $fruits');
  fruits.remove('banana');
  print('fruits remove: $fruits');
  fruits.clear();
  print('fruits clear: $fruits');
  print('fruits length: ${fruits.length}');
  print('fruits.isEmpty: ${fruits.isEmpty}');
  print('fruits.isNotEmpty: ${fruits.isNotEmpty}');
  print('fruits.contains("apple"): ${fruits.contains("apple")}');
  print('fruits.contains("banana"): ${fruits.contains("banana")}');

  /**
   * Map is a collection of key-value pairs.
   */
  Map<String, int> scores = {'Sera': 98, 'John': 85, 'Jane': 92};
  print('scores: $scores');
  scores['Sera'] = 100;
  print('scores update: $scores');
  scores['Tom'] = 95;
  print('scores add: $scores');
  scores.remove('John');
  print('scores remove: $scores');
  scores.clear();
  print('scores clear: $scores');
  print('scores length: ${scores.length}');
  print('scores isEmpty: ${scores.isEmpty}');
  print('scores isNotEmpty: ${scores.isNotEmpty}');
  print('scores.containsKey("Sera"): ${scores.containsKey("Sera")}');
  print('scores.containsKey("A"): ${scores.containsKey("A")}');

  /**
   * Set is a collection of objects that are unique and unordered.
   */
  Set<String> names = {'Sera', 'John', 'Jane', 'Tom'};
  print('names: $names');
  names.add('Sera');
  print('names add: $names');
  names.remove('John');
  print('names remove: $names');
  names.clear();
  print('names clear: $names');
  print('names length: ${names.length}');
  print('names isEmpty: ${names.isEmpty}');
  print('names isNotEmpty: ${names.isNotEmpty}');
  print('names.contains("Sera"): ${names.contains("Sera")}');
  print('names.contains("A"): ${names.contains("A")}');
}