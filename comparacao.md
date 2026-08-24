# Comparação entre Paradigmas — Soma dos Quadrados

**Problema:** dada uma lista de inteiros, calcular a soma dos quadrados de cada elemento.
Exemplo: `[1, 2, 3, 4]` → `1² + 2² + 3² + 4²` = `1 + 4 + 9 + 16` = **30**.

---

## 1. Raciocínio seguido em cada paradigma

### Orientado a Objetos (Java)
O raciocínio começou pela pergunta **"quem é o dono desse cálculo?"**, não "quais passos calculam isso?".
Decidimos modelar um objeto `SomaQuadrados` que **encapsula** a lista como estado interno e expõe um único
comportamento público (`calcular()`). O "elevar ao quadrado" foi isolado num método **privado**
(`quadrado(int n)`), escondendo esse detalhe de implementação de quem usa a classe — quem chama
`calcular()` não precisa saber que por trás existe um laço `for` e uma multiplicação. Isso obrigou a pensar
em **responsabilidade e encapsulamento** antes de pensar no algoritmo em si.

### Lógico (Prolog)
Aqui o raciocínio foi o mais diferente dos três: em vez de descrever passos, descrevemos **relações e casos**.
Perguntamos "o que **é** a soma dos quadrados de uma lista?" e respondemos com duas regras:
- lista vazia → soma é 0 (caso-base, ancora a recursão);
- lista não vazia → soma é o quadrado da cabeça **mais** a soma dos quadrados da cauda (definição recursiva).

Não existe variável "soma" que vai sendo incrementada; existe apenas uma composição de chamadas que o motor
de inferência do Prolog resolve por *unificação* e *backtracking*. É o paradigma que exige a maior "virada de
chave" mental, pois pensamos em **especificação declarativa**, não em execução passo a passo.

### Lógico simulado / Portugol
Como Portugol não tem listas com casamento de padrão nem motor de inferência, simulamos o estilo recursivo
usando vetor + índice, evitando a variável acumuladora tradicional. O raciocínio aqui foi de **tradução
forçada**: pensamos primeiro na versão Prolog e depois "traduzimos" cabeça/cauda para vetor/índice — o que
deixou evidente que esse não é o modelo mental nativo da linguagem (ver comentário no próprio arquivo `.por`).

### Funcional (Java com Streams)
O raciocínio partiu de **"que transformação de dados eu quero descrever?"**: transformar cada número no seu
quadrado (`map`) e depois combinar tudo numa soma (`sum`/`reduce`). Pensamos em **pipeline de dados**, não em
"declarar uma variável e ir somando dentro de um loop". É o paradigma que chegou mais perto da frase do
enunciado ("somar os quadrados de uma lista") de forma quase literal.

---

## 2. Qual exigiu menos "tradução mental" do problema para a solução?

O **funcional (Streams)** foi o que exigiu menos tradução: o enunciado já é praticamente
"map (elevar ao quadrado) + sum (somar)", e o código reproduz essa frase quase ao pé da letra.

O **lógico (Prolog)** foi o que exigiu mais tradução mental **para escrever**, pois é preciso pensar em termos
de relações/casos-base em vez de "fazer" algo — mas, uma vez escrito, o código também comunica bem a
intenção (ver próxima seção).

O **OOP** exigiu tradução mental adicional não pelo cálculo em si (que continua sendo um loop clássico), mas
pela decisão de **design** (o que encapsular, o que expor, o que esconder).

---

## 3. Qual comunica a intenção mais rápido, sem "rodar" o algoritmo mentalmente?

| Ordem | Paradigma | Por quê |
|---|---|---|
| 1º | Funcional (Streams) | `map(n -> n*n).sum()` já é a frase do problema traduzida quase literalmente para código. |
| 2º | Lógico (Prolog) | As duas cláusulas (`caso-base` + `regra recursiva`) leem-se quase como uma definição matemática: "soma dos quadrados de uma lista vazia é 0; senão é quadrado da cabeça + soma do resto". |
| 3º | OOP (Java) | Comunica bem a *intenção de design* (objeto que sabe calcular a própria soma), mas para entender **como** o valor é calculado ainda é preciso ler o `for` dentro de `calcular()`. |
| 4º | Portugol (recursivo simulado) | É o que mais exige "rodar mentalmente" o algoritmo, pois a recursão via índice de vetor não é o modelo mental nativo da linguagem — precisa simular a pilha de chamadas na cabeça. |

---

## 4. Tabela: paradigma × linhas efetivas × conceitos novos usados

> Linhas efetivas = linhas de código executável, sem contar `{`, `}`, imports/`programa`/comentários em branco.

| Paradigma | Arquivo(s) | Linhas efetivas | Conceitos novos usados |
|---|---|---|---|
| OOP (Java) | `SomaQuadrados.java` + `Main.java` | 13 (7 na classe + 6 no Main) | classe, atributo, construtor, método privado, método público, encapsulamento, laço `for`, instanciação de objeto |
| Lógico (Prolog) | `soma_quadrados.pl` | 3 (2 fatos/cláusulas + 1 consulta) | fato/cláusula, unificação, recursão, caso-base, backtracking (implícito), consulta (`?-`) |
| Lógico simulado (Portugol) | `soma_quadrados.por` | 9 | função recursiva, parâmetro "índice" simulando cauda, condicional `se/senao`, retorno recursivo, ausência de acumulador |
| Funcional (Java Streams) | `SomaQuadradosFuncional.java` | 4 | stream, lambda, `map`, função pura, `sum`/`reduce`, method reference (`Integer::intValue`) |

*(contagem de linhas efetivas considera apenas as linhas com instrução real, desconsiderando chaves isoladas, imports e comentários)*

---

## 5. Conclusão do grupo

Os quatro paradigmas chegam ao mesmo resultado (**30**), mas comunicam **intenções diferentes**:

- **OOP** comunica *responsabilidade* ("quem calcula o quê e o que fica escondido").
- **Lógico** comunica *definição matemática* do problema (relação entre casos).
- **Portugol recursivo** mostra que forçar um estilo não nativo à linguagem aumenta o esforço de leitura.
- **Funcional** comunica *transformação de dados* de forma mais direta e próxima da linguagem natural do enunciado.

Isso reforça que a escolha de paradigma não é só sobre "chegar no resultado certo", mas sobre **qual forma de
raciocínio o problema pede** e **o que se quer deixar explícito** para quem for ler o código depois.
