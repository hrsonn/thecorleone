import 'package:flutter/material.dart';
import 'package:the_corleone/config.dart';

class FilmDetailPage extends StatelessWidget {
  const FilmDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final filme = ModalRoute.of(context)?.settings.arguments;
    final indice = filme is int ? filme.clamp(0, 2) : 0;

    const filmes = <Map<String, String>>[
      {
        'titulo': 'The Godfather',
        'ano': '1972',
        'poster': 'assets/images/poster-1.jpg',
        'sinopse':
            'A trajetória da família Corleone passa a ser liderada por Michael, que assume responsabilidades antes distantes de seus planos pessoais.',
      },
      {
        'titulo': 'The Godfather Part II',
        'ano': '1974',
        'poster': 'assets/images/poster-2.jpg',
        'sinopse':
            'A ascensão de Vito Corleone se alterna com a consolidação do poder de Michael, em uma narrativa sobre família, ambição e consequências.',
      },
      {
        'titulo': 'The Godfather Part III',
        'ano': '1990',
        'poster': 'assets/images/poster-3.jpg',
        'sinopse':
            'Envelhecido, Michael tenta afastar a família dos negócios criminosos e buscar redenção, enfrentando as consequências de seu passado.',
      },
    ];

    final dados = filmes[indice];
    final largura = MediaQuery.sizeOf(context).width;
    final isDesktop = largura >= 900;

    return Scaffold(
      backgroundColor: corFundoApp,
      appBar: AppBar(
        backgroundColor: corFundoApp,
        foregroundColor: corTexto,
        title: const Text(
          'THE CORLEONE',
          style: TextStyle(
            color: corDouradoLogo,
            fontFamily: 'Corleone',
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isDesktop ? 48 : 20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 950),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 330,
                        child: Image.asset(
                          dados['poster']!,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(width: 36),
                      Expanded(child: _conteudoFilme(dados)),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AspectRatio(
                        aspectRatio: 3 / 4,
                        child: Image.asset(
                          dados['poster']!,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _conteudoFilme(dados),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _conteudoFilme(Map<String, String> dados) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          dados['titulo']!,
          style: const TextStyle(
            color: corDouradoLogo,
            fontFamily: 'Corleone',
            fontSize: 42,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          dados['ano']!,
          style: const TextStyle(
            color: corPrincipal,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 18),
        const Divider(color: corPrincipal),
        const SizedBox(height: 18),
        Text(
          dados['sinopse']!,
          style: const TextStyle(
            color: corTextoSecundario,
            fontSize: 16,
            height: 1.7,
          ),
        ),
      ],
    );
  }
}
