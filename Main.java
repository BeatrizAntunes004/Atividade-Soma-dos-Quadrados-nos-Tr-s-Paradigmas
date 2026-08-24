import java.util.Arrays;
import java.util.List;

/**
 * Classe separada, responsável apenas por "orquestrar":
 * criar a lista, instanciar o objeto e mostrar o resultado.
 * Ela não sabe (nem precisa saber) como o cálculo é feito.
 */
public class Main {
    public static void main(String[] args) {
        List<Integer> numeros = Arrays.asList(1, 2, 3, 4);

        SomaQuadrados sq = new SomaQuadrados(numeros);
        int resultado = sq.calcular();

        System.out.println("Soma dos quadrados: " + resultado);
    }
}
