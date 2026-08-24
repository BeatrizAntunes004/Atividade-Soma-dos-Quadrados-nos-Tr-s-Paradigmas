// =========================================================
// Versão em Portugol simulando o estilo "lógico/recursivo".
// Compatível com o interpretador do site portugol.dev
//
// IMPORTANTE: Portugol é uma linguagem de raiz IMPERATIVA/
// PROCEDURAL (baseada em Pascal/C). Ela não tem casamento de
// padrões de listas nem resolução por unificação como o Prolog.
// Para "simular" o estilo lógico, evitamos variável acumuladora
// controlada por um laço (for/enquanto) e usamos uma função
// recursiva com caso-base, do jeito mais próximo possível do
// raciocínio "soma_quadrados(lista) = quadrado(cabeça) +
// soma_quadrados(cauda)".
// =========================================================

programa
{
    funcao inicio()
    {
        inteiro vetor[4] = {1, 2, 3, 4}
        inteiro resultado

        resultado = soma_quadrados(vetor, 4, 0)

        escreva("Soma dos quadrados: ", resultado, "\n")
    }

    // indice representa "por onde a recursão está" no vetor,
    // funcionando como a "cauda" da lista em cada chamada.
    // tamanho é o comprimento do vetor (Portugol não tem listas
    // dinâmicas nativas, então usamos vetor + tamanho + índice).
    funcao inteiro soma_quadrados(inteiro vetor[], inteiro tamanho, inteiro indice)
    {
        // Caso-base: "lista vazia" -> chegamos ao fim do vetor.
        se (indice >= tamanho)
        {
            retorne 0
        }
        senao
        {
            // Caso recursivo: quadrado do elemento atual (a "cabeça")
            // somado com a chamada recursiva sobre o restante (a "cauda").
            retorne (vetor[indice] * vetor[indice]) + soma_quadrados(vetor, tamanho, indice + 1)
        }
    }
}

/*
 COMENTÁRIO (por que isso NÃO é o jeito "natural" de pensar em Portugol):

 1. Portugol foi desenhado para ensinar programação estruturada/imperativa.
    O jeito idiomático de resolver esse problema em Portugol seria:

        inteiro soma = 0
        para (i de 0 ate tamanho-1 passo 1)
        {
            soma = soma + (vetor[i] * vetor[i])
        }

    ou seja, uma variável acumuladora (soma) sendo atualizada passo a
    passo dentro de um laço "para". Isso é natural em Portugol porque a
    linguagem trabalha com ESTADO MUTÁVEL e EXECUÇÃO SEQUENCIAL: você
    "vai" fazendo, uma instrução após a outra, e o valor de "soma" vai
    mudando ao longo do tempo de execução.

 2. Já a versão recursiva acima não usa nenhuma variável que muda de
    valor durante o processo — cada chamada de soma_quadrados() apenas
    RETORNA um valor calculado a partir de outra chamada, sem "lembrar"
    de estado externo. Esse é o raciocínio típico do paradigma lógico/
    funcional ("o resultado é uma composição de resultados menores"),
    e não o raciocínio imperativo padrão de Portugol ("execute os
    passos e vá acumulando o resultado numa caixinha de memória").

 3. Por isso a versão recursiva "funciona", mas exige mais esforço
    mental de quem lê e escreve em Portugol: é preciso simular
    mentalmente uma pilha de chamadas (indice = 0, depois 1, depois 2...)
    em vez de simplesmente seguir o fluxo de um laço, que é o modelo
    mental que a linguagem foi feita para expressar.
*/
