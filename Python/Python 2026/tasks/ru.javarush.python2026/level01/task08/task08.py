## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Субботний будильник ⏰
## Ссылка: https://javarush.com/tasks/ru.javarush.python2026.level01.task08

### CodeGym
## Task: Saturday alarm clock ⏰
## Link: https://codegym.cc/tasks/en.codegym.python2026.level01.task08

### JavaRush
## Условие:
# Вы написали себе программу-будильник. В будни её громкое «ПОДЪЁМ!!!» спасает от опозданий, но в субботу хочется проснуться спокойно, а будильник и в выходной кричит так же.
# Сделайте субботнюю версию программы: громкий сигнал на экран больше не выводится. Строку с ним не стирайте, потому что в понедельник её вернут. Приветствие и сообщение о кофе остаются на месте.
# Вывод программы:
# Доброе утро ☀️
# Кофе готов ☕

### CodeGym
## Condition:
# You wrote yourself an alarm clock program. On weekdays its loud "WAKE UP!!!" saves you from being late, but on Saturday you want to wake up peacefully, and the alarm shouts just the same on the weekend.
# Make a Saturday version of the program: the loud signal is no longer displayed on the screen. Don't erase the line with it, because it will be brought back on Monday. The greeting and the coffee message stay in place.
# Program output:
# Good morning ☀️
# Coffee is ready ☕

### JavaRush
## Требования:
# • В файле программы осталась строка с командой вывода «ПОДЪЁМ!!!», но Python её не выполняет.
# • Программа первой строкой выводит «Доброе утро ☀️».
# • Программа второй строкой выводит «Кофе готов ☕».
# • Программа выводит только эти две строки. Текста «ПОДЪЁМ!!!» на экране нет.

### CodeGym
## Requirements:
# • The program file still contains the line with the command that displays "WAKE UP!!!", but Python doesn't execute it.
# • The program displays "Good morning ☀️" as the first line.
# • The program displays "Coffee is ready ☕" as the second line.
# • The program displays only these two lines. The text "WAKE UP!!!" does not appear on the screen.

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
# # Alarm clock, Saturday version
#
# # The greeting comes first so the morning starts on a kind note
# print("Good morning ☀️")
# # The loud signal: on Saturday it must not appear on the screen, but don't erase the line
# print("WAKE UP!!!")
# # The coffee maker turns on by itself, and the program reports that the coffee is ready
# print("Coffee is ready ☕")

### JavaRush
# Будильник, субботняя версия

# Приветствие идёт первым, чтобы утро началось по-доброму
print("Доброе утро ☀️")
# Громкий сигнал: в субботу его не должно быть на экране, но строку не стираем
# print("ПОДЪЁМ!!!")
# Кофеварка включается сама, программа сообщает, что кофе готов
print("Кофе готов ☕")

### CodeGym
# # Alarm clock, Saturday version
#
# # The greeting comes first so the morning starts on a kind note
# print("Good morning ☀️")
# # The loud signal: on Saturday it must not appear on the screen, but don't erase the line
# # print("WAKE UP!!!")
# # The coffee maker turns on by itself, and the program reports that the coffee is ready
# print("Coffee is ready ☕")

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
# # Alarm clock, Saturday version
#
# # The greeting comes first so the morning starts on a kind note
# print("Good morning ☀️")
# # The loud signal isn't needed on Saturday. The line was disabled with the # sign, not erased,
# # so that on Monday it can be brought back by simply removing the # along with the space
# # print("WAKE UP!!!")
# # The coffee maker turns on by itself, and the program reports that the coffee is ready
# print("Coffee is ready ☕")