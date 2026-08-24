
{
    funcao inicio()
    {
        inteiro vetor[4] = {1, 2, 3, 4}
        inteiro resultado

        resultado = soma_quadrados(vetor, 4, 0)

        escreva("Soma dos quadrados: ", resultado, "\n")
    }

   
    funcao inteiro soma_quadrados(inteiro vetor[], inteiro tamanho, inteiro indice)
    {
    
        se (indice >= tamanho)
        {
            retorne 0
        }
        senao
        {
            
            retorne (vetor[indice] * vetor[indice]) + soma_quadrados(vetor, tamanho, indice + 1)
        }
    }
}
