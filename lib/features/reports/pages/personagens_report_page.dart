import 'package:flutter/material.dart';
import 'package:the_corleone/config.dart';

import '../../characters/models/personagem.dart';
import '../../characters/services/personagem_service.dart';

class PersonagensReportPage extends StatefulWidget {
  const PersonagensReportPage({super.key});

  @override
  State<PersonagensReportPage> createState() => _PersonagensReportPageState();
}

class _PersonagensReportPageState extends State<PersonagensReportPage> {
  final _service = PersonagemService();
  List<Personagem> _personagens = [];
  String _filme = 'Todos';
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final personagens = await _service.carregar();
    if (!mounted) return;

    setState(() {
      _personagens = personagens;
      _carregando = false;
    });
  }

  List<Personagem> get _filtrados {
    if (_filme == 'Todos') return _personagens;
    return _personagens.where((item) => item.filmes.contains(_filme)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.sizeOf(context).width;

    final filmesI =
        _filtrados.where((item) => item.filmes.contains('I')).length;
    final filmesII =
        _filtrados.where((item) => item.filmes.contains('II')).length;
    final filmesIII =
        _filtrados.where((item) => item.filmes.contains('III')).length;

    final nucleos = <String, int>{};
    for (final item in _filtrados) {
      nucleos[item.nucleo] = (nucleos[item.nucleo] ?? 0) + 1;
    }

    return Scaffold(
      backgroundColor: corFundoApp,
      appBar: AppBar(
        backgroundColor: corFundoApp,
        foregroundColor: corTexto,
        title: const Text(
          'RELATÓRIO DE PERSONAGENS',
          style: TextStyle(
            color: corDouradoLogo,
            fontFamily: 'Corleone',
          ),
        ),
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: EdgeInsets.all(largura >= 900 ? 32 : 16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: ['Todos', 'I', 'II', 'III'].map((filme) {
                          return ChoiceChip(
                            label: Text(
                                filme == 'Todos' ? 'Todos' : 'Filme $filme'),
                            selected: _filme == filme,
                            selectedColor: corPrincipal,
                            backgroundColor: corSuperficie,
                            onSelected: (_) => setState(() => _filme = filme),
                            labelStyle: TextStyle(
                              color: _filme == filme ? Colors.black : corTexto,
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      _indicador(
                          'TOTAL DE PERSONAGENS', '${_filtrados.length}'),
                      const SizedBox(height: 10),
                      _indicador('PARTICIPAM NO FILME I', '$filmesI'),
                      const SizedBox(height: 10),
                      _indicador('PARTICIPAM NO FILME II', '$filmesII'),
                      const SizedBox(height: 10),
                      _indicador('PARTICIPAM NO FILME III', '$filmesIII'),
                      const SizedBox(height: 24),
                      const Text(
                        'PERSONAGENS POR NÚCLEO',
                        style: TextStyle(
                          color: corDouradoLogo,
                          fontFamily: 'Corleone',
                          fontSize: 24,
                        ),
                      ),
                      const SizedBox(height: 12),
                      for (final entrada in nucleos.entries)
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: corSuperficie,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: corBorda),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  entrada.key,
                                  style: const TextStyle(color: corTexto),
                                ),
                              ),
                              Text(
                                '${entrada.value}',
                                style: const TextStyle(
                                  color: corPrincipal,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _indicador(String titulo, String valor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: corSuperficie,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: corBorda),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              titulo,
              style: const TextStyle(
                color: corTextoSecundario,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            valor,
            style: const TextStyle(
              color: corPrincipal,
              fontFamily: 'Corleone',
              fontSize: 32,
            ),
          ),
        ],
      ),
    );
  }
}
