# 🛍️ My Shop - Интернет-магазин на Java

## 📋 Описание проекта
Веб-приложение интернет-магазина, разработанное на Java с использованием Servlet API, JSP и MySQL.

## 🛠️ Технологии
- **Java 11+**
- **Jakarta Servlet API 6.0**
- **JSP / JSTL**
- **MySQL 8.0**
- **Maven**
- **Apache Tomcat 10.1+**
- **HTML/CSS**

## 📦 Функционал
- ✅ Регистрация и авторизация пользователей
- ✅ Просмотр каталога товаров (20+ товаров)
- ✅ Фильтрация по категориям (5 категорий)
- ✅ Детальная страница товара
- ✅ Добавление товаров в корзину
- ✅ Управление корзиной (изменение количества, удаление)
- ✅ Оформление заказа
- ✅ История заказов
- ✅ Адаптивный дизайн

## 🚀 Установка и запуск

### 1. Установка MySQL

# Установите MySQL 8.0+
# Зайдите в папку с init.sql
cd C:\Разработка IT продукта\2 семестр\Java\Project\my-shop\My-shop\database

# Выполните скрипт создания БД (замените путь и пароль)
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p < init.sql


## Запуск через командную строку

Перейдите в нужную директорию и выполните импорт SQL-файла:


cd /d "C:\Разработка IT продукта\2 семестр\Java\Project\my-shop\My-shop\database"
mysql -u root -p < init.sql


## 2. Настройка подключения к БД

Отредактируйте файл `src/main/java/com/shop/dao/DBConnection.java`:


private static final String USER = "root";     // Ваш пользователь
private static final String PASSWORD = "1234"; // Ваш пароль


## 3. Сборка проекта


cd "C:\Разработка IT продукта\2 семестр\Java\Project\my-shop\My-shop"
mvn clean package



## 4. Запуск в Tomcat

### Вариант A: Через IntelliJ IDEA (рекомендуется)

1. Откройте проект в IDEA: `File → Open →` выберите папку `My-shop`

2. Настройте сервер:
   - `Run → Edit Configurations → + → Tomcat Server → Local`
   - Вкладка `Deployment → + → Artifact → my-shop:war exploded`
   - `Application context: /my-shop`

3. Нажмите `Run` (зеленый треугольник)

### Вариант B: Через командную строку


# Скопируйте WAR файл в Tomcat
copy target\my-shop.war C:\tomcat\webapps\

# Запустите Tomcat
C:\tomcat\bin\startup.bat


### 5. Откройте в браузере

`http://localhost:8080/my-shop/products`


## 🔑 Тестовые данные

| Роль | Логин | Пароль |
|------|-------|--------|
| Пользователь | user | password123 |
| Администратор | admin | password123 |

## 📁 Структура проекта

```
My-shop/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── shop/
│       │           ├── beans/ # Entity классы (модели данных)
│       │           │   ├── Product.java # Товар
│       │           │   ├── User.java # Пользователь
│       │           │   ├── CartItem.java # Элемент корзины
│       │           │   ├── Order.java # Заказ
│       │           │   ├── OrderItem.java # Элемент заказа
│       │           │   └── Category.java # Категория товара
│       │           │
│       │           ├── dao/ # Data Access Objects
│       │           │   ├── DBConnection.java # Подключение к БД
│       │           │   ├── ProductDAO.java # Работа с товарами
│       │           │   ├── UserDAO.java # Работа с пользователями
│       │           │   ├── CartDAO.java # Работа с корзиной
│       │           │   ├── OrderDAO.java # Работа с заказами
│       │           │   └── CategoryDAO.java # Работа с категориями
│       │           │
│       │           ├── servlets/ # Контроллеры (обработка запросов)
│       │           │   ├── ProductServlet.java # Каталог товаров
│       │           │   ├── ProductDetailsServlet.java # Детали товара
│       │           │   ├── AuthServlet.java # Регистрация/Вход
│       │           │   ├── CartServlet.java # Корзина
│       │           │   └── OrderServlet.java # Заказы
│       │           │
│       │           ├── filter/ # Фильтры
│       │           │   └── EncodingFilter.java # Установка кодировки UTF-8
│       │           │
│       │           └── util/ # Утилиты
│       │               └── PasswordUtil.java # Хеширование паролей (MD5)
│       │
│       └── webapp/ # Web‑ресурсы
│           ├── WEB-INF/
│           ├── views/ # Подключаемые компоненты
│           │   ├── header.jsp # Шапка сайта
│           │   └── footer.jsp # Подвал сайта
│           │
│           ├── web.xml # Конфигурация web‑приложения
│           ├── css/
│           │   └── style.css # Стили оформления
│           │
│           ├── products.jsp # Каталог товаров
│           ├── product-details.jsp # Детальная страница товара
│           ├── cart.jsp # Корзина
│           ├── orders.jsp # История заказов
│           ├── login.jsp # Страница входа
│           ├── register.jsp # Страница регистрации
│           └── index.jsp # Точка входа (редирект)
│
├── database/
│   └── init.sql # SQL‑скрипт для создания БД
│
├── pom.xml # Конфигурация Maven
└── README.md # Документация проекта
```

