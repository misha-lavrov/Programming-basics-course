//«Камінь-ножиці-папір» проти комп'ютера — гра до 3 перемог,
// з підрахунком рахунку; комп'ютерний хід можна поки що не
// рандомізувати (Random ще не проходили) — досить фіксованої
// або по черзі заданої послідовності ходів.

import java.util.Random;
import java.util.Scanner;

public class RockPaperScissors {
    static void main() {
        System.out.println("Введіть опцію: 1 - камінь, 2 - ножиці, 3 - папір");
        Random random = new Random();
        Scanner scanner = new Scanner(System.in);

        int playerWins = 0;
        int computerWins = 0;

        while (playerWins < 3 && computerWins < 3) {
            int playerChoice = scanner.nextInt();
            int computerChoice = random.nextInt(3) + 1;

            System.out.println("Гравець (" + getActionName(playerChoice) +
                    ") vs Комп'ютер (" + getActionName(computerChoice) + ")");

            if (playerChoice == computerChoice) {
                System.out.println("Нічия");
            } else if (playerChoice == 1 && computerChoice == 2) {
                System.out.println("Гравець виграв");
                playerWins++;
            } else if (playerChoice == 2 && computerChoice == 3) {
                System.out.println("Гравець виграв");
                playerWins++;
            } else if (playerChoice == 3 && computerChoice == 1) {
                System.out.println("Гравець виграв");
                playerWins++;
            } else {
                System.out.println("Комп'ютер виграв");
                computerWins++;
            }
            System.out.println("Рахунок " + playerWins + " : " + computerWins);
        }

        if (playerWins == 3) {
            System.out.println("Гравець виграв!");
        } else {
            System.out.println("Комп'ютер виграв!");
        }
    }

    static String getActionName(int actionNumber) {
        return switch (actionNumber) {
            case 1 -> "камінь";
            case 2 -> "ножиці";
            default -> "папір";
        };
    }
}
