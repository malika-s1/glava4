// 4.1 
class Smartphone {
  final String brand;
  final String model;
  final int memoryGb;
  bool isOn = false;

  Smartphone(this.brand, this.model, this.memoryGb);

  @override
  String toString() => 'Smartphone($brand $model, ${memoryGb}GB, isOn: $isOn)';
}

// 4.2 
class RobotV1 {
  String name = 'Default';
}

class RobotV2 {
  String name;
  RobotV2(this.name);
}

// 4.3 
class Book {
  final String title;
  final String author;
  final int year;
  bool isAvailable;

  Book({
    required this.title,
    required this.author,
    required this.year,
    this.isAvailable = true,
  });

  @override
  String toString() =>
      'Book("$title", $author, $year, available: $isAvailable)';
}

// Именованные параметры удобнее позиционных при четырёх и более полях:
// 1. Нельзя перепутать аргументы одного типа (например, title и author)
// 2. В месте вызова сразу видно назначение каждого значения
// 3. Необязательные поля можно опускать а порядок аргументов менять свободно

//  4.4 
class BankCard {
  final String number;
  final String owner;
  double balance;

  BankCard(this.number, this.owner, this.balance);

  BankCard.empty(String number, String owner) : this(number, owner, 0);

  @override
  String toString() => 'BankCard($number, $owner, balance: $balance)';
}

// 4.5 
class Student {
  final int id;
  final String name;
  int course;
  String group;

  Student({
    required this.id,
    required this.name,
    required this.course,
    required this.group,
  });

  void moveToNextCourse() {
    course += 1;
  }

  @override
  String toString() =>
      'Student(#$id, $name, course: $course, group: $group)';
}

//  4.6 
class BankAccount {
  final String number;
  double balance;

  BankAccount(this.number, double initialBalance) : balance = initialBalance {
    if (balance < 0) {
      print(
        'Предупреждение: отрицательный начальный остаток ($balance) '
        'для счёта $number заменён на 0.',
      );
      balance = 0;
    }
  }

  bool withdraw(double amount) {
    if (amount <= 0 || amount > balance) return false;
    balance -= amount;
    return true;
  }

  @override
  String toString() => 'BankAccount($number, balance: $balance)';
}

// 4.7 
class GameCharacter {
  static const int _rookieHp = 100;
  static const int _rookieLevel = 1;
  static const int _rookieGold = 0;

  static const int _veteranHp = 200;
  static const int _veteranLevel = 10;
  static const int _veteranGold = 500;

  final String name;
  int hp;
  int level;
  int gold;

  GameCharacter({
    required this.name,
    required this.hp,
    required this.level,
    required this.gold,
  });

  GameCharacter.rookie(String name)
      : this(
          name: name,
          hp: _rookieHp,
          level: _rookieLevel,
          gold: _rookieGold,
        );

  GameCharacter.veteran(String name)
      : this(
          name: name,
          hp: _veteranHp,
          level: _veteranLevel,
          gold: _veteranGold,
        );

  @override
  String toString() =>
      'GameCharacter($name, hp: $hp, lvl: $level, gold: $gold)';
}

// 4.8 
class WarehouseRobot {
  static const int _maxEnergy = 100;
  static const int _chargeStep = 30;
  static const int _kgPerEnergyUnit = 5;

  final String name;
  int energy;
  int carriedKg;
  bool isCharging;

  WarehouseRobot(this.name)
      : energy = _maxEnergy,
        carriedKg = 0,
        isCharging = false;

  WarehouseRobot.charging(this.name)
      : energy = 10,
        carriedKg = 0,
        isCharging = true;

  bool carry(int kg) {
    if (isCharging || energy <= 0 || kg <= 0) return false;
    final cost = (kg / _kgPerEnergyUnit).ceil();
    if (cost > energy) return false;
    energy -= cost;
    carriedKg += kg;
    return true;
  }

  void startCharging() {
    isCharging = true;
  }

  void charge() {
    if (!isCharging) return;
    energy += _chargeStep;
    if (energy >= _maxEnergy) {
      energy = _maxEnergy;
      isCharging = false;
    }
  }
}

