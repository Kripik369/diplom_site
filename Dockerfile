FROM nginx:alpine

# Удаляем стандартный конфиг, чтобы он не конфликтовал с нашим
RUN rm /etc/nginx/conf.d/default.conf

# Копируем наш кастомный конфиг
COPY nginx.conf /etc/nginx/nginx.conf

# Копируем статические файлы в рабочую директорию образа
COPY html/ /usr/share/nginx/html/

# Порт уже объявлен в базовом образе (EXPOSE 80), но можно указать явно для ясности
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
