import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/personagem.dart';

class PersonagemService {
  static const _storageKey = 'corleone_personagens';

  static const _iniciais = <Personagem>[
    Personagem(
      id: 'vito',
      nome: 'Vito Corleone',
      ator: 'Marlon Brando / Robert De Niro',
      imagem: 'assets/images/don-vito-corleone.png',
      filmes: ['I', 'II'],
      nucleo: 'Família Corleone',
      descricao:
          'Patriarca da família Corleone, Vito é um homem respeitado, estratégico e influente. Conhecido como Don Corleone, construiu seu poder baseado na lealdade, nos negócios e nos laços familiares.',
    ),
    Personagem(
      id: 'michael',
      nome: 'Michael Corleone',
      ator: 'Al Pacino',
      imagem: 'assets/images/michael-corleone.jpg',
      filmes: ['I', 'II', 'III'],
      nucleo: 'Família Corleone',
      descricao:
          'O filho mais novo de Vito, inicialmente distante dos negócios da família. Ao longo da trilogia, transforma-se em um líder frio e calculista, assumindo o controle do império Corleone.',
    ),
    Personagem(
      id: 'sonny',
      nome: 'Sonny Corleone',
      ator: 'James Caan',
      imagem: 'assets/images/sonny-corleone.jpg',
      filmes: ['I'],
      nucleo: 'Família Corleone',
      descricao:
          'Filho mais velho de Vito, conhecido por seu temperamento explosivo e personalidade impulsiva. Extremamente protetor com a família, sua intensidade frequentemente o leva a decisões precipitadas.',
    ),
    Personagem(
      id: 'fredo',
      nome: 'Fredo Corleone',
      ator: 'John Cazale',
      imagem: 'assets/images/fredo-corleone.jpg',
      filmes: ['I', 'II'],
      nucleo: 'Família Corleone',
      descricao:
          'O segundo filho de Vito, marcado pela insegurança e pela constante busca por reconhecimento. Sua relação com os irmãos e sua posição dentro da família são fontes de conflitos.',
    ),
    Personagem(
      id: 'tom',
      nome: 'Tom Hagen',
      ator: 'Robert Duvall',
      imagem: 'assets/images/tom-hagen.jpg',
      filmes: ['I', 'II'],
      nucleo: 'Consultoria',
      descricao:
          'Filho adotivo de Vito e conselheiro da família Corleone. Advogado inteligente e diplomático, atua como mediador e estrategista, sendo uma das figuras mais confiáveis da organização.',
    ),
  ];

  Future<List<Personagem>> carregar() async {
    final prefs = await SharedPreferences.getInstance();
    final dados = prefs.getString(_storageKey);

    if (dados == null) {
      await salvar(_iniciais);
      return List<Personagem>.from(_iniciais);
    }

    final lista = jsonDecode(dados) as List<dynamic>;
    return lista
        .map((item) => Personagem.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> salvar(List<Personagem> personagens) async {
    final prefs = await SharedPreferences.getInstance();
    final dados = jsonEncode(personagens.map((item) => item.toJson()).toList());
    await prefs.setString(_storageKey, dados);
  }

  Future<void> cadastrar(Personagem personagem) async {
    final personagens = await carregar();
    personagens.add(personagem);
    await salvar(personagens);
  }

  Future<void> alterar(Personagem personagem) async {
    final personagens = await carregar();
    final indice = personagens.indexWhere((item) => item.id == personagem.id);

    if (indice >= 0) {
      personagens[indice] = personagem;
      await salvar(personagens);
    }
  }

  Future<void> excluir(String id) async {
    final personagens = await carregar();
    personagens.removeWhere((item) => item.id == id);
    await salvar(personagens);
  }

  Future<void> restaurarIniciais() async {
    await salvar(_iniciais);
  }
}
