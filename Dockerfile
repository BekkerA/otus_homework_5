# Запуск контейнера:
# docker build -t otus_homework_5 .
# docker run -d -p 8000:8000 --name my-fastapi-app otus_homework_5
# проверка работы через вызов http://localhost:8000/ping/ ожидаемый результат {"message":"pong"}

FROM python:3.11-slim

WORKDIR /app

# Установка зависимостей
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копирование всех модулей приложения
COPY . .

# Объявление порта, который будет использоваться
EXPOSE 8000

# Запуск веб-сервера uvicorn с параметрами host 0.0.0.0 и port 8000
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
