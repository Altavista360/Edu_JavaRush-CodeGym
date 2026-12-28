## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Записка для догситтера 🐕
## Ссылка: https://javarush.com/tasks/ru.javarush.python2026.level01.task04

### CodeGym
## Task: A note for the dog sitter 🐕
## Link: https://codegym.cc/tasks/en.codegym.python2026.level01.task04

### JavaRush
## Условие:
# Вы уезжаете на выходные, и соседка присмотрит за вашим псом Бубликом. Программа печатает для неё записку, но кличка вписана в каждую строку, а соседка выручает и с чужими собаками.
# Заведите переменную dog со значением "Бублик" и выведите её во всех трёх строках вместо вписанной клички. Текст записки не должен измениться.
# Пример вывода:
# Кличка: Бублик
# Бублик гуляет утром и вечером
# Спокойной ночи, Бублик

### CodeGym
## Condition:
# You're going away for the weekend, and your neighbor will look after your dog Bagel. The program prints a note for her, but the dog's name is written into every line, and your neighbor helps out with other people's dogs too.
# Create a variable dog with the value "Bagel" and display it in all three lines instead of the written-in name. The text of the note must not change.
# Example output:
# Name: Bagel
# Bagel goes for walks in the morning and evening
# Good night, Bagel

### JavaRush
## Требования:
# • В программе должна быть переменная dog, которой присвоена строка "Бублик". Присваивание должно стоять до первого вызова print().
# • Текст "Бублик" должен встречаться в коде только один раз — в присваивании переменной dog.
# • Во всех трёх вызовах print() кличка должна выводиться через переменную dog, а не текстом в кавычках.
# • Программа должна выводить три строки из примера в том же порядке: «Кличка: Бублик», «Бублик гуляет утром и вечером», «Спокойной ночи, Бублик».

### CodeGym
## Requirements:
# • The program must have a variable dog that is assigned the string "Bagel". The assignment must come before the first print() call.
# • The text "Bagel" must appear in the code only once, in the assignment to the dog variable.
# • In all three print() calls, the name must be displayed via the dog variable, not as text in quotes.
# • The program must display the three lines from the example in the same order: "Name: Bagel", "Bagel goes for walks in the morning and evening", "Good night, Bagel".

### JavaRush
## Черновик:
# # Кличку записываем один раз: для другой собаки поменяем только эту строку
#
#
# # Первая строка записки: подпись и кличка
# print("Кличка: Бублик")
#
# # Вторая строка записки: когда гулять
# print("Бублик гуляет утром и вечером")
#
# # Последняя строка записки: пожелание на ночь
# print("Спокойной ночи, Бублик")

### CodeGym
## Draft:
# # Write the dog's name once: for another dog, we'll change only this line
#
#
# # First line of the note: the label and the name
# print("Name: Bagel")
#
# # Second line of the note: when to walk
# print("Bagel goes for walks in the morning and evening")
#
# # Last line of the note: a good-night wish
# print("Good night, Bagel")

### JavaRush
# Кличку записываем один раз: для другой собаки поменяем только эту строку
dog = "Бублик"

# Первая строка записки: подпись и кличка
print("Кличка: Бублик", dog)

# Вторая строка записки: когда гулять
print(dog, "Бублик гуляет утром и вечером")

# Последняя строка записки: пожелание на ночь
print("Спокойной ночи, Бублик", dog)

### CodeGym
# # Write the dog's name once: for another dog, we'll change only this line
#
#
# # First line of the note: the label and the name
# print("Name: Bagel")
#
# # Second line of the note: when to walk
# print("Bagel goes for walks in the morning and evening")
#
# # Last line of the note: a good-night wish
# print("Good night, Bagel")

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# # Кличку записываем один раз: для другой собаки поменяем только эту строку
# dog = "Бублик"
#
# # Первая строка записки: подпись и кличка из переменной.
# # Имя переменной пишем без кавычек, иначе на экран попадёт слово dog
# print("Кличка:", dog)
#
# # Переменная может стоять первой: print() поставит пробел между значениями
# print(dog, "гуляет утром и вечером")
#
# # Последняя строка записки: снова берём кличку из переменной
# print("Спокойной ночи,", dog)

### CodeGym
## Correct solution:
## Author: CodeGym's team
# # Write the dog's name once: for another dog, we'll change only this line
# dog = "Bagel"
#
# # First line of the note: the label and the name from the variable.
# # Write the variable name without quotes, otherwise the word dog will appear on the screen
# print("Name:", dog)
#
# # The variable can come first: print() will put a space between the values
# print(dog, "goes for walks in the morning and evening")
#
# # Last line of the note: again, take the name from the variable
# print("Good night,", dog)