import 'package:flutter/material.dart';
import 'package:the_corleone/config.dart';

class DirectorPage extends StatefulWidget {
  const DirectorPage({super.key});

  static const _imagemCoppola = 'assets/images/coppola.jpg';

  @override
  State<DirectorPage> createState() => _DirectorPageState();
}

class _DirectorPageState extends State<DirectorPage> {
  final _comentarioController = TextEditingController();
  final List<String> _comentarios = [];

  @override
  void dispose() {
    _comentarioController.dispose();
    super.dispose();
  }

  void _adicionarComentario() {
    final comentario = _comentarioController.text.trim();
    if (comentario.isEmpty) return;

    setState(() {
      _comentarios.insert(0, comentario);
      _comentarioController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.sizeOf(context).width;
    final isDesktop = largura >= 900;

    return Scaffold(
      backgroundColor: corFundoApp,
      appBar: AppBar(
        backgroundColor: corFundoApp,
        foregroundColor: corTexto,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          tooltip: 'Voltar',
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        title: const Text(
          'THE CORLEONE',
          style: TextStyle(
            color: corDouradoLogo,
            fontFamily: 'serif',
            fontSize: 14,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            isDesktop ? 48 : 20,
            24,
            isDesktop ? 48 : 20,
            40,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Francis F. Coppola',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: corDouradoLogo,
                      fontFamily: 'Corleone',
                      fontSize: 52,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Divider(color: corPrincipal, thickness: 1),
                  const SizedBox(height: 30),
                  if (isDesktop)
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 4, child: _CoppolaPortrait()),
                        SizedBox(width: 36),
                        Expanded(flex: 6, child: _CoppolaIntroduction()),
                      ],
                    )
                  else
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _CoppolaPortrait(),
                        SizedBox(height: 24),
                        _CoppolaIntroduction(),
                      ],
                    ),
                  const SizedBox(height: 40),
                  Text(
                    'Comentários',
                    style: TextStyle(
                      color: corDouradoLogo,
                      fontFamily: 'serif',
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (final comentario in _comentarios) ...[
                    _ComentarioWidget(comentario: comentario),
                    const SizedBox(height: 12),
                  ],
                  const SizedBox(height: 12),
                  _AdicionarComentarioWidget(
                    controller: _comentarioController,
                    onEnviar: _adicionarComentario,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CoppolaPortrait extends StatelessWidget {
  const _CoppolaPortrait();

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxHeight: 520),
      decoration: BoxDecoration(
        color: corSuperficie,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: corBorda),
      ),
      clipBehavior: Clip.antiAlias,
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: Image.asset(
          DirectorPage._imagemCoppola,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          errorBuilder: (_, __, ___) => const Center(
            child: Icon(
              Icons.person_outline,
              color: corDouradoLogo,
              size: 64,
            ),
          ),
        ),
      ),
    );
  }
}

class _CoppolaIntroduction extends StatelessWidget {
  const _CoppolaIntroduction();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Cineasta e autor de uma das trilogias mais influentes do cinema.',
          style: TextStyle(
            color: corTexto,
            fontFamily: 'serif',
            fontSize: 24,
            height: 1.25,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 18),
        Text(
          'Francis Ford Coppola é diretor, produtor e roteirista norte-americano. Sua carreira é marcada por obras de forte identidade visual e temática, nas quais família, poder, ambição e culpa ocupam um lugar central.',
          style: TextStyle(
            color: corTextoSecundario,
            fontSize: 15,
            height: 1.65,
          ),
        ),
        SizedBox(height: 14),
        Text(
          'Criador da trilogia O Poderoso Chefão, Coppola transformou a adaptação do romance de Mario Puzo em uma saga cinematográfica que redefine o gênero do crime e permanece como referência cultural ao redor do mundo.',
          style: TextStyle(
            color: corTextoSecundario,
            fontSize: 15,
            height: 1.65,
          ),
        ),
        SizedBox(height: 14),
        Text.rich(
          TextSpan(
            style: TextStyle(
              color: corTextoSecundario,
              fontSize: 15,
              height: 1.65,
            ),
            children: [
              TextSpan(
                text:
                    'Francis Ford Coppola construiu uma carreira marcada por importantes reconhecimentos internacionais, conquistando ',
              ),
              TextSpan(
                text: 'cinco Oscars competitivos',
                style: TextStyle(fontWeight: FontWeight.bold, color: corTexto),
              ),
              TextSpan(
                text: ', incluindo Melhor Roteiro Adaptado por ',
              ),
              TextSpan(
                text: 'Patton',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              TextSpan(text: ' e '),
              TextSpan(
                text: 'O Poderoso Chefão',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              TextSpan(
                text:
                    ', além de Melhor Filme, Melhor Direção e Melhor Roteiro Adaptado por ',
              ),
              TextSpan(
                text: 'O Poderoso Chefão Parte II',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              TextSpan(
                text:
                    '. Também recebeu o Oscar honorário Irving G. Thalberg Memorial Award, três Globos de Ouro, um BAFTA de Melhor Direção por ',
              ),
              TextSpan(
                text: 'Apocalypse Now',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              TextSpan(
                text:
                    ' e importantes premiações no Festival de Cannes, incluindo a Palma de Ouro por ',
              ),
              TextSpan(
                text: 'Apocalypse Now',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              TextSpan(
                text:
                    '. Entre suas demais honrarias estão o Praemium Imperiale (2013), o Prêmio Princesa das Astúrias das Artes (2015) e o AFI Life Achievement Award (2025), uma das maiores homenagens à trajetória de um cineasta.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ComentarioWidget extends StatelessWidget {
  final String comentario;

  const _ComentarioWidget({required this.comentario});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: corSuperficie,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: corBorda),
      ),
      child: Text(
        comentario,
        style: TextStyle(
          color: corTexto,
          fontSize: 16,
          height: 1.5,
        ),
      ),
    );
  }
}

class _AdicionarComentarioWidget extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onEnviar;

  const _AdicionarComentarioWidget({
    required this.controller,
    required this.onEnviar,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Digite seu comentário...',
              hintStyle: TextStyle(color: corTextoSecundario),
              filled: true,
              fillColor: corSuperficie,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
            style: TextStyle(color: corTexto, fontSize: 16),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton(
          onPressed: onEnviar,
          style: ElevatedButton.styleFrom(
            backgroundColor: corDouradoLogo,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text(
            'Enviar',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
