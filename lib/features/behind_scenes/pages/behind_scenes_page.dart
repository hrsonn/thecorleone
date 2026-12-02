import 'package:flutter/material.dart';
import 'package:the_corleone/config.dart';

class BehindScenesPage extends StatelessWidget {
  const BehindScenesPage({super.key});

  static const _bastidores = <String>[
    'assets/images/bastidores-1.jpg',
    'assets/images/bastidores-2.jpg',
    'assets/images/bastidores-3.jpg',
  ];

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
                    'BASTIDORES',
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
                    'BEHIND THE CAMERA',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: corTexto,
                      fontSize: 12,
                      letterSpacing: 5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Uma viagem pelos processos, escolhas e desafios que deram forma à trilogia O Poderoso Chefão.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: corTextoSecundario,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Divider(color: corPrincipal, thickness: 1),
                  const SizedBox(height: 34),
                  const _SectionHeading(
                    number: '01',
                    title: 'A criação da trilogia',
                  ),
                  const SizedBox(height: 22),
                  if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(flex: 6, child: _CreationText()),
                        const SizedBox(width: 36),
                        Expanded(
                          flex: 5,
                          child: _EditorialImage(
                            image: 'assets/images/bastidores-1.jpg',
                            caption: 'Produção e criação da saga Corleone',
                          ),
                        ),
                      ],
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _CreationText(),
                        const SizedBox(height: 22),
                        const _EditorialImage(
                          image: 'assets/images/bastidores-1.jpg',
                          caption: 'Produção e criação da saga Corleone',
                        ),
                      ],
                    ),
                  const SizedBox(height: 42),
                  const Divider(color: corBorda, thickness: 1),
                  const SizedBox(height: 34),
                  const _SectionHeading(
                    number: '02',
                    title: 'Por trás das câmeras',
                  ),
                  const SizedBox(height: 22),
                  if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 5,
                          child: const _EditorialImage(
                            image: 'assets/images/bastidores-2.jpg',
                            caption: 'Direção, elenco e preparação das cenas',
                          ),
                        ),
                        const SizedBox(width: 36),
                        const Expanded(flex: 6, child: _BehindCameraText()),
                      ],
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _EditorialImage(
                          image: 'assets/images/bastidores-2.jpg',
                          caption: 'Direção, elenco e preparação das cenas',
                        ),
                        const SizedBox(height: 22),
                        const _BehindCameraText(),
                      ],
                    ),
                  const SizedBox(height: 42),
                  const Divider(color: corBorda, thickness: 1),
                  const SizedBox(height: 34),
                  const _SectionHeading(
                    number: '03',
                    title: 'A arte do cinema',
                  ),
                  const SizedBox(height: 22),
                  const _CinematicArtText(),
                  const SizedBox(height: 34),
                  const _SectionHeading(
                    number: '04',
                    title: 'Curiosidades',
                  ),
                  const SizedBox(height: 20),
                  const _Curiosities(),
                  const SizedBox(height: 42),
                  const Divider(color: corBorda, thickness: 1),
                  const SizedBox(height: 34),
                  const _SectionHeading(
                    number: '05',
                    title: 'Galeria histórica',
                  ),
                  const SizedBox(height: 22),
                  _HistoricalGallery(isDesktop: isDesktop),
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

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.number, required this.title});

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
              fontFamily: 'serif',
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

