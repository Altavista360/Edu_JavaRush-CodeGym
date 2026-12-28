## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Обратный отсчёт ⏳
## Ссылка: https://javarush.com/tasks/ru.javarush.python2026.level01.task03

### CodeGym
## Task: Countdown ⏳
## Link: https://codegym.cc/tasks/en.codegym.python2026.level01.task03

### JavaRush
## Условие:
# Вы запускаете праздничный фейерверк и выводите обратный отсчёт на табло. Сейчас каждая секунда печатается на отдельной строке, а на табло весь отсчёт должен поместиться в одну строку.
# В программе уже есть четыре print(): 3, 2, 1 и 🎆. Допишите у первых трёх настройку end, чтобы отсчёт шёл в одну строку через пробел. Сами вызовы print() оставьте отдельными.
# Пример вывода:
# 3 2 1 🎆

### CodeGym
## Condition:
# You're launching holiday fireworks and showing the countdown on a scoreboard. Right now each second is printed on a separate line, but on the scoreboard the whole countdown has to fit on one line.
# The program already has four print() calls: 3, 2, 1, and 🎆. Add the end setting to the first three so that the countdown goes on one line, separated by spaces. Keep the print() calls themselves separate.
# Example output:
# 3 2 1 🎆

### JavaRush
## Требования:
# • В программе четыре отдельных вызова print(), они печатают 3, 2, 1 и 🎆 в этом порядке.
# • У первых трёх print() задана настройка end. Вместо перехода на новую строку она ставит пробел, поэтому следующий print() продолжает ту же строку.
# • Программа выводит одну строку «3 2 1 🎆». Между соседними частями стоит ровно один пробел, перед 🎆 тоже.

### CodeGym
## Requirements:
# • The program has four separate print() calls that print 3, 2, 1, and 🎆 in this order.
# • The first three print() calls have the end setting. Instead of moving to a new line, it adds a space, so the next print() continues the same line.
# • The program displays one line, "3 2 1 🎆". There is exactly one space between neighboring parts, including before 🎆.

### JavaRush
## Черновик:
# # Секунда 3: следующий вывод должен продолжить эту же строку через пробел
# print(3)
# # Секунда 2: строка продолжается
# print(2)
# # Секунда 1: строка продолжается
# print(1)
# # Последний print() без end: после фейерверка, как обычно, переход на новую строку
# print("🎆")

### CodeGym
## Draft:
# # Second 3: the next output must continue this same line after a space
# print(3)
# # Second 2: the line continues
# print(2)
# # Second 1: the line continues
# print(1)
# # The last print() has no end: after the fireworks, it moves to a new line as usual
# print("🎆")

### JavaRush
# Секунда 3: следующий вывод должен продолжить эту же строку через пробел
print(3, end=" ")
# Секунда 2: строка продолжается
print(2, end=" ")
# Секунда 1: строка продолжается
print(1, end=" ")
# Последний print() без end: после фейерверка, как обычно, переход на новую строку
print("🎆")

### CodeGym
# # Second 3: the next output must continue this same line after a space
# print(3, end=" ")
# # Secon, end=" "d 2: the line continues
# print(2, end=" ")
# # Second 1: the line continues
# print(1, end=" ")
# # The last print() has no end: after the fireworks, it moves to a new line as usual
# print("🎆")

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# # end=" " ставит пробел вместо перехода на новую строку,
# # поэтому следующий print() продолжает ту же строку
# print(3, end=" ")
# print(2, end=" ")
# print(1, end=" ")
# # Последний print() без end: после фейерверка, как обычно, переход на новую строку
# print("🎆")

### CodeGym
## Correct solution:
## Author: CodeGym's team
##  end=" " adds a space instead of moving to a new line,
# # so the next print() continues the same line
# print(3, end=" ")
# print(2, end=" ")
# print(1, end=" ")
# # The last print() has no end: after the fireworks, it moves to a new line as usual
# print("🎆")