import 'dart:io';
import 'package:quiz_eletrica/quiz_data.dart';

// Códigos ANSI para deixar o terminal mais legível (verde para acerto, vermelho para erro)
const String resetCor = '\x1B[0m';
const String verde = '\x1B[32m';
const String vermelho = '\x1B[31m';
const String ciano = '\x1B[36m';
const String amarelo = '\x1B[33m';

void mostrarAbertura() {
  print('''
$ciano================================================
             QUIZ DE ENGENHARIA ELÉTRICA
   Teste seus conhecimentos sobre energia e circuitos
================================================$resetCor''');
}

String lerLinhaObrigatoria(String mensagem) {
  while (true) {
    stdout.write(mensagem);
    final String? entrada = stdin.readLineSync();

    if (entrada != null && entrada.trim().isNotEmpty) {
      return entrada.trim();
    }
    print('${vermelho}Entrada inválida! Por favor, digite algo antes de pressionar Enter.$resetCor');
  }
}

String lerAlternativaValida() {
  const opcoesValidas = ['A', 'B', 'C', 'D'];
  while (true) {
    stdout.write('Sua resposta (A, B, C ou D): ');
    final String? entrada = stdin.readLineSync();

    if (entrada != null) {
      final respostaFormatada = entrada.trim().toUpperCase();
      if (opcoesValidas.contains(respostaFormatada)) {
        return respostaFormatada;
      }
    }
    print('${vermelho}Opção inválida! Digite apenas A, B, C ou D.$resetCor');
  }
}

Map<String, dynamic> escolherDificuldade() {
  while (true) {
    print('\nEscolha o nível de dificuldade:');
    print('1) Fácil   (10 pontos por acerto)');
    print('2) Médio   (20 pontos por acerto)');
    print('3) Difícil (30 pontos por acerto)');
    stdout.write('Opção: ');

    final String? opcao = stdin.readLineSync()?.trim();

    if (opcao == '1') {
      return {'nivel': 'Fácil', 'pontosPorAcerto': 10};
    } else if (opcao == '2') {
      return {'nivel': 'Médio', 'pontosPorAcerto': 20};
    } else if (opcao == '3') {
      return {'nivel': 'Difícil', 'pontosPorAcerto': 30};
    }

    print('${vermelho}Opção inválida! Escolha 1, 2 ou 3.$resetCor');
  }
}

void exibirMensagemDesempenho(String nome, int acertos, int total) {
  final double percentual = (acertos / total) * 100;

  if (percentual == 100) {
    print('${verde}Excelente, $nome! Você gabaritou o desafio e domina a área!$resetCor');
  } else if (percentual >= 60) {
    print('${ciano}Muito bem, $nome! Ótimo desempenho, continue praticando!$resetCor');
  } else {
    print('${amarelo}Que tal revisar os conceitos e tentar novamente, $nome? Você consegue!$resetCor');
  }
}

void exibirRanking(List<RegistroRanking> ranking) {
  // Ordena do maior para o menor número de pontos
  ranking.sort((a, b) => b.pontos.compareTo(a.pontos));

  print('\n$ciano======= Ranking da Sessão =======$resetCor');
  for (int i = 0; i < ranking.length; i++) {
    final jogador = ranking[i];
    final posicao = '${i + 1}º';
    final nomeFormatado = jogador.nome.padRight(15);
    print('$posicao $nomeFormatado ${jogador.pontos} pts (${jogador.acertos}/${jogador.total}, ${jogador.dificuldade})');
  }
  print('$ciano=================================$resetCor\n');
}

void main() {
  final List<RegistroRanking> rankingSessao = [];
  bool continuarJogando = true;

  mostrarAbertura();

  while (continuarJogando) {
    final String nomeJogador = lerLinhaObrigatoria('\nQual é o seu nome? ');
    final Map<String, dynamic> configDificuldade = escolherDificuldade();

    final String nivelEscolhido = configDificuldade['nivel'];
    final int pontosPorAcerto = configDificuldade['pontosPorAcerto'];

    // Filtra a lista principal de perguntas conforme a dificuldade escolhida
    final List<Pergunta> perguntasFiltradas = bancoDePerguntas
        .where((p) => p.dificuldade == nivelEscolhido)
        .toList();

    int acertos = 0;

    print('\nVamos começar, $nomeJogador! Nível selecionado: $nivelEscolhido.\n');

    // Estrutura de repetição obrigatória (for) percorrendo a lista de perguntas
    for (int i = 0; i < perguntasFiltradas.length; i++) {
      final perguntaAtual = perguntasFiltradas[i];

      print('------------------------------------------------');
      print('Pergunta ${i + 1} de ${perguntasFiltradas.length}: ${perguntaAtual.enunciado}');
      
      // Exibe as 4 alternativas
      perguntaAtual.alternativas.forEach((letra, texto) {
        print('  $letra) $texto');
      });

      final String respostaUsuario = lerAlternativaValida();

      if (respostaUsuario == perguntaAtual.correta) {
        print('${verde}Acertou! +$pontosPorAcerto pontos.$resetCor\n');
        acertos++;
      } else {
        final textoCorreto = perguntaAtual.alternativas[perguntaAtual.correta];
        print('${vermelho}Errou! A resposta certa era ${perguntaAtual.correta}) $textoCorreto.$resetCor\n');
      }
    }

    final int pontuacaoFinal = acertos * pontosPorAcerto;
    final int totalPerguntas = perguntasFiltradas.length;

    print('=============== Resultado ===============');
    print('$nomeJogador, você acertou $acertos de $totalPerguntas perguntas e fez $pontuacaoFinal pontos.');
    exibirMensagemDesempenho(nomeJogador, acertos, totalPerguntas);

    // Salva no ranking e exibe a classificação atualizada
    rankingSessao.add(
      RegistroRanking(
        nome: nomeJogador,
        pontos: pontuacaoFinal,
        acertos: acertos,
        total: totalPerguntas,
        dificuldade: nivelEscolhido,
      ),
    );

    exibirRanking(rankingSessao);

    // Pergunta se outro jogador (ou o mesmo) quer jogar para alimentar o ranking
    while (true) {
      stdout.write('Deseja registrar outra partida no ranking? (s/n): ');
      final String? resp = stdin.readLineSync()?.trim().toLowerCase();
      if (resp == 's') {
        continuarJogando = true;
        break;
      } else if (resp == 'n') {
        continuarJogando = false;
        print('\nObrigado por jogar o Quiz de Engenharia Elétrica! Até a próxima!');
        break;
      } else {
        print('${vermelho}Digite apenas "s" para sim ou "n" para não.$resetCor');
      }
    }
  }
}