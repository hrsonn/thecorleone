// ignore: depend_on_referenced_packages
import 'package:flutter/material.dart';

// THE CORLEONE - THE CINEMATIC LEGACY

const nomeApp = 'The Corleone';
const slogan = 'THE CINEMATIC LEGACY.';

const logo = 'assets/images/logo.png';

const descricao = 'Seu arquivo pessoal de filmes.';

const corPrincipal = Color(0xFFD4AF37);
const corDouradoLogo = Color(0xFFC9a841);
const corFundoApp = Color(0xFF111111);
const corSuperficie = Color(0xFF1A1A1A);
const corTexto = Color(0xFFE8E6E3);
const corTextoSecundario = Color(0xFF888888);
const corBorda = Color(0xFF484848);

// Imagem de fundo do login (usar asset existente ou remover se não for usado)
const imgFundoLogin = 'assets/images/banner.png';

// FUNÇÕES
String dinheiro(double valor) =>
    'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