void printTable(String title, List<WarehouseRobot> robots) {
  print('=== $title ===');
  print('Имя       | Энергия | Груз (кг) | Зарядка');
  for (final r in robots) {
    final nameCol = r.name.padRight(9);
    final energyCol = r.energy.toString().padLeft(7);
    final kgCol = r.carriedKg.toString().padLeft(9);
    final chCol = r.isCharging ? 'да' : 'нет';
    print('$nameCol | $energyCol | $kgCol | $chCol');
  }
  print('');
}

void main() {
  print('--- 4.1 ---');
  print(Smartphone('Samsung', 'Galaxy S25', 256));
  print(Smartphone('Apple', 'iPhone 16', 128));
  print(Smartphone('Xiaomi', '15 Ultra', 512));

  print('\n--- 4.2 ---');
  final r1 = RobotV1();
  print(r1.name);

  final r4 = RobotV2('R2');
  print(r4.name);

  print('\n--- 4.3 ---');
  print(Book(author: 'Джордж Оруэлл', year: 1949, isAvailable: false, title: '1984'));
  print(Book(title: 'Чистый код', author: 'Роберт Мартин', year: 2008));
  print(Book(year: 1967, title: 'Мастер и Маргарита', author: 'Михаил Булгаков'));

  print('\n--- 4.4 ---');
  print(BankCard('4276 0000 1111 2222', 'Алия Нур', 15000));
  print(BankCard('4276 0000 3333 4444', 'Данияр К.', 3200.5));
  print(BankCard.empty('4276 0000 5555 6666', 'Мадина С.'));
  print(BankCard.empty('4276 0000 7777 8888', 'Тимур А.'));

  print('\n--- 4.5 ---');
  final student = Student(id: 101, name: 'Айгерим', course: 3, group: 'SE-31');

  student.moveToNextCourse();
  student.group = 'SE-41';
  print(student);

  print('\n--- 4.6 ---');
  final acc1 = BankAccount('KZ01', 500);
  final acc2 = BankAccount('KZ02', 0);
  final acc3 = BankAccount('KZ03', -100);
  acc1.withdraw(120);
  acc3.withdraw(50);
  print(acc1);
  print(acc2);
  print(acc3);

  print('\n--- 4.7 ---');
  print(GameCharacter.rookie('Новичок'));
  print(GameCharacter.veteran('Ветеран'));
  print(GameCharacter(name: 'Маг', hp: 140, level: 5, gold: 250));

  print('\n--- 4.8 ---');
  final robots = [
    WarehouseRobot('Alpha'),
    WarehouseRobot('Beta'),
    WarehouseRobot('Gamma'),
    WarehouseRobot.charging('Delta'),
    WarehouseRobot.charging('Epsilon'),
  ];

  // Ожидание после раунда 1:
  // Alpha: E=95, KG=25, Ч=нет | Beta: E=97, KG=12, Ч=нет | Gamma: E=90, KG=50, Ч=нет
  // Delta: E=40, KG=0, Ч=да   | Epsilon: E=40, KG=0, Ч=да
  robots[0].carry(25);
  robots[1].carry(12);
  robots[2].carry(50);
  robots[3].charge();
  robots[4].charge();
  printTable('После раунда 1', robots);

  // Ожидание после раунда 2:
  // Alpha: E=75, KG=125, Ч=нет | Beta: E=100, KG=12, Ч=нет | Gamma: E=88, KG=57, Ч=нет
  // Delta: E=34, KG=30, Ч=нет  | Epsilon: E=70, KG=0, Ч=да
  robots[0].carry(100);
  robots[1].startCharging();
  robots[1].charge();
  robots[2].carry(7);
  robots[3].isCharging = false;
  robots[3].carry(30);
  robots[4].charge();
  printTable('После раунда 2', robots);

  // Ожидание после раунда 3:
  // Alpha: E=72, KG=140, Ч=нет | Beta: E=96, KG=32, Ч=нет | Gamma: E=100, KG=57, Ч=нет
  // Delta: E=26, KG=70, Ч=нет  | Epsilon: E=100, KG=0, Ч=нет
  robots[0].carry(15);
  robots[1].carry(20);
  robots[2].startCharging();
  robots[2].charge();
  robots[3].carry(40);
  robots[4].charge();
  printTable('После раунда 3', robots);
}
