import java.util.List;


public class SomaQuadrados {

    private final List<Integer> numeros;

    public SomaQuadrados(List<Integer> numeros) {
        this.numeros = numeros;
    }

    private int quadrado(int n) {
        return n * n;
    }

    public int calcular() {
        int soma = 0;
        for (int n : numeros) {
            soma += quadrado(n);
        }
        return soma;
    }
}
