# Підсумки 3-го заняття (блок 2)

Тема: [«Багатовимірні масиви та ArrayList»](https://github.com/misha-lavrov/Programming-basics-course/blob/main/semester-1/020-oop-osnovy/030-bagatovymirni-masyvy-arraylist.md).

## 📍 Що розглянули

- [Теорію](https://github.com/misha-lavrov/Programming-basics-course/blob/main/semester-1/020-oop-osnovy/030-bagatovymirni-masyvy-arraylist.md#2-%D0%BA%D0%BE%D1%80%D0%BE%D1%82%D0%BA%D0%B0-%D1%82%D0%B5%D0%BE%D1%80%D1%96%D1%8F-1520-%D1%85%D0%B2):
  - **двовимірні масиви** (масив масивів): створення, доступ до елемента `grid[рядок][стовпець]`, обхід вкладеними циклами;
  - **`ArrayList`** — «масив, що росте»: основні операції `add`, `get`, `remove`, `size`, чим він відрізняється від звичайного масиву та коли що обирати.
- Попрактикувались на різних [прикладах](https://github.com/misha-lavrov/Programming-basics-course/tree/main/semester-1/020-oop-osnovy/src/030-bagatovymirni-masyvy-arraylist):
  - `Grid2D.java`: двовимірний масив, поле для хрестиків-нуликів;
  - `GradesMatrix.java`: двовимірний масив оцінок (рядок — студент, стовпець — предмет), середній бал кожного студента, пошук студента з найвищим середнім;
  - `ShoppingList.java`: перше знайомство з `ArrayList`: додавання, видалення, вставка на позицію.

## 📝 Домашнє завдання

Самостійно виконати [домашнє завдання](https://github.com/misha-lavrov/Programming-basics-course/blob/main/semester-1/020-oop-osnovy/030-bagatovymirni-masyvy-arraylist.md#%D0%B4%D0%BE%D0%BC%D0%B0%D1%88%D0%BD%D1%94-%D0%B7%D0%B0%D0%B2%D0%B4%D0%B0%D0%BD%D0%BD%D1%8F-%D0%BD%D0%B5%D0%BE%D0%B1%D0%BE%D0%B2%D1%8F%D0%B7%D0%BA%D0%BE%D0%B2%D0%BE) заняття: розширити `GradesMatrix.java`, додавши ще одного студента й ще один предмет, і порахувати середній бал по кожному предмету (обхід «по стовпцях»).
