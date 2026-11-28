class Pergunta {
  final String enunciado;
  final Map<String, String> alternativas;
  final String correta;
  final String dificuldade;

  Pergunta({
    required this.enunciado,
    required this.alternativas,
    required this.correta,
    required this.dificuldade,
  });
}

class RegistroRanking {
  final String nome;
  final int pontos;
  final int acertos;
  final int total;
  final String dificuldade;

  RegistroRanking({
    required this.nome,
    required this.pontos,
    required this.acertos,
    required this.total,
    required this.dificuldade,
  });
}

final List<Pergunta> bancoDePerguntas = [
  // ================= NÍVEL FÁCIL (5 perguntas) =================
  Pergunta(
    enunciado: 'Qual é a unidade de medida da resistência elétrica no Sistema Internacional?',
    alternativas: {
      'A': 'Volt (V)',
      'B': 'Ampère (A)',
      'C': 'Ohm (Ω)',
      'D': 'Watt (W)',
    },
    correta: 'C',
    dificuldade: 'Fácil',
  ),
  Pergunta(
    enunciado: 'Qual instrumento é utilizado para medir a diferença de potencial (tensão) entre dois pontos?',
    alternativas: {
      'A': 'Amperímetro',
      'B': 'Voltímetro',
      'C': 'Ohmímetro',
      'D': 'Wattímetro',
    },
    correta: 'B',
    dificuldade: 'Fácil',
  ),
  Pergunta(
    enunciado: 'Na Primeira Lei de Ohm (V = R × I), o que representa a letra "I"?',
    alternativas: {
      'A': 'Impedância',
      'B': 'Indutância',
      'C': 'Corrente elétrica',
      'D': 'Isolamento',
    },
    correta: 'C',
    dificuldade: 'Fácil',
  ),
  Pergunta(
    enunciado: 'Qual material é amplamente utilizado como condutor em cabos residenciais?',
    alternativas: {
      'A': 'Cobre',
      'B': 'Vidro',
      'C': 'Porcelana',
      'D': 'Borracha',
    },
    correta: 'A',
    dificuldade: 'Fácil',
  ),
  Pergunta(
    enunciado: 'Qual é a frequência padrão da rede elétrica residencial no Brasil?',
    alternativas: {
      'A': '50 Hz',
      'B': '60 Hz',
      'C': '110 Hz',
      'D': '220 Hz',
    },
    correta: 'B',
    dificuldade: 'Fácil',
  ),

  // ================= NÍVEL MÉDIO (5 perguntas) =================
  Pergunta(
    enunciado: 'Em um circuito puramente resistivo, se a tensão dobrar e a resistência permanecer constante, o que acontece com a corrente?',
    alternativas: {
      'A': 'Cai pela metade',
      'B': 'Permanece a mesma',
      'C': 'Dobra de valor',
      'D': 'Quadruplica',
    },
    correta: 'C',
    dificuldade: 'Médio',
  ),
  Pergunta(
    enunciado: 'Qual componente armazena energia na forma de um campo elétrico?',
    alternativas: {
      'A': 'Indutor',
      'B': 'Resistor',
      'C': 'Diodo',
      'D': 'Capacitor',
    },
    correta: 'D',
    dificuldade: 'Médio',
  ),
  Pergunta(
    enunciado: 'Qual dispositivo protege instalações elétricas contra curtos-circuitos e sobrecargas?',
    alternativas: {
      'A': 'Disjuntor termomagnético',
      'B': 'Transformador de corrente',
      'C': 'Relé fotoelétrico',
      'D': 'Potenciômetro',
    },
    correta: 'A',
    dificuldade: 'Médio',
  ),
  Pergunta(
    enunciado: 'A Lei dos Nós de Kirchhoff baseia-se em qual princípio físico?',
    alternativas: {
      'A': 'Conservação da energia',
      'B': 'Conservação da carga elétrica',
      'C': 'Indução eletromagnética',
      'D': 'Efeito Joule',
    },
    correta: 'B',
    dificuldade: 'Médio',
  ),
  Pergunta(
    enunciado: 'Em sistemas trifásicos equilibrados, qual é a defasagem angular entre as fases?',
    alternativas: {
      'A': '90 graus',
      'B': '180 graus',
      'C': '120 graus',
      'D': '60 graus',
    },
    correta: 'C',
    dificuldade: 'Médio',
  ),

  // ================= NÍVEL DIFÍCIL (5 perguntas) =================
  Pergunta(
    enunciado: 'Qual indicador de continuidade mede a duração equivalente de interrupção por unidade consumidora?',
    alternativas: {
      'A': 'FEC',
      'B': 'DEC',
      'C': 'DIC',
      'D': 'FIC',
    },
    correta: 'B',
    dificuldade: 'Difícil',
  ),
  Pergunta(
    enunciado: 'O que acontece quando o fator de potência de uma instalação industrial é muito baixo?',
    alternativas: {
      'A': 'Aumenta a energia reativa circulante e pode gerar multas na fatura',
      'B': 'Diminui a corrente total nos condutores',
      'C': 'Elimina a necessidade de bancos de capacitores',
      'D': 'Reduz as perdas por efeito Joule nos transformadores',
    },
    correta: 'A',
    dificuldade: 'Difícil',
  ),
  Pergunta(
    enunciado: 'Em sistemas SCADA aplicados à distribuição de energia, qual protocolo é amplamente usado para telecontrole de subestações e religadores?',
    alternativas: {
      'A': 'HTTP',
      'B': 'SMTP',
      'C': 'DNP3',
      'D': 'FTP',
    },
    correta: 'C',
    dificuldade: 'Difícil',
  ),
  Pergunta(
    enunciado: 'Na eletrônica digital, qual porta lógica retorna nível lógico 1 apenas quando todas as suas entradas são 1?',
    alternativas: {
      'A': 'OR',
      'B': 'XOR',
      'C': 'NAND',
      'D': 'AND',
    },
    correta: 'D',
    dificuldade: 'Difícil',
  ),
  Pergunta(
    enunciado: 'Em um transformador ideal abaixador de tensão, ao reduzir a tensão no secundário, o que ocorre com a corrente no secundário em relação ao primário?',
    alternativas: {
      'A': 'Aumenta na mesma proporção',
      'B': 'Diminui na mesma proporção',
      'C': 'Permanece idêntica à do primário',
      'D': 'Torna-se nula',
    },
    correta: 'A',
    dificuldade: 'Difícil',
  ),
];