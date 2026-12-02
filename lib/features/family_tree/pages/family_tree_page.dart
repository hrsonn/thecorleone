import 'package:flutter/material.dart';
import 'package:the_corleone/config.dart';

class FamilyTreePage extends StatelessWidget {
  const FamilyTreePage({super.key});

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.sizeOf(context).width;
    final isDesktop = largura >= 900;

    return Scaffold(
      backgroundColor: corFundoApp,
      appBar: AppBar(
        backgroundColor: corFundoApp,
        foregroundColor: corTexto,
        title: const Text(
          'ÁRVORE CORLEONE',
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
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'ÁRVORE DA FAMÍLIA',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: corDouradoLogo,
                    fontFamily: 'Corleone',
                    fontSize: 52,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 18),
                const Divider(color: corPrincipal),
                const SizedBox(height: 30),
                const _PessoaCard(
                  nome: 'Vito Corleone',
                  descricao: 'Patriarca e fundador do poder da família.',
                  imagem: 'assets/images/don-vito-corleone.png',
                ),
                const SizedBox(height: 18),
                const Icon(Icons.arrow_downward, color: corPrincipal),
                const SizedBox(height: 18),
                Wrap(
                  alignment: WrapAlignment.spaceEvenly,
                  runSpacing: 16,
                  spacing: 16,
                  children: const [
                    _PessoaCard(
                      nome: 'Sonny Corleone',
                      descricao: 'Filho mais velho de Vito.',
                      imagem: 'assets/images/sonny-corleone.jpg',
                      compacto: true,
                    ),
                    _PessoaCard(
                      nome: 'Fredo Corleone',
                      descricao: 'Segundo filho de Vito.',
                      imagem: 'assets/images/fredo-corleone.jpg',
                      compacto: true,
                    ),
                    _PessoaCard(
                      nome: 'Michael Corleone',
                      descricao: 'Filho mais novo e sucessor de Vito.',
                      imagem: 'assets/images/michael-corleone.jpg',
                      compacto: true,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const _PessoaCard(
                  nome: 'Tom Hagen',
                  descricao: 'Filho adotivo de Vito e conselheiro da família.',
                  imagem: 'assets/images/tom-hagen.jpg',
                  compacto: true,
                ),
                const SizedBox(height: 30),
                OutlinedButton(
                  onPressed: () => Navigator.pushNamed(context, '/characters'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: corPrincipal,
                    side: const BorderSide(color: corPrincipal),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('VER PERSONAGENS'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PessoaCard extends StatelessWidget {
  const _PessoaCard({
    required this.nome,
    required this.descricao,
    required this.imagem,
    this.compacto = false,
  });

  final String nome;
  final String descricao;
  final String imagem;
  final bool compacto;

  @override
  Widget build(BuildContext context) {
    final largura = compacto ? 280.0 : 420.0;

    return Container(
      width: largura,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: corSuperficie,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: corBorda),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: compacto ? 4 / 3 : 16 / 9,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(imagem, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            nome,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: corDouradoLogo,
              fontFamily: 'Corleone',
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            descricao,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: corTextoSecundario,
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
