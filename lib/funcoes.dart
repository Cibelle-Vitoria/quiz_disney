import 'dart:io';
import 'pergunta.dart';

const letras = ['A', 'B', 'C', 'D'];

class Resultado {
  final String nome;
  final int acertos;
  final String nivel;

  Resultado(this.nome, this.acertos, this.nivel);
}

void mostrarPergunta(Pergunta pergunta) {
  print('\n${pergunta.enunciado}');
  for (var i = 0; i < 4; i++) {
    print('${letras[i]}) ${pergunta.opcoes[i]}');
  }
}

String? validarResposta(String texto) {
  final letra = texto.trim().toUpperCase();
  if (letras.contains(letra)) {
    return letra;
  }
  return null;
}

String lerResposta() {
  while (true) {
    stdout.write('Sua resposta: ');
    final letra = validarResposta(stdin.readLineSync() ?? '');
    if (letra != null) {
      return letra;
    }
    print('Digite apenas A, B, C ou D.');
  }
}

String lerNivel() {
  while (true) {
    stdout.write('Escolha o nível (1 - Fácil, 2 - Médio): ');
    final opcao = (stdin.readLineSync() ?? '').trim();
    if (opcao == '1') return 'Fácil';
    if (opcao == '2') return 'Médio';
    print('Digite 1 ou 2.');
  }
}

void mostrarRanking(List<Resultado> ranking) {
  ranking.sort((a, b) => b.acertos.compareTo(a.acertos));
  print('\n=== RANKING ===');
  for (var i = 0; i < ranking.length; i++) {
    final r = ranking[i];
    print('${i + 1}º ${r.nome} - ${r.acertos} acertos (${r.nivel})');
  }
}