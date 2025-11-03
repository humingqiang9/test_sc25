import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionExample {
    public static void main(String[] args) {
        try {
            // Lançando uma exceção artificialmente
            throw new IllegalArgumentException("Esta é uma exceção lançada propositalmente!");
        } catch (IllegalArgumentException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            String fileName = generateRandomFileName();
            
            // Salvando a mensagem da exceção em um arquivo
            try (FileWriter writer = new FileWriter(fileName)) {
                writer.write("Exceção capturada: " + e.getMessage() + "\n");
                writer.write("Data e hora: " + java.time.LocalDateTime.now() + "\n");
                writer.write("StackTrace:\n");
                
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                
                System.out.println("Exceção salva no arquivo: " + fileName);
            } catch (IOException ioException) {
                System.out.println("Erro ao salvar a exceção no arquivo: " + ioException.getMessage());
            }
        }
    }
    
    // Método para gerar um nome de arquivo aleatório
    private static String generateRandomFileName() {
        String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder sb = new StringBuilder();
        Random random = new Random();
        
        // Gerando um nome com 10 caracteres aleatórios
        for (int i = 0; i < 10; i++) {
            sb.append(characters.charAt(random.nextInt(characters.length())));
        }
        
        return sb.toString() + ".txt";
    }
}