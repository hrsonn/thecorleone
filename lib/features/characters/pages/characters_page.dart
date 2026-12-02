import 'package:flutter/material.dart';
import 'package:the_corleone/config.dart';

class CharactersPage extends StatefulWidget {
  const CharactersPage({super.key});

  @override
  State<CharactersPage> createState() => _CharactersPageState();
}

class _CharactersPageState extends State<CharactersPage> {
  final _busca = TextEditingController();
  String _filme = 'Todos';

  static const _personagens = <_Personagem>[
    _Personagem(
      nome: 'Vito Corleone',
      ator: 'Marlon Brando / Robert De Niro',
      imagem: 'assets/images/don-vito-corleone.png',
      filmes: ['I', 'II'],
      descricao:
          'Patriarca da família Corleone, Vito é um homem respeitado, estratégico e influente. Conhecido como Don Corleone, construiu seu poder baseado na lealdade, nos negócios e nos laços familiares.',
    ),
    _Personagem(
      nome: 'Michael Corleone',
      ator: 'Al Pacino',
      imagem: 'assets/images/michael-corleone.jpg',
      filmes: ['I', 'II', 'III'],
      descricao:
          'O filho mais novo de Vito, inicialmente distante dos negócios da família. Ao longo da trilogia, transforma-se em um líder frio e calculista, assumindo o controle do império Corleone.',
    ),
    _Personagem(
      nome: 'Sonny Corleone',
      ator: 'James Caan',
      imagem: 'assets/images/sonny-corleone.jpg',
      filmes: ['I'],
      descricao:
          'Filho mais velho de Vito, conhecido por seu temperamento explosivo e personalidade impulsiva. Extremamente protetor com a família, sua intensidade frequentemente o leva a decisões precipitadas.',
    ),
    _Personagem(
      nome: 'Fredo Corleone',
      ator: 'John Cazale',
      imagem: 'assets/images/fredo-corleone.jpg',
      filmes: ['I', 'II'],
      descricao:
          'O segundo filho de Vito, marcado pela insegurança e pela constante busca por reconhecimento. Sua relação com os irmãos e sua posição dentro da família são fontes de conflitos.',
    ),
    _Personagem(
      nome: 'Tom Hagen',
      ator: 'Robert Duvall',
      imagem: 'assets/images/tom-hagen.jpg',
      filmes: ['I', 'II'],
      descricao:
          'Filho adotivo de Vito e conselheiro da família Corleone. Advogado inteligente e diplomático, atua como mediador e estrategista, sendo uma das figuras mais confiáveis da organização.',
    ),
  ];

  @override
  void dispose() {
    _busca.dispose();
    super.dispose();
  }

  List<_Personagem> get _personagensFiltrados {
    final termo = _busca.text.trim().toLowerCase();

    return _personagens.where((personagem) {
      final correspondeNome = termo.isEmpty ||
          personagem.nome.toLowerCase().contains(termo) ||
          personagem.ator.toLowerCase().contains(termo);
      final correspondeFilme =
          _filme == 'Todos' || personagem.filmes.contains(_filme);

      return correspondeNome && correspondeFilme;
    }).toList();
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
                    'PERSONAGENS',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: corDouradoLogo,
                      fontFamily: 'Corleone',
                      fontSize: 52,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Os nomes que moldaram o destino da família Corleone.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: corTextoSecundario,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Divider(color: corPrincipal, thickness: 1),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _busca,
                    onChanged: (_) => setState(() {}),
                    style: const TextStyle(color: corTexto),
                    decoration: InputDecoration(
                      hintText: 'Pesquisar personagem ou ator',
                      hintStyle: const TextStyle(color: corTextoSecundario),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: corTextoSecundario,
                      ),
                      filled: true,
                      fillColor: corSuperficie,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: corBorda),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: corPrincipal,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: ['Todos', 'I', 'II', 'III'].map((filme) {
                      final selecionado = _filme == filme;

                      return ChoiceChip(
                        label:
                            Text(filme == 'Todos' ? 'Todos' : 'Filme $filme'),
                        selected: selecionado,
                        selectedColor: corPrincipal,
                        backgroundColor: corSuperficie,
                        side: const BorderSide(color: corBorda),
                        labelStyle: TextStyle(
                          color: selecionado ? Colors.black : corTexto,
                          fontWeight: FontWeight.w700,
                        ),
                        onSelected: (_) => setState(() => _filme = filme),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _personagensFiltrados.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isDesktop ? 3 : (largura >= 600 ? 3 : 2),
                      crossAxisSpacing: isDesktop ? 18 : 10,
                      mainAxisSpacing: isDesktop ? 18 : 12,
                      childAspectRatio: isDesktop ? 0.72 : 0.68,
                    ),
                    itemBuilder: (context, indice) {
                      return _CharacterCard(
                        personagem: _personagensFiltrados[indice],
                        onTap: () => showDialog<void>(
                          context: context,
                          builder: (_) => _CharacterDialog(
                            personagem: _personagensFiltrados[indice],
                          ),
                        ),
                      );
                    },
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

class _Personagem {
  final String nome;
  final String ator;
  final String imagem;
  final List<String> filmes;
  final String descricao;

  const _Personagem({
    required this.nome,
    required this.ator,
    required this.imagem,
    required this.filmes,
    required this.descricao,
  });
}

class _CharacterCard extends StatelessWidget {
  const _CharacterCard({required this.personagem, required this.onTap});

  final _Personagem personagem;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Ink(
        decoration: BoxDecoration(
          color: corSuperficie,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: corBorda),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(9),
                ),
                child: Image.asset(
                  personagem.imagem,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    personagem.nome,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: corDouradoLogo,
                      fontFamily: 'serif',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    personagem.ator,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: corTextoSecundario,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'FILME ${personagem.filmes.join(' • ')}',
                    style: const TextStyle(
                      color: corPrincipal,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    personagem.descricao,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: corTexto,
                      fontSize: 11,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CharacterDialog extends StatelessWidget {
  const _CharacterDialog({required this.personagem});

  final _Personagem personagem;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: corSuperficie,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: corBorda),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520, maxHeight: 650),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.asset(
                  personagem.imagem,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      personagem.nome,
                      style: const TextStyle(
                        color: corDouradoLogo,
                        fontFamily: 'serif',
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      personagem.ator,
                      style: const TextStyle(color: corTextoSecundario),
                    ),
                    const SizedBox(height: 16),
                    const Divider(color: corPrincipal),
                    const SizedBox(height: 12),
                    Text(
                      'Participação: Filme ${personagem.filmes.join(' • Filme ')}',
                      style: const TextStyle(
                        color: corPrincipal,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      personagem.descricao,
                      style: const TextStyle(
                        color: corTexto,
                        fontSize: 14,
                        height: 1.55,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        style:
                            TextButton.styleFrom(foregroundColor: corPrincipal),
                        child: const Text('FECHAR'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
