import javax.swing.JOptionPane;

public class Message {
    public static void main(String [] args){
        if(args.length > 0 && "input".equals(args[0])){
            String message =(args.length > 1) ? args[1] : "ingrese un valor: ";
            String input = JOptionPane.showInputDialog(null, message, "Ejercicio 1", JOptionPane.PLAIN_MESSAGE);
            
            System.out.println(input);
            
        } else if(args.length > 0) {
            
            JOptionPane.showMessageDialog(null, args[0], "Resultado", JOptionPane.INFORMATION_MESSAGE);
            
        } else {
            JOptionPane.showMessageDialog(null, "Ningun mensaje");
        }
    }
}