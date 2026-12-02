import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_corleone/config.dart';

class TrilogyPage extends StatefulWidget {
  const TrilogyPage({super.key});

  @override
  State<TrilogyPage> createState() => _TrilogyPageState();
}

class _TrilogyPageState extends State<TrilogyPage> {
  int _filmeSelecionado = 0;
  final Map<int, double> _notas = {};

  static const _filmes = <_Filme>[
    _Filme(
      titulo: 'The Godfather',
      ano: '1972',
      poster: 'assets/images/poster-1.jpg',
      indice: 0,
    ),
    _Filme(
      titulo: 'The Godfather Part II',
      ano: '1974',
      poster: 'assets/images/poster-2.jpg',
      indice: 1,
    ),
    _Filme(
      titulo: 'The Godfather Part III',
      ano: '1990',
      poster: 'assets/images/poster-3.jpg',
      indice: 2,
    ),
  ];

  void _selecionarFilme(int indice) {
    setState(() => _filmeSelecionado = indice);
  }

  @override
  void initState() {
    super.initState();
    _carregarNotas();
  }

  Future<void> _carregarNotas() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      for (var indice = 0; indice < 3; indice++) {
        final nota = prefs.getDouble('trilogy_rating_$indice');
        if (nota != null) _notas[indice] = nota;
      }
    });
  }

  Future<void> _salvarNota(int indice, double nota) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('trilogy_rating_$indice', nota);
  }

  Future<void> _abrirAvaliacao() async {
    var notaAtual = _notas[_filmeSelecionado] ?? 5.0;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: corSuperficie,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (modalContext) {
        return StatefulBuilder(
          builder: (modalContext, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 42,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 18),
                      decoration: BoxDecoration(
                        color: corBorda,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Text(
                      _filmes[_filmeSelecionado].titulo,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: corDouradoLogo,
                        fontFamily: 'serif',
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      notaAtual.toStringAsFixed(1).replaceAll('.', ','),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: corTexto,
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Slider(
                      value: notaAtual,
                      min: 0,
                      max: 10,
                      divisions: 20,
                      activeColor: corPrincipal,
                      inactiveColor: corBorda,
                      onChanged: (valor) {
                        setModalState(() => notaAtual = valor);
                      },
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () async {
                        await _salvarNota(_filmeSelecionado, notaAtual);

                        if (!mounted) return;
                        setState(() {
                          _notas[_filmeSelecionado] = notaAtual;
                        });

                        if (modalContext.mounted) {
                          Navigator.pop(modalContext);
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: corSuperficie,
                            content: Text(
                              '${_filmes[_filmeSelecionado].titulo} avaliado com ${notaAtual.toStringAsFixed(1).replaceAll('.', ',')}',
                              style: const TextStyle(color: corTexto),
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: corPrincipal,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'CONFIRMAR NOTA',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.sizeOf(context).width;
    final isDesktop = largura >= 900;

    return Scaffold(
      backgroundColor: corFundoApp,
      appBar: AppBar(
        backgroundColor: corFundoApp,
        surfaceTintColor: Colors.transparent,
        foregroundColor: corTexto,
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
                    'TRILOGIA',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: corDouradoLogo,
                      fontFamily: 'Corleone',
                      fontSize: 52,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 4,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Divider(color: corPrincipal, thickness: 1),
                  const SizedBox(height: 30),
                  const _SecaoTitulo(titulo: 'AVALIADOS'),
                  const SizedBox(height: 18),
                  if (_notas.isEmpty)
                    const _EstadoVazio(mensagem: 'Nenhum filme avaliado')
                  else
                    _ListaPosteres(
                      filmes: _filmes.where((filme) {
                        return _notas.containsKey(filme.indice);
                      }).toList(),
                      notas: _notas,
                      filmeSelecionado: _filmeSelecionado,
                      onSelecionar: _selecionarFilme,
                      isDesktop: isDesktop,
                    ),
                  const SizedBox(height: 34),
                  const _SecaoTitulo(titulo: 'NÃO AVALIADOS'),
                  const SizedBox(height: 18),
                  if (_notas.length == _filmes.length)
                    const _EstadoVazio(
                        mensagem: 'Todos os filmes foram avaliados')
                  else
                    _ListaPosteres(
                      filmes: _filmes.where((filme) {
                        return !_notas.containsKey(filme.indice);
                      }).toList(),
                      notas: _notas,
                      filmeSelecionado: _filmeSelecionado,
                      onSelecionar: _selecionarFilme,
                      isDesktop: isDesktop,
                    ),
                  const SizedBox(height: 30),
                  Center(
                    child: SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _abrirAvaliacao,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: corPrincipal,
                          foregroundColor: Colors.black,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 42),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'AVALIAR',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ),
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

class _Filme {
  final String titulo;
  final String ano;
  final String poster;
  final int indice;

  const _Filme({
    required this.titulo,
    required this.ano,
    required this.poster,
    required this.indice,
  });
}

class _SecaoTitulo extends StatelessWidget {
  const _SecaoTitulo({required this.titulo});

  final String titulo;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: corBorda)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            titulo,
            style: const TextStyle(
              color: corPrincipal,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
        ),
        Expanded(child: Container(height: 1, color: corBorda)),
      ],
    );
  }
}

class _EstadoVazio extends StatelessWidget {
  const _EstadoVazio({required this.mensagem});

  final String mensagem;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: corBorda),
        borderRadius: BorderRadius.circular(10),
        color: corSuperficie,
      ),
      child: Text(
        mensagem,
        style: const TextStyle(
          color: corTextoSecundario,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _ListaPosteres extends StatelessWidget {
  const _ListaPosteres({
    required this.filmes,
    required this.filmeSelecionado,
    required this.onSelecionar,
    required this.isDesktop,
    this.notas = const {},
  });

  final List<_Filme> filmes;
  final int filmeSelecionado;
  final ValueChanged<int> onSelecionar;
  final bool isDesktop;
  final Map<int, double> notas;

  @override
  Widget build(BuildContext context) {
    final alturaPoster = isDesktop ? 320.0 : 210.0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(filmes.length, (indice) {
        final filme = filmes[indice];
        final selecionado = filme.indice == filmeSelecionado;

        return Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isDesktop ? 12 : 5),
            child: GestureDetector(
              onTap: () => onSelecionar(filme.indice),
              onLongPress: () => Navigator.pushNamed(
                context,
                '/film-detail',
                arguments: filme.indice,
              ),
              child: Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    height: alturaPoster,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: selecionado ? corPrincipal : corBorda,
                        width: selecionado ? 2 : 1,
                      ),
                      boxShadow: selecionado
                          ? const [
                              BoxShadow(
                                color: Color(0x55000000),
                                blurRadius: 16,
                                offset: Offset(0, 8),
                              ),
                            ]
                          : null,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      filme.poster,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                      errorBuilder: (_, __, ___) => const Center(
                        child: Icon(
                          Icons.movie_outlined,
                          color: corDouradoLogo,
                          size: 48,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    filme.ano,
                    style: TextStyle(
                      color: selecionado ? corPrincipal : corTextoSecundario,
                      fontSize: isDesktop ? 14 : 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (notas.containsKey(filme.indice)) ...[
                    const SizedBox(height: 4),
                    Text(
                      '${notas[filme.indice]!.toStringAsFixed(1).replaceAll('.', ',')} / 10',
                      style: const TextStyle(
                        color: corPrincipal,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
