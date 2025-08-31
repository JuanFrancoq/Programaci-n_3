import java.util.Scanner;

public class Mensaje {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);

        if (args.length > 0 && args[0].equals("input")) {
            String mensaje = args.length > 1 ? args[1] : "Ingrese un valor:";
            System.out.print(mensaje + " ");
            String input = scanner.nextLine();
            System.out.println(input);

        } else if (args.length > 0) {
            System.out.println(args[0]);

        } else {
            System.out.println("Ningún mensaje");
        }

        scanner.close();
    }
}
