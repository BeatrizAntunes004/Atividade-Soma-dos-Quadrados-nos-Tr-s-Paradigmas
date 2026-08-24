import java.util.Arrays;
import java.util.List;

/**
 * Paradigma funcional (usando Streams do Java).
 *
 * Aqui não existe "classe que guarda estado" nem "loop com variável
 * acumuladora controlada por nós". Descrevemos o problema como uma
 * transformação (pipeline) de dados: pegue a lista, transforme cada
 * elemento no seu quadrado (map), depois combine tudo numa soma (sum).
 * Não há variáveis mutáveis nem laços explícitos escritos por nós —
 * quem "faz o loop" internamente é a própria API de Streams.
 */
public class SomaQuadradosFuncional {

    public static void main(String[] args) {
        List<Integer> lista = Arrays.asList(1, 2, 3, 4);

        int resultado = lista.stream()
                .map(n -> n * n)   // transforma cada elemento no seu quadrado
                .mapToInt(Integer::intValue)
                .sum();            // combina (reduz) tudo numa única soma

        System.out.println("Soma dos quadrados: " + resultado);
    }
}

/*
 Observações:

 - .stream()  -> converte a lista numa sequência que pode ser processada
                 declarativamente (pipeline de operações).
 - .map(...)  -> aplica uma função pura (n -> n * n) a cada elemento,
                 sem alterar a lista original nem usar variável externa.
 - .sum()     -> operação terminal que reduz o stream a um único valor.
                 Poderia ser escrita de forma equivalente com reduce:

     int resultado = lista.stream()
             .map(n -> n * n)
             .reduce(0, Integer::sum);

   O uso de reduce deixa ainda mais explícito o conceito de "combinar
   elemento a elemento com uma operação binária, partindo de um valor
   inicial", que é a essência do fold/reduce em programação funcional.
*/
