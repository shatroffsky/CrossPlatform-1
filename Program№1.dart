import 'dart:io';

// Функція для розрахунку енергії, яку поглинає система захисту під час стрибка.
// Використовуємо спрощену формулу: E = (Поточна напруга - Номінальна напруга) * Струм * Час
double calculateAbsorbedEnergy(double currentVoltage, double nominalVoltage, double durationSeconds) {
  if (currentVoltage <= nominalVoltage) return 0.0;
  
  double excessVoltage = currentVoltage - nominalVoltage;
  double assumedCurrent = 16.0; // Припустимо, що в мережі струм 16 Ампер
  
  return excessVoltage * assumedCurrent * durationSeconds;
}

void main() {
  print('=== Система захисту від перенапруг (Варіант 28) ===');
  
  // Базові змінні
  double nominalVoltage = 220.0;
  double maxSafeVoltage = 250.0; // Максимально допустима напруга
  double totalAbsorbedEnergy = 0.0;

  print('Введіть кількість тестових зчитувань напруги:');
  // Введення з клавіатури
  String? input = stdin.readLineSync();
  int readingsCount = int.tryParse(input ?? '0') ?? 0;

  if (readingsCount <= 0) {
    print('Помилка: кількість зчитувань має бути більшою за 0.');
    return;
  }

  // Цикл для багаторазового введення даних
  for (int i = 1; i <= readingsCount; i++) {
    print('\n--- Зчитування $i ---');
    print('Введіть поточну напругу в мережі (у Вольтах):');
    
    double currentVoltage = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;

    // Структури керування (умови) для реакції на різні показники
    if (currentVoltage >= 300) {
      print('КРИТИЧНА ПЕРЕНАПРУГА ($currentVoltage В)! Реле миттєво відключає живлення!');
      break; // Екстрений вихід з циклу
    } else if (currentVoltage > maxSafeVoltage) {
      print('Увага! Перенапруга ($currentVoltage В). Активовано обмежувач.');
      print('Введіть тривалість стрибка (в секундах):');
      
      double duration = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;
      
      // Виклик нашої функції
      double energy = calculateAbsorbedEnergy(currentVoltage, nominalVoltage, duration);
      totalAbsorbedEnergy += energy;
      
      print('Система захисту поглинула ${energy.toStringAsFixed(2)} Джоулів енергії.');
    } else if (currentVoltage < 190) {
      print('Попередження: Знижена напруга ($currentVoltage В).');
    } else {
      print('Напруга в нормі ($currentVoltage В). Система працює стабільно.');
    }
  }

  // Підсумковий вивід
  print('\n=== Звіт роботи системи ===');
  print('Загальна поглинута енергія за сеанс: ${totalAbsorbedEnergy.toStringAsFixed(2)} Джоулів.');
  print('Моніторинг завершено.');
}