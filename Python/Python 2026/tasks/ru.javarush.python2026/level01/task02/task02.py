## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Приглашение на вечеринку 🎉
## Ссылка: https://javarush.com/tasks/ru.javarush.python2026.level01.task02

### CodeGym
## Task: Party invitation 🎉
## Link: https://codegym.cc/tasks/en.codegym.python2026.level01.task02

### JavaRush
## Условие:
# Вы печатаете приглашения на новогоднюю вечеринку для друзей. Заголовок уже готов, осталось добавить дату.
# Допишите вторую строку программы: выведите дату 30.12.2026 одним вызовом print(). День, месяц и год передайте тремя числами через запятую, без кавычек. Точки между ними должна поставить настройка sep.
# Пример вывода:
# Вечеринка 🎉
# 30.12.2026

### CodeGym
## Condition:
# You're printing invitations to a New Year's Eve party for your friends. The heading is ready, all that's left is to add the date.
# Finish the second line of the program: display the date 30.12.2026 with a single print() call. Pass the day, month, and year as three numbers separated by commas, without quotes. The dots between them must be added by the sep setting.
# Example output:
# Party 🎉
# 30.12.2026

### JavaRush
## Требования:
# • Программа должна первой строкой выводить «Вечеринка 🎉». Команда, которая печатает заголовок, уже есть в шаблоне и остаётся на месте.
# • Дата должна выводиться одним вызовом print(). В этот вызов через запятую передаются три значения: 30, 12 и 2026, именно в таком порядке.
# • Значения 30, 12 и 2026 должны быть записаны как числа, без кавычек.
# • Точки между числами должна ставить настройка sep этого вызова print(). В самих значениях точек быть не должно.
# • Программа должна выводить две строки: «Вечеринка 🎉» и «30.12.2026».

### CodeGym
## Requirements:
# • The program must display "Party 🎉" as the first line. The command that prints the heading is already in the template and stays where it is.
# • The date must be displayed with a single print() call. Three values are passed to this call, separated by commas: 30, 12, and 2026, in exactly this order.
# • The values 30, 12, and 2026 must be written as numbers, without quotes.
# • The dots between the numbers must be added by the sep setting of this print() call. The values themselves must not contain dots.
# • The program must display two lines: "Party 🎉" and "30.12.2026".

### JavaRush
## Черновик:
# # Заголовок приглашения
# print("Вечеринка 🎉")
#
# # Дата: день, месяц и год — три числа в одном print()
# ...

### CodeGym
## Draft:
# # Invitation heading
# print("Party 🎉")
#
# # Date: day, month, and year are three numbers in one print()
# ...

### JavaRush
# Заголовок приглашения
print("Вечеринка 🎉")

# Дата: день, месяц и год — три числа в одном print()
print(30, 12, 2026, sep=".")

### CodeGym
# # Invitation heading
# print("Party 🎉")
#
# # Date: day, month, and year are three numbers in one print()
# print(30, 12, 2026, sep=".")

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# # Заголовок приглашения
# print("Вечеринка 🎉")
#
# # Дата: день, месяц и год — три числа через запятую,
# # а sep заменяет пробел между ними на точку
# print(30, 12, 2026, sep=".")

### CodeGym
## Correct solution:
## Author: CodeGym's team
# # Invitation heading
# print("Party 🎉")
#
# # Date: day, month, and year are three numbers separated by commas,
# # and sep replaces the space between them with a dot
# print(30, 12, 2026, sep=".")