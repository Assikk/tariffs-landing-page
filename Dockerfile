# Используем базовый образ Node.js
FROM node:18-alpine

# Устанавливаем рабочую директорию внутри контейнера
WORKDIR /app

# Копируем package.json и package-lock.json
COPY package*.json ./

# Устанавливаем зависимости
RUN npm install

# Копируем остальные файлы проекта в рабочую директорию контейнера
COPY . .

# Собираем проект
RUN npm run build

# Запускаем проект
CMD ["npm", "run", "serve"]

# Определяем, что контейнер слушает порт 3000
EXPOSE 3000