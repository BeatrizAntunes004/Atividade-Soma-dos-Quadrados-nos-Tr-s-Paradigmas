import java.util.List;

/**
 * Classe que encapsula uma lista de inteiros e sabe calcular
 * a soma dos quadrados de seus próprios elementos.
 *
 * A ideia central do paradigma OOP aqui não é "ter uma função que
 * calcula soma de quadrados", mas sim modelar um OBJETO que carrega
 * o dado (a lista) e o comportamento (calcular) juntos, encapsulados.
 * Quem usa a classe não precisa saber COMO o cálculo é feito
 * internamente (esse é o papel do método privado quadrado()).
 */
public class SomaQuadrados {

    // Atributo: o objeto "é dono" da lista de números.
    private final List<Integer> numeros;

    // Construtor: todo objeto SomaQuadrados nasce associado a uma lista.
    public SomaQuadrados(List<Integer> numeros) {
        this.numeros = numeros;
    }

    /**
     * Método privado: detalhe de implementação, escondido do mundo externo.
     * Só a própria classe precisa saber que "elevar ao quadrado" é
     * multiplicar o número por ele mesmo.
     */
    private int quadrado(int n) {
        return n * n;
    }

    /**
     * Método público: a única "porta de entrada" para obter o resultado.
     * Percorre a lista interna e acumula a soma dos quadrados,
     * delegando o cálculo de cada termo ao método privado.
     */
    public int calcular() {
        int soma = 0;
        for (int n : numeros) {
            soma += quadrado(n);
        }
        return soma;
    }
}
