// Демонстрація: створюємо ОБ'ЄКТИ класу Dog і заповнюємо їхні поля.
// Зверніть увагу: Dog.java не має main() - це "модель" даних. DogDemo.java -
// окремий клас, який цю модель ВИКОРИСТОВУЄ. Такий поділ - звичайна практика.

public class DogDemo {
    public static void main(String[] args) {
        Dog dogRex = new Dog("Рекс", "Вівчарка", 3);
        Dog dogBarsik = new Dog("Барсик", "Такса", 1);

        dogRex.bark();
        dogBarsik.bark();

        dogBarsik.makeOlder();

        dogRex.getInfo();
        dogBarsik.getInfo();
        System.out.println("Number of dogs: " + Dog.dogCounter);
    }
}