class _CreationText extends StatelessWidget {
  const _CreationText();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Do livro ao cinema',
          style: TextStyle(
            color: corDouradoLogo,
            fontFamily: 'serif',
            fontSize: 21,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 14),
        Text(
          'O Poderoso Chefão nasceu da adaptação do romance homônimo de Mario Puzo, publicado em 1969. Francis Ford Coppola assumiu a direção e, ao lado de Puzo, desenvolveu um roteiro que levou à tela não apenas um drama criminal, mas uma história sobre família, poder e sucessão.',
          style: TextStyle(
            color: corTextoSecundario,
            fontSize: 15,
            height: 1.75,
          ),
        ),
        SizedBox(height: 14),
        Text(
          'Estreado em 1972, o primeiro filme estabeleceu o universo visual e emocional da saga. O segundo capítulo, lançado em 1974, ampliou essa narrativa por meio de uma estrutura paralela sobre Vito e Michael Corleone. O terceiro filme, de 1990, fechou a história refletindo sobre legado, culpa e tentativa de redenção.',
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

class _BehindCameraText extends StatelessWidget {
  const _BehindCameraText();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _EditorialTitle('Direção e interpretação'),
        SizedBox(height: 12),
        Text(
          'Francis Ford Coppola conduziu a produção com atenção ao comportamento, aos silêncios e à tensão entre os personagens. O elenco passou por um processo cuidadoso de construção dramática, resultando em interpretações discretas e intensas.',
          style: TextStyle(
            color: corTextoSecundario,
            fontSize: 15,
            height: 1.75,
          ),
        ),
        SizedBox(height: 14),
        Text(
          'Locações, cenografia e figurinos foram utilizados para acompanhar a evolução da família ao longo dos anos. A passagem do tempo aparece não apenas pela narrativa, mas também pela transformação dos ambientes e das pessoas.',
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

class _CinematicArtText extends StatelessWidget {
  const _CinematicArtText();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: const [
        _EditorialTitle('Fotografia, luz e direção de arte'),
        SizedBox(height: 12),
        Text(
          'O diretor de fotografia Gordon Willis criou uma linguagem visual marcada por ambientes escuros, luzes recortadas e um uso expressivo das sombras. Essa estética ajudou a tornar o primeiro filme especialmente característico e influenciou produções posteriores.',
          style: TextStyle(
            color: corTextoSecundario,
            fontSize: 15,
            height: 1.75,
          ),
        ),
        SizedBox(height: 14),
        Text(
          'Os interiores amplos, a direção de arte, os objetos e o uso controlado da cor reforçam hierarquia, isolamento e poder. A trilha de Nino Rota contribuiu com um tema melancólico que atravessa a saga e acompanha a transformação da família.',
          style: TextStyle(
            color: corTextoSecundario,
            fontSize: 15,
            height: 1.75,
          ),
        ),
        SizedBox(height: 18),
        _EditorialImage(
          image: 'assets/images/bastidores-3.jpg',
          caption: 'Imagem histórica dos bastidores da trilogia',
        ),
      ],
    );
  }
}

class _EditorialTitle extends StatelessWidget {
  const _EditorialTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: corDouradoLogo,
        fontFamily: 'serif',
        fontSize: 21,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _Curiosities extends StatelessWidget {
  const _Curiosities();

  @override
  Widget build(BuildContext context) {
    const itens = <String>[
      'A trilogia acompanha a evolução da família Corleone em diferentes períodos históricos, fazendo da passagem do tempo um elemento central da narrativa.',
      'A fotografia de Gordon Willis ficou conhecida pela capacidade de manter rostos, objetos e ambientes parcialmente envolvidos por sombras.',
      'A estrutura do segundo filme combina uma linha narrativa contemporânea à ascensão de Vito Corleone no passado.',
    ];

    return Column(
      children: itens
          .map(
            (texto) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Icon(
                      Icons.circle,
                      size: 5,
                      color: corPrincipal,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      texto,
                      style: const TextStyle(
                        color: corTextoSecundario,
                        fontSize: 15,
                        height: 1.65,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _HistoricalGallery extends StatelessWidget {
  const _HistoricalGallery({required this.isDesktop});

  final bool isDesktop;

  static const _legendas = <String>[
    'A ambientação visual da família Corleone.',
    'Direção e preparação das cenas.',
    'Registros históricos dos bastidores da trilogia.',
  ];

  @override
  Widget build(BuildContext context) {
    final imagens = BehindScenesPage._bastidores;

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(imagens.length, (indice) {
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                right: indice < imagens.length - 1 ? 12 : 0,
                left: indice > 0 ? 12 : 0,
              ),
              child: _GalleryImage(
                image: imagens[indice],
                caption: _legendas[indice],
              ),
            ),
          );
        }),
      );
    }

    return Column(
      children: List.generate(imagens.length, (indice) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: _GalleryImage(
            image: imagens[indice],
            caption: _legendas[indice],
          ),
        );
      }),
    );
  }
}

class _GalleryImage extends StatelessWidget {
  const _GalleryImage({required this.image, required this.caption});

  final String image;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GestureDetector(
          onTap: () => showDialog<void>(
            context: context,
            builder: (_) => Dialog(
              backgroundColor: Colors.black,
              insetPadding: const EdgeInsets.all(16),
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: Image.asset(image, fit: BoxFit.contain),
              ),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (_, __, ___) => const ColoredBox(
                  color: corSuperficie,
                  child: Center(
                    child: Icon(
                      Icons.photo_camera_outlined,
                      color: corDouradoLogo,
                      size: 48,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          caption,
          style: const TextStyle(
            color: corTextoSecundario,
            fontSize: 11,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class _EditorialImage extends StatelessWidget {
  const _EditorialImage({required this.image, required this.caption});

  final String image;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: AspectRatio(
            aspectRatio: 4 / 3,
            child: Image.asset(
              image,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (_, __, ___) => const ColoredBox(
                color: corSuperficie,
                child: Center(
                  child: Icon(
                    Icons.photo_camera_outlined,
                    color: corDouradoLogo,
                    size: 48,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          caption,
          style: const TextStyle(
            color: corTextoSecundario,
            fontSize: 11,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
