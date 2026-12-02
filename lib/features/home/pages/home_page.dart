import 'package:flutter/material.dart';
import 'package:the_corleone/config.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: corFundoApp,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _HomeHero()),
        ],
      ),
    );
  }
}

class _HomeHero extends StatelessWidget {
  const _HomeHero();

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    return Stack(
      children: [
        Container(
          height: isDesktop ? 720 : 620,
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(imgFundoLogin),
              fit: BoxFit.cover,
              alignment: Alignment.center,
              colorFilter: ColorFilter.mode(
                Color(0x99000000),
                BlendMode.darken,
              ),
            ),
          ),
        ),
        Container(
          height: isDesktop ? 720 : 620,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xB0000000), Color(0x66000000), corFundoApp],
              stops: [0.0, 0.58, 1.0],
            ),
          ),
        ),
        const _HomeHeader(),
        Positioned.fill(
          top: 110,
          child: Align(
            alignment: Alignment.center,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? 48 : 24,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: isDesktop
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.center,
                  children: [
                    Text(
                      nomeApp.toUpperCase(),
                      textAlign: isDesktop ? TextAlign.start : TextAlign.center,
                      style: TextStyle(
                        color: corDouradoLogo,
                        fontSize: isDesktop ? 72 : 42,
                        height: 0.95,
                        fontFamily: 'serif',
                        fontWeight: FontWeight.w600,
                        letterSpacing: isDesktop ? 7 : 3,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'THE CINEMATIC LEGACY',
                      textAlign: isDesktop ? TextAlign.start : TextAlign.center,
                      style: TextStyle(
                        color: corTexto,
                        fontSize: isDesktop ? 16 : 12,
                        letterSpacing: isDesktop ? 8 : 4,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 28),
                    const SizedBox(
                      width: 70,
                      child: Divider(
                        color: corPrincipal,
                        thickness: 2,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Uma história. Três filmes. Um legado.',
                      textAlign: isDesktop ? TextAlign.start : TextAlign.center,
                      style: TextStyle(
                        color: corTexto,
                        fontSize: isDesktop ? 30 : 23,
                        height: 1.25,
                        fontFamily: 'serif',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: isDesktop ? 520 : double.infinity,
                      child: Text(
                        'Uma exposição digital sobre poder, família e destino na trilogia que marcou a história do cinema.',
                        textAlign:
                            isDesktop ? TextAlign.start : TextAlign.center,
                        style: TextStyle(
                          color: corTextoSecundario,
                          fontSize: isDesktop ? 17 : 15,
                          height: 1.55,
                        ),
                      ),
                    ),
                    const SizedBox(height: 34),
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/trilogy'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: corPrincipal,
                        foregroundColor: Colors.black,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 18,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Explorar a trilogia',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  static const _links = <String, String>{
    'Início': '/home',
    'Trilogia': '/trilogy',
    'Personagens': '/characters',
    'O Cineasta': '/director',
    'Bastidores': '/behind-scenes',
    'Legado': '/legacy',
    'Gerenciar': '/personagens-admin',
    'Relatório': '/personagens-report',
  };

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Container(
            height: 78,
            margin: EdgeInsets.symmetric(horizontal: isDesktop ? 24 : 16),
            padding: EdgeInsets.symmetric(horizontal: isDesktop ? 18 : 12),
            decoration: BoxDecoration(
              color: const Color(0xCC111111),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: corBorda.withValues(alpha: 0.7)),
            ),
            child: Row(
              children: [
                Image.asset(
                  logo,
                  height: 50,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.movie,
                    color: corDouradoLogo,
                  ),
                ),
                const SizedBox(width: 8),
                if (isDesktop)
                  const Text(
                    'THE CORLEONE',
                    style: TextStyle(
                      color: corTexto,
                      fontFamily: 'serif',
                      fontSize: 14,
                      letterSpacing: 1.8,
                    ),
                  ),
                const Spacer(),
                if (isDesktop)
                  Row(
                    children: _links.entries
                        .map(
                          (link) => Padding(
                            padding: const EdgeInsets.only(left: 16),
                            child: TextButton(
                              onPressed: () => Navigator.pushNamed(
                                context,
                                link.value,
                              ),
                              style: TextButton.styleFrom(
                                foregroundColor: corTextoSecundario,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 8,
                                ),
                              ),
                              child: Text(
                                link.key,
                                style: const TextStyle(
                                  fontSize: 12,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  )
                else
                  PopupMenuButton<String>(
                    tooltip: 'Abrir menu',
                    color: corSuperficie,
                    icon: const Icon(Icons.menu, color: corPrincipal),
                    onSelected: (route) => Navigator.pushNamed(context, route),
                    itemBuilder: (context) => _links.entries
                        .map(
                          (link) => PopupMenuItem<String>(
                            value: link.value,
                            child: Text(
                              link.key,
                              style: const TextStyle(color: corTexto),
                            ),
                          ),
                        )
                        .toList(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
