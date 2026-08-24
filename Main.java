import java.util.Arrays;
import java.util.List;

public class Main {
    public static void main(String[] args) {
        List<Integer> numeros = Arrays.asList(1, 2, 3, 4);

        SomaQuadrados sq = new SomaQuadrados(numeros);
        int resultado = sq.calcular();

        System.out.println("Soma dos quadrados: " + resultado);
    }
}
