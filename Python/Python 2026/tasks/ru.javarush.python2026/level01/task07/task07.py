## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Штанга растёт 🏋️
## Ссылка: https://javarush.com/tasks/ru.javarush.python2026.level01.task07

### CodeGym
## Task: The barbell gets heavier 🏋️
## Link: https://codegym.cc/tasks/en.codegym.python2026.level01.task07

### JavaRush
## Условие:
# Вы ведёте дневник тренировок: на каждом подходе на штангу добавляется 5 кг, начиная с 40. А программа на всех трёх подходах печатает 40.
# Допишите программу: перед вторым и перед третьим подходом увеличьте вес в переменной weight на 5 кг, считая от её текущего значения. Строки с print() уже готовы.
# Программа должна вывести:
# Подход 1: 40
# Подход 2: 45
# Подход 3: 50

### CodeGym
## Condition:
# You keep a workout log: with each set, 5 kg is added to the barbell, starting from 40. But the program prints 40 for all three sets.
# Finish the program: before the second and before the third set, increase the weight in the weight variable by 5 kg, counting from its current value. The lines with print() are already done.
# The program must display:
# Set 1: 40
# Set 2: 45
# Set 3: 50

### JavaRush
## Требования:
# • До первого вывода в переменную weight должно быть записано целое число 40.
# • Между первым и вторым выводом, а также между вторым и третьим, значение переменной weight должно увеличиваться на 5 присваиванием. Новое значение вычисляется из текущего значения weight, а не записывается готовым числом.
# • Три вызова print() должны печатать подпись «Подход N:» и значение переменной weight как есть, без вычислений внутри print().
# • Программа должна вывести три строки: «Подход 1: 40», «Подход 2: 45», «Подход 3: 50».

### CodeGym
## Requirements:
# • Before the first output, the integer 40 must be stored in the weight variable.
# • Between the first and second output, and also between the second and third, the value of the weight variable must increase by 5 through assignment. The new value is calculated from the current value of weight, not written as a ready-made number.
# • The three print() calls must print the label "Set N:" and the value of the weight variable as is, with no calculations inside print().
# • The program must display three lines: "Set 1: 40", "Set 2: 45", "Set 3: 50".

### JavaRush
## Черновик:
# # Вес штанги на первом подходе, в кг
# weight = 40
# print("Подход 1:", weight)
#
# # Добавляем на штангу ещё 5 кг
#
# print("Подход 2:", weight)
#
# # Добавляем ещё 5 кг
#
# print("Подход 3:", weight)

### CodeGym
## Draft:
# # Barbell weight for the first set, in kg
# weight = 40
# print("Set 1:", weight)
#
# # Add another 5 kg to the barbell
#
# print("Set 2:", weight)
#
# # Add another 5 kg
#
# print("Set 3:", weight)

### JavaRush
# Вес штанги на первом подходе, в кг
weight = 40
print("Подход 1:", weight)

# Добавляем на штангу ещё 5 кг

print("Подход 2:", weight)

# Добавляем ещё 5 кг

print("Подход 3:", weight)

### CodeGym
# # Barbell weight for the first set, in kg
# weight = 40
# print("Set 1:", weight)
#
# # Add another 5 kg to the barbell
# weight = weight + 5
# print("Set 2:", weight)
#
# # Add another 5 kg
# weight = weight + 5
# print("Set 3:", weight)

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# # Вес штанги на первом подходе, в кг
# weight = 40
# print("Подход 1:", weight)
#
# # Добавляем на штангу ещё 5 кг.
# # Знак = значит «положи в»: Python сначала считает weight + 5 от текущих 40,
# # получает 45 и только потом кладёт результат обратно в weight
# weight = weight + 5
# print("Подход 2:", weight)
#
# # Добавляем ещё 5 кг: теперь считаем от 45, которые уже лежат в weight
# weight = weight + 5
# print("Подход 3:", weight)

### CodeGym
## Correct solution:
## Author: CodeGym's team
# # Barbell weight for the first set, in kg
# weight = 40
# print("Set 1:", weight)
#
# # Add another 5 kg to the barbell.
# # The = sign means "put into": Python first calculates weight + 5 from the current 40,
# # gets 45, and only then puts the result back into weight
# weight = weight + 5
# print("Set 2:", weight)
#
# # Add another 5 kg: now we count from the 45 already stored in weight
# weight = weight + 5
# print("Set 3:", weight)