// Демонстрація: перший власний клас. Клас - це "креслення" (blueprint),
// за яким створюються об'єкти. Поля (name, breed, age) - це дані, які
// матиме КОЖЕН окремий об'єкт-собака, кожен зі своїми значеннями.

public class Dog {
    String name;
    String breed;
    int age;
    static int dogCounter = 0;

    public Dog() {
        name = "Rex";
        breed = "Shepherd";
        age = 1;
        dogCounter++;
    }

    public Dog(String name, String breed, int age) {
        this.name = name;
        this.breed = breed;
        this.age = age;
        dogCounter++;
    }

    public void bark() {
        System.out.println(name + " says = Gav Gav Gav!!!");
    }

    public void makeOlder() {
        age++;
    }

    public void getInfo() {
        System.out.println("Name = " + name);
        System.out.println("Breed = " + breed);
        System.out.println("Age = " + age);
    }
}
