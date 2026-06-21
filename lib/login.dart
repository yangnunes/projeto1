import 'package:flutter/material.dart';
import 'calendario.dart';

// Variáveis para salvar o e-mail e a senha que o usuário digitar
String dadosEmail = "";
String dadosSenha = "";

// Variável que muda a tela entre o login e a criação de conta
bool alternarParaCadastro = false;

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        // Fundo do app com um tom Roxo
        color: const Color.fromARGB(255, 172, 29, 254),
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Padding(
            // Margens para afastar os elementos das bordas do celular
            padding: const EdgeInsets.symmetric(
              horizontal: 28.0,
              vertical: 16.0,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Ícone do topo na cor Verde
                const Icon(
                  Icons.account_circle_outlined,
                  size: 90,
                  color: Color.fromARGB(255, 98, 255, 106),
                ),
                const SizedBox(height: 15),

                // Texto que altera dependendo da tela ativa
                Text(
                  alternarParaCadastro ? "Criar Novo Usuário" : "Bem Vindo!",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color.fromARGB(255, 84, 2, 95),
                    fontSize: 32,
                  ),
                ),
                const SizedBox(height: 40),

                // Campo para entrada do e-mail
                TextField(
                  onChanged: (valor) {
                    dadosEmail = valor;
                  },
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(color: Colors.black87),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white70,
                    labelText: 'Endereço de e-mail',
                    labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 84, 2, 95),
                      fontSize: 18,
                    ),
                    prefixIcon: const Icon(
                      Icons.mail_outline_rounded,
                      color: Color.fromARGB(255, 84, 2, 95),
                    ),
                    // Bordas arredondadas simples em tom verde
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(
                        color: Color.fromARGB(255, 98, 255, 106),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(
                        color: Color.fromARGB(255, 98, 255, 106),
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Campo para entrada da senha
                TextField(
                  onChanged: (valor) {
                    dadosSenha = valor;
                  },
                  obscureText: true, // Oculta o texto digitado
                  style: const TextStyle(color: Colors.black87),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white70,
                    labelText: 'Senha de acesso',
                    labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 84, 2, 95),
                      fontSize: 18,
                    ),
                    prefixIcon: const Icon(
                      Icons.lock_open_outlined,
                      color: Color.fromARGB(255, 84, 2, 95),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(
                        color: Color.fromARGB(255, 98, 255, 106),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(
                        color: Color.fromARGB(255, 98, 255, 106),
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Botão principal para logar ou cadastrar
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 74, 192, 80),
                    foregroundColor: const Color.fromARGB(255, 84, 2, 95),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    elevation: 2,
                  ),
                  child: Text(
                    alternarParaCadastro
                        ? 'Finalizar Cadastro'
                        : 'Acessar Sistema',
                    style: const TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    if (alternarParaCadastro) {
                      print('Processo de cadastro realizado!');
                      setState(() {
                        alternarParaCadastro = false;
                      });
                    } else {
                      // Confere o e-mail e senha inseridos
                      if (dadosEmail == 'yangnunes01@hotmail.com' &&
                          dadosSenha == '01234567890') {
                        print('Acesso confirmado');
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => CalendarPage()),
                        );
                      } else {
                        // Abre a caixa de diálogo se os dados estiverem incorretos
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: const Text('Login incorreto'),
                              content: const Text(
                                'Por favor tente novamente com o login e senha corretos ou registre-se para criar uma nova conta.',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context); // Fecha o diálogo
                                  },
                                  child: const Text('Fechar'),
                                ),
                              ],
                            );
                          },
                        );
                      }
                    }
                  },
                ),
                const SizedBox(height: 15),

                // Texto na parte inferior que chaveia as telas
                TextButton(
                  onPressed: () {
                    setState(() {
                      alternarParaCadastro = !alternarParaCadastro;
                    });
                  },
                  child: Text(
                    alternarParaCadastro
                        ? 'Retornar para tela de acesso'
                        : 'Ainda não possui login? Registre-se',
                    style: const TextStyle(
                      color: Color.fromARGB(255, 98, 255, 106),
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
