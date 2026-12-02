class Personagem {
  final String id;
  final String nome;
  final String ator;
  final String imagem;
  final List<String> filmes;
  final String nucleo;
  final String descricao;

  const Personagem({
    required this.id,
    required this.nome,
    required this.ator,
    required this.imagem,
    required this.filmes,
    required this.nucleo,
    required this.descricao,
  });

  Personagem copyWith({
    String? nome,
    String? ator,
    String? imagem,
    List<String>? filmes,
    String? nucleo,
    String? descricao,
  }) {
    return Personagem(
      id: id,
      nome: nome ?? this.nome,
      ator: ator ?? this.ator,
      imagem: imagem ?? this.imagem,
      filmes: filmes ?? this.filmes,
      nucleo: nucleo ?? this.nucleo,
      descricao: descricao ?? this.descricao,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'ator': ator,
      'imagem': imagem,
      'filmes': filmes,
      'nucleo': nucleo,
      'descricao': descricao,
    };
  }

  factory Personagem.fromJson(Map<String, dynamic> json) {
    return Personagem(
      id: json['id'] as String,
      nome: json['nome'] as String,
      ator: json['ator'] as String,
      imagem: json['imagem'] as String,
      filmes: (json['filmes'] as List<dynamic>).cast<String>(),
      nucleo: json['nucleo'] as String,
      descricao: json['descricao'] as String,
    );
  }
}
