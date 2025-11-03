import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionExample {
    public static void main(String[] args) {
        try {
            // Simular uma condição que lança uma exceção
            System.out.println("Tentando executar operação que pode falhar...");
            int resultado = 10 / 0; // Isso lançará uma ArithmeticException
            
        } catch (ArithmeticException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerar um nome de arquivo aleatório
            String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
            StringBuilder fileName = new StringBuilder();
            Random random = new Random();
            
            // Gerar um nome com 10 caracteres aleatórios
            for (int i = 0; i < 10; i++) {
                fileName.append(chars.charAt(random.nextInt(chars.length())));
            }
            fileName.append(".txt");
            
            String randomFileName = fileName.toString();
            
            try {
                // Salvar informações sobre a exceção em um arquivo com nome aleatório
                FileWriter writer = new FileWriter(randomFileName);
                writer.write("Exceção capturada: " + e.getClass().getSimpleName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                
                writer.close();
                
                System.out.println("Exceção capturada e salva no arquivo: " + randomFileName);
                
            } catch (IOException ioException) {
                System.out.println("Erro ao salvar a exceção no arquivo: " + ioException.getMessage());
            }
        }
        
        System.out.println("Programa finalizado normalmente após capturar a exceção.");
    }
}