## 🎯 API Endpoints

| Метод | URL | Описание |
|-------|-----|----------|
| GET | `/products` | Каталог товаров |
| GET | `/products?category=X` | Фильтр по категории |
| GET | `/products?search=text` | Поиск товаров |
| GET | `/product-details?id=X` | Детальная страница товара |
| GET | `/auth?action=login` | Форма входа |
| GET | `/auth?action=register` | Форма регистрации |
| POST | `/auth?action=login` | Вход в систему |
| POST | `/auth?action=register` | Регистрация |
| GET | `/auth?action=logout` | Выход |
| GET | `/cart` | Просмотр корзины |
| POST | `/cart?action=add` | Добавить в корзину |
| POST | `/cart?action=update` | Обновить количество |
| GET | `/cart?action=remove&cartId=X` | Удалить из корзины |
| GET | `/order` | История заказов |
| POST | `/order?action=checkout` | Оформить заказ |

## 🎯 Проверка функционала после запуска

- ✅ Откройте `http://localhost:8080/my-shop/products` - каталог товаров
- ✅ Зарегистрируйте нового пользователя
- ✅ Войдите в систему
- ✅ Добавьте товары в корзину
- ✅ Перейдите в корзину `/cart`
- ✅ Оформите заказ
- ✅ Посмотрите историю заказов `/order`


# 🐛 Возможные проблемы и решения

## Ошибка подключения к БД
SQLException: Access denied for user 'root'@'localhost'

**Решение:** Проверьте пароль в `DBConnection.java`

## Кодировка (кракозябры в консоли)
╨Т╤Б╨╡╨│╨╨ ╤В╨╛╨▓╨░╤А╨╨▓


**Решение:** При запуске SQL используйте:


mysql -u root -p --default-character-set=utf8 < init.sql

## Порт 8080 занят

Address already in use: bind
Решение: Измените порт Tomcat в конфигурации или остановите другой сервер

## 404 Страница не найдена

Решение: Убедитесь, что приложение запущено по пути /my-shop/products

## Стили не загружаются ("слетают")

Решение: Обновите страницу (Ctrl+F5) или очистите кэш браузера

# Статус базы данных (после успешного запуска init.sql)

✅ База данных успешно создана!
Всего товаров: 20
Всего категорий: 5
Всего пользователей: 2
##👨‍💻 Автор
Проект выполнен в рамках курса "Разработка IT продукта"

#📄 Лицензия
MIT

# Дополнительно: исправление кодировки при запуске SQL
Чтобы избежать кракозябр в консоли, используйте:

#cmd
mysql -u root -p --default-character-set=utf8 < init.sql
Или добавьте в начало init.sql:

# sql

SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

# Краткая инструкция по запуску (одной строкой для cmd)

#cmd

cd /d "C:\Разработка IT продукта\2 семестр\Java\Project\my-shop\My-shop\database" && mysql -u root -p --default-character-set=utf8 < init.sql
Затем введите пароль 1234.





