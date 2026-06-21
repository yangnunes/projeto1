# To-Do List com Calendário — ACQA

Esse repositório aqui tem os códigos do meu aplicativo de tarefas separadas por dia. Fiz ele usando Flutter e Dart para entregar na Avaliação Continuada de Questão Aberta (ACQA).

## O que cada arquivo faz (`lib/`)

### 1. main.dart

É o arquivo que começa tudo no aplicativo. Ele chama a função principal, configura o `MaterialApp` e deixa o idioma padrão em português (`pt_BR`) para o calendário não ficar em inglês. No final, ele manda o app abrir direto na tela de login.

### 2. login.dart

Esse arquivo cuida da tela de login. Coloquei os campos de texto para digitar o e-mail e a senha, com uma validação simples para garantir que o usuário preencheu os campos antes de deixar ele passar para a tela do calendário.

### 3. calendario.dart

Aqui fica a tela do calendário do app. Criei um container no meio que mostra o dia escolhido e usei o `showDatePicker` nativo do Flutter para abrir a caixinha de escolher a data. Quando o usuário clica em avançar, ele passa o dia escolhido como argumento para a próxima tela.

### 4. todo.dart

Esse é o arquivo principal onde rola toda a lógica de salvar as tarefas. No topo, coloquei um banner preto com o meu nome (**Yang de Oliveira Nunes — RA: 1190396-1**). O código consegue filtrar as tarefas para mostrar só as do dia certo e usa o método `sort` com `compareTo` para deixar tudo em ordem alfabética, jogando o que está pronto para baixo (com o texto riscado) e mantendo o que falta fazer no topo. Também criei dois botões flutuantes embaixo: o de adicionar (+) e um roxo escrito "Limpar Tudo" que apaga a lista inteira se você confirmar no pop-up.
