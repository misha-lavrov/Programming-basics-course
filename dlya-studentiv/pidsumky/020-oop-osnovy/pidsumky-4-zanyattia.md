# Підсумки 4-го заняття (блок 2)

Тема: [«Вступ до ООП: класи та об'єкти»](https://github.com/misha-lavrov/Programming-basics-course/blob/main/semester-1/020-oop-osnovy/040-vstup-oop-klasy-obiekty.md).

## 📍 Що розглянули

- [Теорію](https://github.com/misha-lavrov/Programming-basics-course/blob/main/semester-1/020-oop-osnovy/040-vstup-oop-klasy-obiekty.md#2-%D0%BA%D0%BE%D1%80%D0%BE%D1%82%D0%BA%D0%B0-%D1%82%D0%B5%D0%BE%D1%80%D1%96%D1%8F-1520-%D1%85%D0%B2):
  - **навіщо ООП**: пов'язані дані об'єднуються в одну сутність, а не лежать в окремих змінних чи паралельних масивах;
  - **клас** — «креслення», що описує поля та методи; **об'єкт** — конкретний екземпляр, створений через `new`;
  - доступ до полів об'єкта через крапку: `firstDog.name`.
- Розібрали й пописали [приклади](https://github.com/misha-lavrov/Programming-basics-course/tree/main/semester-1/020-oop-osnovy/src/040-vstup-oop-klasy-obiekty):
  - `Dog.java` + `DogDemo.java`: два незалежні об'єкти одного класу;
  - `Book.java` + `BookDemo.java`: клас книги з полями `title`, `author`, `pages`;
  - `Student.java` + `StudentDemo.java`: масив об'єктів, середній бал групи та студенти з балом вище середнього.

## 📝 Домашнє завдання

Виконати [домашнє завдання](https://github.com/misha-lavrov/Programming-basics-course/blob/main/semester-1/020-oop-osnovy/040-vstup-oop-klasy-obiekty.md#%D0%B4%D0%BE%D0%BC%D0%B0%D1%88%D0%BD%D1%94-%D0%B7%D0%B0%D0%B2%D0%B4%D0%B0%D0%BD%D0%BD%D1%8F-%D0%BD%D0%B5%D0%BE%D0%B1%D0%BE%D0%B2%D1%8F%D0%B7%D0%BA%D0%BE%D0%B2%D0%BE) заняття: створити власний клас (наприклад `Movie` з полями `title`, `genre`, `rating`) і масив із 3–5 об'єктів, вивести назви фільмів з рейтингом вище заданого порогу.
