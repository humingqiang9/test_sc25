import java.io.FileWriter;
import java.io.IOException;
import java.util.UUID;

public class ExceptionToFile {
    public static void main(String[] args) {
        try {
            // Simula uma exceção
            throw new IllegalArgumentException("Esta é uma exceção de exemplo");
        } catch (IllegalArgumentException e) {
            // Captura a exceção
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gera um nome de arquivo aleatório
            String fileName = UUID.randomUUID().toString() + ".txt";
            
            try (FileWriter writer = new FileWriter(fileName)) {
                // Escreve informações sobre a exceção no arquivo
                writer.write("Exceção lançada e capturada:\n");
                writer.write("Tipo: " + e.getClass().getName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("Data e hora: " + new java.util.Date() + "\n");
                
                System.out.println("Exceção salva no arquivo: " + fileName);
            } catch (IOException ioException) {
                System.err.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
}