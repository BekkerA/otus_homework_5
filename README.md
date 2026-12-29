# otus_homework_5
Домашнее задание 5 OTUS "Docker контейнер c веб-приложением"

Запуск контейнера:
docker build -t otus_homework_5 .
docker run -d -p 8000:8000 --name my-fastapi-app otus_homework_5
проверка работы через вызов http://localhost:8000/ping/ ожидаемый результат {"message":"pong"}


