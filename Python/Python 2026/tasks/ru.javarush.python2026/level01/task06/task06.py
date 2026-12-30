## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Прогноз на завтра ☀️
## Ссылка: https://javarush.com/tasks/ru.javarush.python2026.level01.task06

### CodeGym
## Task: Tomorrow's forecast ☀️
## Link: https://codegym.cc/tasks/en.codegym.python2026.level01.task06

### JavaRush
## Условие:
# Вы делаете прогноз погоды для семейного чата. Город и число солнечных часов хранятся в переменных, поэтому завтра достаточно будет поменять только их.
# Создайте переменную city со строкой Валенсия и переменную sun_hours с целым числом 9. В шаблоне уже есть две команды print() с подписями — замените в них "?" на эти переменные.
# Пример вывода:
# 📍 Город: Валенсия
# 🌞 Солнечных часов: 9

### CodeGym
## Condition:
# You're making a weather forecast for the family chat. The city and the number of sunshine hours are stored in variables, so tomorrow you'll only need to change them.
# Create a variable city with the string Valencia and a variable sun_hours with the integer 9. The template already has two print() commands with labels: replace "?" in them with these variables.
# Example output:
# 📍 City: Valencia
# 🌞 Sunshine hours: 9

### JavaRush
## Требования:
# • В программе есть переменная city, в которой лежит строка "Валенсия".
# • В программе есть переменная sun_hours, в которой лежит целое число 9. Это число, а не строка в кавычках.
# • Название города и число солнечных часов программа выводит из переменных city и sun_hours. Повторять «Валенсия» и 9 текстом внутри print() нельзя.
# • Программа выводит ровно две строки: сначала «📍 Город: Валенсия», затем «🌞 Солнечных часов: 9».

### CodeGym
## Requirements:
# • The program has a variable city that holds the string "Valencia".
# • The program has a variable sun_hours that holds the integer 9. It is a number, not a string in quotes.
# • The program displays the city name and the number of sunshine hours from the city and sun_hours variables. Repeating "Valencia" and 9 as text inside print() is not allowed.
# • The program displays exactly two lines: first "📍 City: Valencia", then "🌞 Sunshine hours: 9".

### JavaRush
## Черновик:
# # Город — это текст, поэтому он в кавычках
#
# # Солнечные часы — число, с ним потом можно считать, поэтому кавычек нет
#
#
# # Выводим город с подписью
# print("📍 Город:", "?")
# # Выводим солнечные часы с подписью
# print("🌞 Солнечных часов:", "?")

### CodeGym
## Draft:
# # The city is text, so it goes in quotes
#
# # Sunshine hours are a number you can calculate with later, so no quotes
#
#
# # Display the city with a label
# print("📍 City:", "?")
# # Display the sunshine hours with a label
# print("🌞 Sunshine hours:", "?")

### JavaRush
# Город — это текст, поэтому он в кавычках
city = "Валенсия"
# Солнечные часы — число, с ним потом можно считать, поэтому кавычек нет
sun_hours = 9

# Выводим город с подписью
print("📍 Город:", "?")
# Выводим солнечные часы с подписью
print("🌞 Солнечных часов:", "?")

### CodeGym
# # The city is text, so it goes in quotes
# city = "Valencia"
# # Sunshine hours are a number you can calculate with later, so no quotes
# sun_hours = 9
#
# # Display the city with a label
# print("📍 City:", city)
# # Display the sunshine hours with a label
# print("🌞 Sunshine hours:", sun_hours)

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# # Город — это текст, поэтому он в кавычках
# city = "Валенсия"
# # Солнечные часы — число, с ним потом можно считать, поэтому кавычек нет
# sun_hours = 9
#
# # Подпись и переменная через запятую: пробел между ними поставит сама print()
# print("📍 Город:", city)
# # Число печатается так же, как строка: через запятую после подписи
# print("🌞 Солнечных часов:", sun_hours)

### CodeGym
## Correct solution:
## Author: CodeGym's team
# # The city is text, so it goes in quotes
# city = "Valencia"
# # Sunshine hours are a number you can calculate with later, so no quotes
# sun_hours = 9
#
# # The label and the variable separated by a comma: print() itself puts a space between them
# print("📍 City:", city)
# # A number is printed the same way as a string: after the label, separated by a comma
# print("🌞 Sunshine hours:", sun_hours)