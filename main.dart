void main() {
  task1_1();
  task1_2();
  task1_3();
  task1_4();
  task1_5();
  task1_6();
  task1_7();
  task1_8();
}

void task1_1() {
  final objects = [
    'Кофемашина',
    'Смартфон',
    'Банковская карта',
    'Студент',
    'Робот-пылесос',
  ];

  final characteristics = {
    'Уровень воды в баке': 'Кофемашина',
    'Заряд батареи': 'Смартфон',
    'Баланс карты': 'Банковская карта',
    'Средний балл': 'Студент',
  };

  final actions = {
    'Приготовить эспрессо': 'Кофемашина',
    'Позвонить': 'Смартфон',
    'Начать уборку': 'Робот-пылесос',
  };

  print('=== Задание 1.1 ===');
  print('Объекты: $objects');
  print('Характеристики: $characteristics');
  print('Действия: $actions');
}

void task1_2() {
  final robotVacuum = {
    'battery': 85,
    'dustbinMl': 450,
    'noiseDb': 58.5,
    'room': 'Кухня',
  };

  final bankCard = {
    'balance': 15400.50,
    'number': '4276 0000 1111 2222',
    'validityMonths': 36,
    'isBlocked': false,
  };

  final gameCharacter = {
    'hp': 100,
    'speed': 4.5,
    'name': 'Ария',
    'inCombat': true,
  };

  print('=== Задание 1.2 ===');
  print('Робот-пылесос: $robotVacuum');
  print('Банковская карта: $bankCard');
  print('Игровой персонаж: $gameCharacter');
}

bool _lampIsOn = false;
int _lampBrightness = 0;
String _lampColor = 'белый';

void _lampTurnOn() {
  _lampIsOn = true;
}

void _lampTurnOff() {
  _lampIsOn = false;
}

void _lampSetBrightness(int value) {
  if (!_lampIsOn) {
    return;
  }
  _lampBrightness = value;
}

void _lampSetColor(String newColor) {
  _lampColor = newColor;
}

void _lampPrintState(String action) {
  print(
    '$action -> включена: $_lampIsOn, яркость: $_lampBrightness, цвет: $_lampColor',
  );
}

void task1_3() {
  print('=== Задание 1.3 ===');
  _lampPrintState('Начальное состояние');
  _lampTurnOn();
  _lampPrintState('Включить');
  _lampSetBrightness(70);
  _lampPrintState('Установить яркость 70');
  _lampSetColor('жёлтый');
  _lampPrintState('Сменить цвет на «жёлтый»');
  _lampTurnOff();
  _lampPrintState('Выключить');
  _lampSetBrightness(40);
  _lampPrintState('Установить яркость 40');
  _lampTurnOn();
  _lampPrintState('Включить');
}

int _coffeeWaterMl = 500;
int _coffeeBeansGrams = 100;
int _coffeeCupsMade = 0;

const int _espressoWaterMl = 40;
const int _espressoBeansGrams = 8;

void _addCoffeeWater(int ml) {
  if (ml <= 0) {
    print('Количество воды должно быть положительным.');
    return;
  }
  _coffeeWaterMl += ml;
}

void _addCoffeeBeans(int grams) {
  if (grams <= 0) {
    print('Количество зёрен должно быть положительным.');
    return;
  }
  _coffeeBeansGrams += grams;
}

void _makeCoffeeEspresso() {
  if (_coffeeWaterMl < _espressoWaterMl ||
      _coffeeBeansGrams < _espressoBeansGrams) {
    print('Недостаточно ресурсов для приготовления эспрессо.');
    return;
  }
  _coffeeWaterMl -= _espressoWaterMl;
  _coffeeBeansGrams -= _espressoBeansGrams;
  _coffeeCupsMade += 1;
  print(
    'Эспрессо готов. Вода: $_coffeeWaterMl мл, зёрна: $_coffeeBeansGrams г, чашек: $_coffeeCupsMade.',
  );
}

void _showCoffeeStatus() {
  print(
    'Состояние: вода $_coffeeWaterMl мл, зёрна $_coffeeBeansGrams г, чашек: $_coffeeCupsMade.',
  );
}

void task1_4() {
  print('=== Задание 1.4 ===');
  _makeCoffeeEspresso();
  _showCoffeeStatus();
  _addCoffeeWater(100);
  _addCoffeeBeans(20);
  _makeCoffeeEspresso();
}

Map<String, int> _createCoffeeMachineMap({
  required int water,
  required int beans,
  int cups = 0,
}) {
  return {
    'water': water,
    'beans': beans,
    'cups': cups,
  };
}

void _addMapWater(Map<String, int> machine, int ml) {
  if (ml <= 0) {
    print('Количество воды должно быть положительным.');
    return;
  }
  machine['water'] = (machine['water'] ?? 0) + ml;
}

void _addMapBeans(Map<String, int> machine, int grams) {
  if (grams <= 0) {
    print('Количество зёрен должно быть положительным.');
    return;
  }
  machine['beans'] = (machine['beans'] ?? 0) + grams;
}

