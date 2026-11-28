# Quiz de Engenharia Elétrica

* Integrantes: Vanessa Rayssa Araújo Braga
* Trilha: Desemvolvimento Moblie

Sobre o Projeto
Jogo de perguntas e respostas desenvolvido em Dart para execução via terminal (`dart run`). O jogador informa seu nome, escolhe entre três níveis de dificuldade (Fácil, Médio ou Difícil) e responde a 5 perguntas técnicas. Ao final, o sistema calcula a pontuação, exibe uma mensagem de desempenho e atualiza o ranking da sessão.

Exemplo de Pergunta (Nível Fácil)
> Pergunta: Qual é a unidade de medida da resistência elétrica no Sistema Internacional?  
> A) Volt (V)  
> B) Ampère (A)  
> C) Ohm (Ω)  
> D) Watt (W)  
> Resposta correta: C

 Uso de Inteligência Artificial
* Como ajudou: A IA auxiliou na estruturação inicial da arquitetura do projeto (separação entre `lib/` e `bin/`), na criação de funções de validação de entrada com `stdin.readLineSync()` e na ordenação da lista de ranking.
* O que foi adaptado: Os temas, perguntas técnicas, pontuações por nível de dificuldade e mensagens personalizadas de feedback foram adaptados para o contexto de Engenharia Elétrica.
* Como foi verificado: O código foi executado várias e várias vezes no terminal do VS Code (`dart run`) testando entradas vazias, letras minúsculas/maiúsculas, caracteres inválidos e múltiplas partidas consecutivas para validar o cálculo de pontuação e a ordenação do ranking.
