## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Работа с `crontab` для регулярных задач
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level03.task21

### CodeGym
## Task: Working with `crontab` for scheduled tasks
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level03.task21

### JavaRush
## Условие:
# Создайте задачу с помощью `crontab`, которая записывает текущую дату и время в файл `~/task1.log` каждые 2 минуты. Файл должен обновляться каждые 2 минуты.

### JavaRush
## Требования:
# • Необходимо воспользоваться командой `crontab` для создания новой задачи.
# • Задача должна выполняться каждые 2 минуты.
# • Выполняемая задача должна записывать текущую дату и время в файл `~/task1.log`.
# • Файл `~/task1.log` должен обновляться (перезаписываться) каждые 2 минуты с новой информацией.
# • Текущие дата и время должны быть записаны с использованием команды `date`.

### JavaRush
## Черновик:
# # Добавление задачи в crontab для записи текущей даты и времени в файл ~/task1.log каждые 2 минуты
# ??? | crontab -

### JavaRush
# Добавление задачи в crontab для записи текущей даты и времени в файл ~/task1.log каждые 2 минуты
(crontab -l 2>/dev/null; echo "*/2 * * * * date > ~/task1.log") | crontab -

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# # Добавление задачи в crontab для записи текущей даты и времени в файл ~/task1.log каждые 2 минуты
# (crontab -l 2>/dev/null; echo "*/2 * * * * date > ~/task1.log") | crontab -