void _makeMapEspresso(Map<String, int> machine, String name) {
  final currentWater = machine['water'] ?? 0;
  final currentBeans = machine['beans'] ?? 0;

  if (currentWater < _espressoWaterMl || currentBeans < _espressoBeansGrams) {
    print('[$name] Недостаточно ресурсов для приготовления эспрессо.');
    return;
  }

  machine['water'] = currentWater - _espressoWaterMl;
  machine['beans'] = currentBeans - _espressoBeansGrams;
  machine['cups'] = (machine['cups'] ?? 0) + 1;

  print(
    '[$name] Эспрессо готов. Вода: ${machine['water']} мл, '
    'зёрна: ${machine['beans']} г, чашек: ${machine['cups']}.',
  );
}

void _showMapStatus(Map<String, int> machine, String name) {
  print(
    '[$name] Вода: ${machine['water']} мл, '
    'зёрна: ${machine['beans']} г, чашек: ${machine['cups']}.',
  );
}

void task1_5() {
  print('=== Задание 1.5 ===');
  final machineA = _createCoffeeMachineMap(water: 500, beans: 100);
  final machineB = _createCoffeeMachineMap(water: 30, beans: 50);

  _makeMapEspresso(machineA, 'Машина A');
  _makeMapEspresso(machineB, 'Машина B');
  _addMapWater(machineB, 50);
  _makeMapEspresso(machineB, 'Машина B');
  _showMapStatus(machineA, 'Машина A');
  _showMapStatus(machineB, 'Машина B');
}

void task1_6() {
  final nouns = [
    'библиотека',
    'книга',
    'название',
    'автор',
    'год издания',
    'читатель',
    'читательский билет',
    'ФИО',
    'полка',
    'библиотекарь',
    'учёт',
  ];

  final validObjects = ['Книга', 'Читатель', 'Библиотекарь'];
  final rejectedCandidates = [
    'название',
    'автор',
    'год издания',
    'читательский билет',
    'ФИО',
    'учёт',
  ];

  final books = [
    {
      'title': 'Алгоритмы: вводный курс',
      'author': 'Томас Кормен',
      'year': 2013,
      'isIssued': false,
      'readerId': null,
    },
  ];

  final readers = [
    {
      'readerId': 'RB-1042',
      'fullName': 'Иванов Иван Иванович',
      'borrowedCount': 2,
      'maxBooks': 5,
    },
  ];

  final librarians = [
    {
      'fullName': 'Смирнова Елена Сергеевна',
      'employeeId': 'EMP-018',
      'issuesCount': 12,
    },
  ];

  print('=== Задание 1.6 ===');
  print('Существительные: $nouns');
  print('Объекты: $validObjects');
  print('Отвергнуто: $rejectedCandidates');
  print('Книги: $books');
  print('Читатели: $readers');
  print('Библиотекари: $librarians');
}

void task1_7() {
  final buyerProductModel = {
    'name': 'Беспроводные наушники',
    'price': 4990.0,
    'rating': 4.8,
    'inStock': true,
  };

  final warehouseProductModel = {
    'sku': 'SKU-9042',
    'stockQuantity': 35,
    'weightKg': 0.42,
    'shelfCode': 'A-12-03',
  };

  final accountingProductModel = {
    'sku': 'SKU-9042',
    'costPrice': 2600.0,
    'salePrice': 4990.0,
    'vatPercent': 20,
  };

  print('=== Задание 1.7 ===');
  print('Покупатель: $buyerProductModel');
  print('Склад: $warehouseProductModel');
  print('Бухгалтерия: $accountingProductModel');
}

bool _awayMode = false;
bool _lightOn = true;
int _lightBrightness = 80;
double _targetTemperature = 22.5;
bool _ecoMode = false;
bool _doorClosed = true;
bool _doorLocked = false;
bool _motionDetected = false;

bool _checkMotion() {
  return _motionDetected;
}

void _turnOffLights() {
  _lightOn = false;
  _lightBrightness = 0;
  print('Освещение: свет выключен.');
}

void _enableThermostatEcoMode(double newTarget) {
  _ecoMode = true;
  _targetTemperature = newTarget;
  print('Термостат: включён эко-режим, цель $_targetTemperature°C.');
}

void _lockDoor() {
  if (!_doorClosed) {
    print('Дверной замок: дверь не закрыта, блокировка не выполнена.');
    return;
  }
  _doorLocked = true;
  print('Дверной замок: замок закрыт.');
}

void _runLeavingHomeScenario() {
  print('1. Пульт: запуск сценария «Я ушёл из дома».');
  _awayMode = true;

  print('2. Пульт: запрос датчику движения.');
  final hasMotion = _checkMotion();

  print('3. Датчик движения: движение обнаружено = $hasMotion.');
  if (hasMotion) {
    print('Сценарий приостановлен: в помещении кто-то есть.');
    return;
  }

  print('4. Пульт: команда выключить свет.');
  _turnOffLights();

  print('5. Пульт: перевод термостата в эко-режим.');
  _enableThermostatEcoMode(18.0);

  print('6. Пульт: команда закрыть дверной замок.');
  _lockDoor();
  print('Итог: режим «Ушёл» = $_awayMode, замок закрыт = $_doorLocked.');
}

void task1_8() {
  print('=== Задание 1.8 ===');
  _runLeavingHomeScenario();
}