# Студенческий кабинет

**Выполнил: Батин Сергей**

Учебный проект по дисциплине «Разработка мобильных приложений».

## Демонстрация

| Работа | Ссылка |
|---|---|
| Flutter Web | [Открыть приложение](https://ysswide2000.github.io/flutter/) |
| Firebase | [Сайт студентов](https://ysswide2000.github.io/ysswide.html) |
| Android APK | [Скачать через GitHub Actions](https://github.com/ysswide2000/ysswide2000.github.io/actions/workflows/build.yml) |
| Сборка Flutter Web | [GitHub Actions](https://github.com/ysswide2000/ysswide2000.github.io/actions/workflows/web.yml) |

## 1. Сайт Firebase

Реализован сайт для работы со списком студентов.

Возможности

- Вход через GitHub.
- Выход из аккаунта.
- Добавление студента.
- Ввод имени, специальности и года выпуска.
- Отображение списка студентов.
- Хранение данных в Firebase Realtime Database.
- Ограничение доступа к данным через Firebase Authentication.

Исходный код находится в [ysswide.html](ysswide.html).

## 2. Flutter-приложение

Приложение разработано на языке Dart с использованием Flutter.

Возможности

- Вход через GitHub.
- Авторизация через Firebase Authentication.
- Отображение данных пользователя.
- Выход из аккаунта.
- Поддержка Android и Web.

Исходный код находится в [lib/main.dart](lib/main.dart).

## 3. Сборка Android APK

Для автоматической сборки используется GitHub Actions.

Workflow выполняет следующие действия

1. Устанавливает Java и Flutter.
2. Загружает зависимости.
3. Собирает Android APK.
4. Получает отпечатки сертификата SHA-1 и SHA-256.
5. Сохраняет APK как артефакт сборки.

[Посмотреть сборки Android](https://github.com/ysswide2000/ysswide2000.github.io/actions/workflows/build.yml)

## 4. Flutter Web

Веб-версия приложения автоматически собирается через GitHub Actions.

После сборки приложение публикуется на GitHub Pages.

[Открыть Flutter Web](https://ysswide2000.github.io/flutter/)

[Посмотреть workflow](.github/workflows/web.yml)

## Структура проекта

| Файл | Назначение |
|---|---|
| lib/main.dart | Код Flutter-приложения |
| android/ | Настройки Android |
| web/ | Настройки Flutter Web |
| ysswide.html | Сайт студентов с Firebase |
| pubspec.yaml | Зависимости Flutter |
| .github/workflows/build.yml | Сборка Android APK |
| .github/workflows/web.yml | Сборка и публикация Flutter Web |

## Используемые технологии

- Dart
- Flutter
- Firebase Authentication
- Firebase Realtime Database
- GitHub Actions
- GitHub Pages
- HTML
- CSS
- JavaScript
