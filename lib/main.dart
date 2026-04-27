import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Calculadora(),
    );
  }
}

class Calculadora extends StatefulWidget {
  const Calculadora({super.key});

  @override
  State<Calculadora> createState() => _CalculadoraState();
}

class _CalculadoraState extends State<Calculadora> {
  String expressao = "";
  String resultado = "0";

  void clicar(String valor) {
    setState(() {
      if (valor == "C") {
        expressao = "";
        resultado = "0";
      } 
      else if (valor == "⌫") {
        if (expressao.isNotEmpty) {
          expressao = expressao.substring(0, expressao.length - 1);
        }
      } 
      else if (valor == "=") {
        try {
          String exp = expressao.replaceAll("×", "*").replaceAll("÷", "/");
          resultado = (double.parse(eval(exp).toString())).toString();
          expressao += "=" + resultado;
        } catch (e) {
          resultado = "Erro";
        }
      } 
      else {
        expressao += valor;
      }
    });
  }

  // função simples para calcular expressão
  dynamic eval(String exp) {
    return Function.apply(
      (String s) => double.parse(
          (s.replaceAllMapped(RegExp(r'(\d+)([\+\-\*\/])(\d+)'),
                  (m) => (double.parse(m[1]!) +
                          (m[2] == '+'
                              ? double.parse(m[3]!)
                              : m[2] == '-'
                                  ? -double.parse(m[3]!)
                                  : m[2] == '*'
                                      ? double.parse(m[1]!) *
                                          double.parse(m[3]!)
                                      : double.parse(m[1]!) /
                                          double.parse(m[3]!)))
                      .toString()))
              .toString()),
      [exp],
    );
  }

  Widget botao(String texto, {Color? cor}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: cor ?? const Color(0xFFFFC1CC),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            padding: const EdgeInsets.all(18),
          ),
          onPressed: () => clicar(texto),
          child: Text(
            texto,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE4EC),

      body: Center(
        child: Container(
          width: 300,
          height: 550,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF0F5),
            borderRadius: BorderRadius.circular(30),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
              )
            ],
          ),
          child: Column(
            children: [

              // DISPLAY
              Container(
                padding: const EdgeInsets.all(20),
                alignment: Alignment.bottomRight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      expressao,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      resultado,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const Divider(),

              Expanded(
                child: Column(
                  children: [

                    Row(children: [
                      botao("C", cor: Colors.pinkAccent),
                      botao("⌫", cor: Colors.pinkAccent),
                      botao("÷", cor: Colors.pink),
                    ]),

                    Row(children: [
                      botao("7"),
                      botao("8"),
                      botao("9"),
                      botao("×", cor: Colors.pink),
                    ]),

                    Row(children: [
                      botao("4"),
                      botao("5"),
                      botao("6"),
                      botao("-", cor: Colors.pink),
                    ]),

                    Row(children: [
                      botao("1"),
                      botao("2"),
                      botao("3"),
                      botao("+", cor: Colors.pink),
                    ]),

                    Row(children: [
                      botao("0"),
                      botao("=",
                          cor: Colors.pinkAccent),
                    ]),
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