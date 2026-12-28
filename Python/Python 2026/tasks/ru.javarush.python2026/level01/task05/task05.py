## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Термостат помнит прошлое 🌡️
## Ссылка: https://javarush.com/tasks/ru.javarush.python2026.level01.task05

### CodeGym
## Task: The thermostat remembers the past 🌡️
## Link: https://codegym.cc/tasks/en.codegym.python2026.level01.task05

### JavaRush
## Условие:
# Умный термостат перед сменой температуры запоминает прежнюю, чтобы показать, что изменилось.
# В программе уже есть переменная temperature со значением 21. Запомните в переменной previous то, что лежит в temperature. Затем положите в temperature число 24. Выведите previous после слова «Было:», а temperature — после слова «Стало:».
# Пример вывода:
# Было: 21
# Стало: 24

### CodeGym
## Condition:
# Before changing the temperature, a smart thermostat remembers the previous one so it can show what has changed.
# The program already has a variable temperature with the value 21. Store whatever is in temperature in the variable previous. Then put the number 24 into temperature. Display previous after the word "Before:" and temperature after the word "After:".
# Example output:
# Before: 21
# After: 24

### JavaRush
## Требования:
# • В программе должна быть переменная `previous`. Её значение берётся из переменной `temperature`, а не записывается числом 21 вручную. Если в первой строке вместо 21 окажется 19, программа без других правок выведет «Было: 19».
# • Значение в `previous` должно попасть раньше, чем в `temperature` окажется новое число.
# • В переменную `temperature` должно быть записано число 24.
# • Программа должна вывести две строки: «Было: 21», затем «Стало: 24». Числа в выводе берутся из переменных `previous` и `temperature`.

### CodeGym
## Requirements:
# • The program must have a variable `previous`. Its value is taken from the `temperature` variable, not written as the number 21 by hand. If the first line has 19 instead of 21, the program will display "Before: 19" without any other changes.
# • The value must get into `previous` before the new number ends up in `temperature`.
# • The number 24 must be stored in the `temperature` variable.
# • The program must display two lines: "Before: 21", then "After: 24". The numbers in the output are taken from the `previous` and `temperature` variables.

### JavaRush
## Черновик:
# # Текущая температура, которую показывает термостат
# temperature = 21
#
# # Запоминаем прежнюю температуру в переменной previous
# ...
#
# # Ставим новую температуру — 24 градуса
# ...
#
# # Выводим, какая температура была и какая стала
# ...

### CodeGym
## Draft:
# # The current temperature shown by the thermostat
# temperature = 21
#
# # Remember the previous temperature in the previous variable
# ...
#
# # Set the new temperature: 24 degrees
# ...
#
# # Display what the temperature was and what it is now
# ...

### JavaRush
# Текущая температура, которую показывает термостат
temperature = 21

# Запоминаем прежнюю температуру в переменной previous
previous = temperature

# Ставим новую температуру — 24 градуса
temperature = 24

# Выводим, какая температура была и какая стала
print("Было:", previous)
print("Стало:", temperature)

### CodeGym
# # The current temperature shown by the thermostat
# temperature = 21
#
# # Remember the previous temperature in the previous variable
# ...
#
# # Set the new temperature: 24 degrees
# ...
#
# # Display what the temperature was and what it is now
# ...

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# # Текущая температура, которую показывает термостат
# temperature = 21
#
# # Запоминаем прежнюю температуру в переменной previous.
# # Присваивание копирует то, что лежит в temperature прямо сейчас, то есть 21
# previous = temperature
#
# # Ставим новую температуру. previous это не задевает: там по-прежнему 21
# temperature = 24
#
# # Выводим, какая температура была и какая стала.
# # print() ставит пробел между подписью и значением переменной
# print("Было:", previous)
# print("Стало:", temperature)

### CodeGym
## Correct solution:
## Author: CodeGym's team
# # The current temperature shown by the thermostat
# temperature = 21
#
# # Remember the previous temperature in the previous variable.
# # Assignment copies whatever is in temperature right now, that is, 21
# previous = temperature
#
# # Set the new temperature. This doesn't affect previous: it still holds 21
# temperature = 24
#
# # Display what the temperature was and what it is now.
# # print() puts a space between the label and the variable's value
# print("Before:", previous)
# print("After:", temperature)