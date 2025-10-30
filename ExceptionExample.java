import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionExample {
    public static void main(String[] args) {
        try {
            // Simulando uma operação que pode lançar uma exceção
            int result = 10 / 0; // Isso lançará uma ArithmeticException
        } catch (ArithmeticException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerar um nome de arquivo aleatório
            String fileName = generateRandomFileName();
            
            // Salvar informações sobre a exceção em um arquivo
            try (FileWriter writer = new FileWriter(fileName)) {
                writer.write("Exceção capturada: " + e.getClass().getSimpleName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("Data e hora: " + new java.util.Date() + "\n");
                System.out.println("Informações da exceção salvas no arquivo: " + fileName);
            } catch (IOException ioException) {
                System.out.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
    
    private static String generateRandomFileName() {
        String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder fileName = new StringBuilder();
        Random random = new Random();
        
        // Gerar um nome aleatório com 10 caracteres
        for (int i = 0; i < 10; i++) {
            fileName.append(characters.charAt(random.nextInt(characters.length())));
        }
        
        return fileName.toString() + ".txt";
    }
}