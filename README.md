# Prolog-Funcao-Quimica
Programa de identificação e nomenclatura de compostos da Química Orgânica. Módulo responsável por identificar a função química principal, as funções químicas secundárias e o sufixo que deverá ser utilizado pelo módulo de nomenclatura.

## Como usar

### Requisitos
- [SWI-Prolog](https://www.swi-prolog.org/) instalado.
- Todos os arquivos `.pl` na **mesma pasta**.

### Estrutura
| Arquivo | Função |
|---|---|
| `main.pl` | Ponto de entrada; define `identifica/1` |
| `funcoes_quimicas.pl` | Identifica o grupo funcional principal |
| `sufixos.pl` | Identifica o sufixo do grupo principal |
| `grupos_secundarios.pl` | Identifica os grupos secundários |
| `molecula_simples_*.pl` | Moléculas de teste |

### Execução

1. Abra o terminal na pasta do projeto e inicie o SWI-Prolog:

```bash
swipl
```

2. Carregue o módulo e uma molécula:

```prolog
?- [main, molecula_simples_1].
```

3. Rode a identificação passando o código da molécula:

```prolog
?- identifica(s1).
```

Saída esperada:

```
Função Principal: Ácido Carboxílico
Sufixo: oico
Nenhum grupo secundario identificado.
```

Também dá pra rodar direto, sem entrar no modo interativo:

```bash
swipl -g "identifica(s1), halt" main.pl molecula_simples_1.pl
```

### Testando outra molécula

Várias moléculas podem ser carregadas ao mesmo tempo, pois cada uma tem seu código (`s1`, `s2`, ...):

```prolog
?- [main, molecula_simples_1, molecula_simples_2].
?- identifica(s2).
```

### Criando uma nova molécula

Crie um arquivo `.pl` com os predicados `atomo/3`, `ligacaosimples/3`, `ligacaodupla/3` e `ligacaotripla/3`, usando um código único para a molécula (veja `molecula_simples_1.pl` como modelo). Elementos aceitos: `hidrogenio`, `carbono`, `oxigenio`, `nitrogenio`, `fluor`, `cloro`, `bromo`, `iodo`.

## Testes automáticos

O arquivo `testes.pl` roda o módulo em todas as moléculas de teste de uma vez: `s1` a `s12` (simples) e `c1` (composta, com grupos secundários). Para cada uma, imprime a função principal, o sufixo e os grupos secundários.

### Como executar

Abra o `swipl` **dentro da pasta do projeto** e digite:

```prolog
[testes].
testar_todas.
```

Ou direto pelo terminal:

```bash
swipl -g "testar_todas, halt" testes.pl
```

### Adicionando novos testes

Crie o arquivo `molecula_*.pl` com um código único e adicione esse código na lista `moleculas_teste` do `testes.pl`.

### Integrantes
- Jhonatas Vinicius
- Kaio Faria
- Enzo Gama
