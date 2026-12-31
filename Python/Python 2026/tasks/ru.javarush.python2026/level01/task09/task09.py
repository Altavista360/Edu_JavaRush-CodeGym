## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Меню у кофейни ☕
## Ссылка: https://javarush.com/tasks/ru.javarush.python2026.level01.task09

### CodeGym
## Task: The coffee shop menu ☕
## Link: https://codegym.cc/tasks/en.codegym.python2026.level01.task09

### JavaRush
## Условие:
# Знакомый бариста вечером поправил цены в программе, которая печатает меню. Утром она перестала запускаться, а первые гости уже стоят у двери.
# Найдите и исправьте ошибки записи в шаблоне, чтобы программа снова печатала меню. Ошибка может быть не одна.
# Пример вывода:
# Меню на сегодня
# Эспрессо — 2
# Капучино — 4
# Раф — 4
# Хорошего дня!

### CodeGym
## Condition:
# A barista you know updated the prices in the program that prints the menu last night. In the morning it stopped running, and the first customers are already waiting at the door.
# Find and fix the syntax errors in the template so that the program prints the menu again. There may be more than one error.
# Example output:
# Today's menu
# Espresso — 2
# Cappuccino — 4
# Latte — 4
# Have a nice day!

### JavaRush
## Требования:
# • В файле программы осталась строка с командой вывода «ПОДЪЁМ!!!», но Python её не выполняет.
# • Программа первой строкой выводит «Доброе утро ☀️».
# • Программа второй строкой выводит «Кофе готов ☕».
# • Программа выводит только эти две строки. Текста «ПОДЪЁМ!!!» на экране нет.

### CodeGym
## Requirements:
# • The program has no syntax errors: Python can read and execute it, and no SyntaxError occurs.
# • The program displays the line "Today's menu" first and the line "Have a nice day!" last.
# • Between the heading and the farewell, the program displays three lines in this order: "Espresso — 2", "Cappuccino — 4", "Latte — 4".
# • The program has five print() commands, one for each line of the menu. None of them is deleted or disabled with a comment.

### JavaRush
## Черновик:
# # Будильник, субботняя версия
#
# # Приветствие идёт первым, чтобы утро началось по-доброму
# print("Доброе утро ☀️")
# # Громкий сигнал: в субботу его не должно быть на экране, но строку не стираем
# print("ПОДЪЁМ!!!")
# # Кофеварка включается сама, программа сообщает, что кофе готов
# print("Кофе готов ☕")

### CodeGym
## Draft:
# # The menu for the board at the coffee shop entrance: the barista copies it in chalk.
# # Each line of the menu is printed by its own print() command.
#
# # Board heading
# print("Today's menu")
#
# # Drinks with prices
# print("Espresso — 2")
# print("Cappuccino — 4)
# print("Latte — 4"
#
# # Saying goodbye to the customer
# print("Have a nice day!")

### JavaRush
# Меню для доски у входа в кофейню: бариста переписывает его мелом.
# Каждая строка меню печатается своей командой print().

# Заголовок доски
print("Меню на сегодня")

# Напитки с ценами
print("Эспрессо — 2")
print("Капучино — 4")
print("Раф — 4")

# Прощание с гостем
print("Хорошего дня!")

### CodeGym
# # The menu for the board at the coffee shop entrance: the barista copies it in chalk.
# # Each line of the menu is printed by its own print() command.
#
# # Board heading
# print("Today's menu")
#
# # Drinks with prices
# print("Espresso — 2")
# print("Cappuccino — 4")
# print("Latte — 4")
#
# # Saying goodbye to the customer
# print("Have a nice day!")

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# # Будильник, субботняя версия
#
# # Приветствие идёт первым, чтобы утро началось по-доброму
# print("Доброе утро ☀️")
# # Громкий сигнал: в субботу он не нужен. Строку отключили знаком # и не стёрли,
# # чтобы в понедельник вернуть её, просто убрав # вместе с пробелом
# # print("ПОДЪЁМ!!!")
# # Кофеварка включается сама, программа сообщает, что кофе готов
# print("Кофе готов ☕")

### CodeGym
## Correct solution:
## Author: CodeGym's team
# # The menu for the board at the coffee shop entrance: the barista copies it in chalk.
# # Each line of the menu is printed by its own print() command.
#
# # Board heading
# print("Today's menu")
#
# # Drinks with prices
# print("Espresso — 2")
# # The closing quote was missing here. Python couldn't tell where the text ended
# # and reported: unterminated string literal, that is, "text in quotes that was never closed"
# print("Cappuccino — 4")
# # The closing parenthesis was missing here. This message appeared only after
# # the first error was fixed: Python stops at the first error it finds
# print("Latte — 4")
#
# # Saying goodbye to the customer
# print("Have a nice day!")