import java.util.Arrays;
import java.util.List;

public class SomaQuadradosFuncional {

    public static void main(String[] args) {
        List<Integer> lista = Arrays.asList(1, 2, 3, 4);

        int resultado = lista.stream()
                .map(n -> n * n)   
                .mapToInt(Integer::intValue)
                .sum();          

        System.out.println("Soma dos quadrados: " + resultado);
    }
}
