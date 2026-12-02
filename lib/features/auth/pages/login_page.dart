import 'package:flutter/material.dart';
import 'package:the_corleone/config.dart';
import 'package:the_corleone/features/home/pages/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _email = TextEditingController();
  final _senha = TextEditingController();

  bool _senhaVisivel = false;

  Color? get corBackground => null;

  @override
  void dispose() {
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

  void _mostrarMensagem(String mensagem) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: corBackground,
          content: Text(mensagem, style: const TextStyle(color: corTexto)),
        ),
      );
  }

  void _entrar() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  void _cadastrar() {
    _mostrarMensagem('Cadastro ainda não disponível nesta versão.');
  }

  @override
  Widget build(BuildContext context) {
    final temaCampos = Theme.of(context).copyWith(
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: corSuperficie,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        labelStyle: const TextStyle(color: corTextoSecundario),
        hintStyle: const TextStyle(color: corTextoSecundario),
        prefixIconColor: corTextoSecundario,
        suffixIconColor: corTextoSecundario,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: corBorda),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: corPrincipal, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(imgFundoLogin),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: Theme(
                data: temaCampos,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(28, 28, 28, 24),
                  decoration: BoxDecoration(
                    color: corSuperficie,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: corBorda),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black38,
                        blurRadius: 28,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Image.asset(
                          logo,
                          height: 150,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.movie,
                            size: 80,
                            color: corDouradoLogo,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          '$nomeApp $slogan',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: corDouradoLogo,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          descricao,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: corTextoSecundario,
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),

                        const SizedBox(height: 28),

                        // CAMPO DE EMAIL
                        TextFormField(
                          controller: _email,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autocorrect: false,
                          autofillHints: const [AutofillHints.email],
                          style: const TextStyle(color: corTexto),
                          decoration: const InputDecoration(
                            labelText: 'E-mail',
                            prefixIcon: Icon(Icons.mail_outline),
                          ),
                          validator: (valor) {
                            final email = valor?.trim() ?? '';

                            if (email.isEmpty) {
                              return 'Informe seu e-mail.';
                            }

                            if (!RegExp(r'^\S+@\S+\.\S+$').hasMatch(email)) {
                              return 'Informe um e-mail válido.';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 14),

                        // CAMPO DE SENHA
                        TextFormField(
                          controller: _senha,
                          obscureText: !_senhaVisivel,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.password],
                          style: const TextStyle(color: corTexto),
                          onFieldSubmitted: (_) => _entrar(),
                          decoration: InputDecoration(
                            labelText: 'Senha',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              tooltip: _senhaVisivel
                                  ? 'Ocultar senha'
                                  : 'Mostrar senha',
                              onPressed: () {
                                setState(() {
                                  _senhaVisivel = !_senhaVisivel;
                                });
                              },
                              icon: Icon(
                                _senhaVisivel
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                            ),
                          ),
                          validator: (valor) {
                            if (valor == null || valor.isEmpty) {
                              return 'Informe sua senha.';
                            }

                            if (valor.length < 4) {
                              return 'A senha deve ter pelo menos 4 caracteres.';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 22),

                        // BOTÃO ENTRAR
                        SizedBox(
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _entrar,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: corPrincipal,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Entrar',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // BOTÃO CADASTRAR
                        SizedBox(
                          height: 48,
                          child: OutlinedButton(
                            onPressed: _cadastrar,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: corPrincipal,
                              side: const BorderSide(color: corPrincipal),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Cadastrar',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        const Text(
                          'THE CORLEONE • THE CINEMATIC LEGACY',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: corTextoSecundario,
                            fontSize: 11,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
