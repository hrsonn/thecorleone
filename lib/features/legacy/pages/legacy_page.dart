import 'package:flutter/material.dart';
import 'package:the_corleone/config.dart';

class LegacyPage extends StatelessWidget {
  const LegacyPage({super.key});

  static const _bannerLegacy = 'assets/images/banner-legacy.jpg';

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
                    'LEGADO',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: corDouradoLogo,
                      fontFamily: 'Corleone',
                      fontSize: 52,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'A LEGACY BEYOND THE SCREEN',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: corTexto,
                      fontSize: 12,
                      letterSpacing: 5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Divider(color: corPrincipal, thickness: 1),
                  const SizedBox(height: 30),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: AspectRatio(
                      aspectRatio: isDesktop ? 16 / 7 : 4 / 3,
                      child: Image.asset(
                        _bannerLegacy,
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                        errorBuilder: (_, __, ___) => const ColoredBox(
                          color: corSuperficie,
                          child: Center(
                            child: Icon(
                              Icons.movie_outlined,
                              color: corDouradoLogo,
                              size: 64,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 34),
                  const _LegacySectionHeading(
                    number: '01',
                    title: 'O legado cinematográfico',
                  ),
                  const SizedBox(height: 20),
                  const _LegacyIntroduction(),
                  const SizedBox(height: 42),
                  const Divider(color: corBorda, thickness: 1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LegacySectionHeading extends StatelessWidget {
  const _LegacySectionHeading({required this.number, required this.title});

  final String number;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          number,
          style: const TextStyle(
            color: corPrincipal,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: corTexto,
              fontFamily: 'Corleone',
              fontSize: 25,
              height: 1.2,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _LegacyIntroduction extends StatelessWidget {
  const _LegacyIntroduction();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Uma história que permaneceu além da tela',
          style: TextStyle(
            color: corDouradoLogo,
            fontFamily: 'Corleone',
            fontSize: 23,
            height: 1.25,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 16),
        Text(
          'A trilogia O Poderoso Chefão tornou-se uma das narrativas mais influentes da história do cinema. Além de acompanhar a trajetória da família Corleone, os filmes exploram temas universais como poder, família, lealdade, ambição e consequência.',
          style: TextStyle(
            color: corTextoSecundario,
            fontSize: 15,
            height: 1.75,
          ),
        ),
        SizedBox(height: 14),
        Text(
          'Seu legado ultrapassa o gênero de gângster. A obra influenciou gerações de cineastas, a forma de representar organizações criminosas e a maneira como o cinema constrói personagens marcados por conflito moral e transformação.',
          style: TextStyle(
            color: corTextoSecundario,
            fontSize: 15,
            height: 1.75,
          ),
        ),
      ],
    );
  }
}
