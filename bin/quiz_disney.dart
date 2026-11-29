import 'dart:io';
import 'package:quiz_disney/quiz_disney.dart';

void main() {
  final ranking = <Resultado>[];
  var jogarDeNovo = 's';

  print('=== QUIZ DISNEY ===');
  print('Bem-vindo(a)! Vamos testar o que você sabe.');

  while (jogarDeNovo == 's') {
    stdout.write('\nQual é o seu nome? ');
    final nome = stdin.readLineSync() ?? '';
    final nivel = lerNivel();
    final lista = nivel == 'Fácil' ? perguntasFaceis : perguntasMedias;
    var acertos = 0;

    for (final pergunta in lista) {
      mostrarPergunta(pergunta);
      final resposta = lerResposta();

      if (resposta == pergunta.correta) {
        acertos++;
        print('Parabéns, $nome, você acertou!');
      } else {
        final posicao = letras.indexOf(pergunta.correta);
        print('Errou! A certa era ${pergunta.correta}) '
            '${pergunta.opcoes[posicao]}');
      }
    }

    print('\n$nome, você acertou $acertos de ${lista.length}.');

    if (acertos == lista.length) {
      print('Perfeito! Você é especialista em Disney!');
    } else if (acertos >= 3) {
      print('Muito bem!');
    } else {
      print('Que tal rever os filmes e tentar de novo?');
    }

    ranking.add(Resultado(nome, acertos, nivel));
    mostrarRanking(ranking);

    stdout.write('\nJogar de novo? (s/n): ');
    jogarDeNovo = (stdin.readLineSync() ?? '').trim().toLowerCase();
  }

  print('Obrigado por jogar!');
}