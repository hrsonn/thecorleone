import 'package:flutter/material.dart';
import 'package:the_corleone/config.dart';

import '../models/personagem.dart';
import '../services/personagem_service.dart';

class PersonagensAdminPage extends StatefulWidget {
  const PersonagensAdminPage({super.key});

  @override
  State<PersonagensAdminPage> createState() => _PersonagensAdminPageState();
}

class _PersonagensAdminPageState extends State<PersonagensAdminPage> {
  final _service = PersonagemService();
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _atorController = TextEditingController();
  final _imagemController = TextEditingController();
  final _descricaoController = TextEditingController();

  String _nucleo = 'Família Corleone';
  final Set<String> _filmes = {};
  List<Personagem> _personagens = [];
  Personagem? _editando;
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _atorController.dispose();
    _imagemController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }

  Future<void> _carregar() async {
    final personagens = await _service.carregar();
    if (!mounted) return;

    setState(() {
      _personagens = personagens;
      _carregando = false;
    });
  }

  void _limparFormulario() {
    _formKey.currentState?.reset();
    _nomeController.clear();
    _atorController.clear();
    _imagemController.clear();
    _descricaoController.clear();

    setState(() {
      _editando = null;
      _nucleo = 'Família Corleone';
      _filmes.clear();
    });
  }

  void _prepararEdicao(Personagem personagem) {
    setState(() {
      _editando = personagem;
      _nomeController.text = personagem.nome;
      _atorController.text = personagem.ator;
      _imagemController.text = personagem.imagem;
      _descricaoController.text = personagem.descricao;
      _nucleo = personagem.nucleo;
      _filmes
        ..clear()
        ..addAll(personagem.filmes);
    });
  }

  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;

    if (_filmes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione pelo menos um filme.')),
      );
      return;
    }

    final id =
        _editando?.id ?? 'personagem_${DateTime.now().millisecondsSinceEpoch}';

    final personagem = Personagem(
      id: id,
      nome: _nomeController.text.trim(),
      ator: _atorController.text.trim(),
      imagem: _imagemController.text.trim().isEmpty
          ? 'assets/images/logo.png'
          : _imagemController.text.trim(),
      filmes: _filmes.toList()..sort(),
      nucleo: _nucleo,
      descricao: _descricaoController.text.trim(),
    );

    final estavaEditando = _editando != null;

    if (!estavaEditando) {
      await _service.cadastrar(personagem);
    } else {
      await _service.alterar(personagem);
    }

    _limparFormulario();
    await _carregar();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          estavaEditando ? 'Personagem atualizado.' : 'Personagem cadastrado.',
        ),
      ),
    );
  }

  Future<void> _excluir(Personagem personagem) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: corSuperficie,
        title: const Text(
          'Excluir personagem',
          style: TextStyle(color: corTexto),
        ),
        content: Text(
          'Deseja excluir ${personagem.nome}?',
          style: const TextStyle(color: corTextoSecundario),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: corPrincipal,
              foregroundColor: Colors.black,
            ),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    await _service.excluir(personagem.id);
    if (_editando?.id == personagem.id) _limparFormulario();
    await _carregar();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${personagem.nome} excluído.')),
    );
  }

  Future<void> _restaurar() async {
    await _service.restaurarIniciais();
    _limparFormulario();
    await _carregar();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Personagens iniciais restaurados.')),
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
        foregroundColor: corTexto,
        title: const Text(
          'GERENCIAR PERSONAGENS',
          style: TextStyle(
            color: corDouradoLogo,
            fontFamily: 'Corleone',
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Restaurar personagens iniciais',
            onPressed: _restaurar,
            icon: const Icon(Icons.restore),
          ),
        ],
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: EdgeInsets.all(isDesktop ? 32 : 16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: isDesktop
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 5, child: _buildFormulario()),
                            const SizedBox(width: 24),
                            Expanded(flex: 7, child: _buildLista()),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildFormulario(),
                            const SizedBox(height: 24),
                            _buildLista(),
                          ],
                        ),
                ),
              ),
            ),
    );
  }

  Widget _buildFormulario() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: corSuperficie,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: corBorda),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _editando == null ? 'NOVO PERSONAGEM' : 'ALTERAR PERSONAGEM',
              style: const TextStyle(
                color: corDouradoLogo,
                fontFamily: 'Corleone',
                fontSize: 28,
              ),
            ),
            const SizedBox(height: 18),
            _campo(_nomeController, 'Nome', 'Informe o nome'),
            const SizedBox(height: 12),
            _campo(_atorController, 'Ator', 'Informe o ator'),
            const SizedBox(height: 12),
            _campo(
              _imagemController,
              'Imagem (asset)',
              null,
              obrigatorio: false,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _nucleo,
              dropdownColor: corSuperficie,
              decoration: _decoracao('Núcleo'),
              style: const TextStyle(color: corTexto),
              items: const [
                'Família Corleone',
                'Consultoria',
                'Aliados',
                'Adversários',
              ]
                  .map(
                    (item) => DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    ),
                  )
                  .toList(),
              onChanged: (valor) {
                if (valor != null) setState(() => _nucleo = valor);
              },
            ),
            const SizedBox(height: 12),
            const Text(
              'Filmes',
              style: TextStyle(color: corTextoSecundario),
            ),
            Wrap(
              spacing: 8,
              children: ['I', 'II', 'III'].map((filme) {
                final selecionado = _filmes.contains(filme);

                return FilterChip(
                  label: Text('Filme $filme'),
                  selected: selecionado,
                  selectedColor: corPrincipal,
                  onSelected: (valor) {
                    setState(() {
                      valor ? _filmes.add(filme) : _filmes.remove(filme);
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            _campo(
              _descricaoController,
              'Descrição',
              'Informe uma descrição',
              linhas: 4,
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: _salvar,
              style: ElevatedButton.styleFrom(
                backgroundColor: corPrincipal,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(_editando == null ? 'CADASTRAR' : 'SALVAR ALTERAÇÃO'),
            ),
            if (_editando != null) ...[
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _limparFormulario,
                style: OutlinedButton.styleFrom(foregroundColor: corPrincipal),
                child: const Text('CANCELAR EDIÇÃO'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _campo(
    TextEditingController controller,
    String label,
    String? mensagemObrigatoria, {
    int linhas = 1,
    bool obrigatorio = true,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: linhas,
      style: const TextStyle(color: corTexto),
      decoration: _decoracao(label),
      validator: obrigatorio
          ? (valor) {
              if (valor == null || valor.trim().isEmpty) {
                return mensagemObrigatoria;
              }
              return null;
            }
          : null,
    );
  }

  InputDecoration _decoracao(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: corTextoSecundario),
      filled: true,
      fillColor: corFundoApp,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: corBorda),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: corBorda),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: corPrincipal),
      ),
    );
  }

  Widget _buildLista() {
    if (_personagens.isEmpty) {
      return const Center(
        child: Text(
          'Nenhum personagem cadastrado.',
          style: TextStyle(color: corTextoSecundario),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'PERSONAGENS CADASTRADOS',
          style: TextStyle(
            color: corDouradoLogo,
            fontFamily: 'Corleone',
            fontSize: 28,
          ),
        ),
        const SizedBox(height: 12),
        for (final personagem in _personagens)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: corSuperficie,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: corBorda),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        personagem.nome,
                        style: const TextStyle(
                          color: corTexto,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${personagem.ator} • ${personagem.nucleo}',
                        style: const TextStyle(
                          color: corTextoSecundario,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Filmes: ${personagem.filmes.join(', ')}',
                        style: const TextStyle(
                          color: corPrincipal,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Editar',
                  onPressed: () => _prepararEdicao(personagem),
                  icon: const Icon(Icons.edit_outlined, color: corPrincipal),
                ),
                IconButton(
                  tooltip: 'Excluir',
                  onPressed: () => _excluir(personagem),
                  icon:
                      const Icon(Icons.delete_outline, color: Colors.redAccent),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
