## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Подробная информация о состоянии SELinux
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task10

### CodeGym
## Task: Detailed information about SELinux status
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task10

### JavaRush
## Условие:
# Выполните команду, чтобы вывести подробную информацию о состоянии SELinux, включая статус (enabled/disabled), текущий режим и загруженную политику.
# Подсказка: Результат должен содержать строки о статусе SELinux, активном режиме и используемой политике.

### JavaRush
## Требования:
# • Задача должна использовать соответствующую команду для вывода подробной информации о состоянии SELinux.
# • Результат команды должен содержать информацию о том, включен SELinux (enabled) или отключен (disabled).
# • Результат команды должен отражать текущий режим SELinux (например, enforcing, permissive, disabled).
# • Результат команды должен содержать данные о загруженной политике SELinux.
# • Необходимо использовать стандартные команды Linux, предназначенные для работы с SELinux (например, `sestatus`).

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Команда для отображения информации о статусе, режиме и загруженной политике SELinux

### JavaRush
#!/bin/bash

# Команда для отображения информации о статусе, режиме и загруженной политике SELinux
sestatus

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Команда для отображения информации о статусе, режиме и загруженной политике SELinux
# sestatus