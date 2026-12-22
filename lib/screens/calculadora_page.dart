
import 'package:flutter/material.dart';

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  String resultado = '0';
  String operacion = '';
  double primerNumero = 0;
  String operador = '';
  bool nuevoNumero = true;

  static const Color azul = Color(0xFF3563F5);
  static const Color violeta = Color(0xFF7654F8);
  static const Color turquesa = Color(0xFF00C9A7);
  static const Color oscuro = Color(0xFF192B4D);
  static const Color fondo = Color(0xFFF3F6FF);

  
  void agregarNumero(String numero) {
    setState(() {
      if (nuevoNumero) {
        resultado = numero;
        nuevoNumero = false;
      } else {
        if (resultado == '0' && numero != '.') {
          resultado = numero;
        } else if (numero == '.' && resultado.contains('.')) {
          return;
        } else {
          resultado += numero;
        }
      }
    });
  }

  void seleccionarOperador(String op) {
    setState(() {
      if (operador.isNotEmpty && !nuevoNumero) {
        calcular();
      }

      primerNumero = double.tryParse(resultado) ?? 0;
      operador = op;
      operacion = '$resultado $op';
      nuevoNumero = true;
    });
  }

  void calcular() {
    double segundoNumero = double.tryParse(resultado) ?? 0;
    double total = 0;

    switch (operador) {
      case '+':
        total = primerNumero + segundoNumero;
        break;

      case '-':
        total = primerNumero - segundoNumero;
        break;

      case '×':
        total = primerNumero * segundoNumero;
        break;

      case '÷':
        if (segundoNumero == 0) {
          resultado = 'Error';
          operador = '';
          operacion = '';
          nuevoNumero = true;
          return;
        }

        total = primerNumero / segundoNumero;
        break;

      default:
        return;
    }

    resultado = total % 1 == 0
        ? total.toInt().toString()
        : total.toString();

    operacion = '$primerNumero $operador $segundoNumero =';
    operador = '';
    nuevoNumero = true;
  }

  void limpiar() {
    setState(() {
      resultado = '0';
      operacion = '';
      operador = '';
      primerNumero = 0;
      nuevoNumero = true;
    });
  }

  // CAMBIAR SIGNO
  void cambiarSigno() {
    setState(() {
      if (resultado != '0' && resultado != 'Error') {
        double numero = double.parse(resultado);
        resultado = (-numero).toString();
      }
    });
  }

  // PORCENTAJE
  void porcentaje() {
    setState(() {
      double numero = double.tryParse(resultado) ?? 0;
      resultado = (numero / 100).toString();
      nuevoNumero = true;
    });
  }

  // BORRAR ÚLTIMO DÍGITO
  void borrarUltimo() {
    setState(() {
      if (resultado.length > 1) {
        resultado = resultado.substring(0, resultado.length - 1);
      } else {
        resultado = '0';
        nuevoNumero = true;
      }
    });
  }

  // DISEÑO DE LOS BOTONES
  Widget boton(
    String texto, {
    Color color = const Color(0xFFFFFFFF),
    Color textoColor = oscuro,
    VoidCallback? accion,
    double tamano = 25,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Material(
          color: color,
          borderRadius: BorderRadius.circular(20),
          elevation: 2,
          shadowColor: Colors.black.withOpacity(0.06),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: accion,
            child: Center(
              child: Text(
                texto,
                style: TextStyle(
                  fontSize: tamano,
                  fontWeight: FontWeight.bold,
                  color: textoColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: fondo,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              // ENCABEZADO
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [azul, violeta],
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: violeta.withOpacity(0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.calculate_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mi Calculadora',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            color: oscuro,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Realiza tus operaciones fácilmente',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF8A96AB),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // PANTALLA DE RESULTADOS
              Expanded(
                flex: 3,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF3563F5),
                        Color(0xFF7654F8),
                        Color(0xFF4935C8),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: violeta.withOpacity(0.28),
                        blurRadius: 18,
                        offset: const Offset(0, 7),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // OPERACIÓN
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          operacion.isEmpty
                              ? 'Resultado'
                              : operacion,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 18,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // RESULTADO
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          resultado,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // TECLADO
              Expanded(
                flex: 5,
                child: Column(
                  children: [

                    // FILA 1
                    Expanded(
                      child: Row(
                        children: [
                          boton(
                            'AC',
                            color: const Color(0xFFFFE5E9),
                            textoColor: const Color(0xFFFF4267),
                            accion: limpiar,
                          ),

                          boton(
                            '⌫',
                            color: const Color(0xFFE9E5FF),
                            textoColor: violeta,
                            accion: borrarUltimo,
                          ),

                          boton(
                            '%',
                            color: const Color(0xFFE9E5FF),
                            textoColor: violeta,
                            accion: porcentaje,
                          ),

                          boton(
                            '÷',
                            color: const Color(0xFFE9E5FF),
                            textoColor: violeta,
                            accion: () => seleccionarOperador('÷'),
                          ),
                        ],
                      ),
                    ),

                    // FILA 2
                    Expanded(
                      child: Row(
                        children: [
                          boton('7', accion: () => agregarNumero('7')),
                          boton('8', accion: () => agregarNumero('8')),
                          boton('9', accion: () => agregarNumero('9')),

                          boton(
                            '×',
                            color: const Color(0xFFE9E5FF),
                            textoColor: violeta,
                            accion: () => seleccionarOperador('×'),
                          ),
                        ],
                      ),
                    ),

                    // FILA 3
                    Expanded(
                      child: Row(
                        children: [
                          boton('4', accion: () => agregarNumero('4')),
                          boton('5', accion: () => agregarNumero('5')),
                          boton('6', accion: () => agregarNumero('6')),

                          boton(
                            '-',
                            color: const Color(0xFFE9E5FF),
                            textoColor: violeta,
                            accion: () => seleccionarOperador('-'),
                          ),
                        ],
                      ),
                    ),

                    // FILA 4
                    Expanded(
                      child: Row(
                        children: [
                          boton('1', accion: () => agregarNumero('1')),
                          boton('2', accion: () => agregarNumero('2')),
                          boton('3', accion: () => agregarNumero('3')),

                          boton(
                            '+',
                            color: const Color(0xFFE9E5FF),
                            textoColor: violeta,
                            accion: () => seleccionarOperador('+'),
                          ),
                        ],
                      ),
                    ),

                    // FILA 5
                    Expanded(
                      child: Row(
                        children: [
                          boton(
                            '+/-',
                            tamano: 22,
                            accion: cambiarSigno,
                          ),

                          boton('0', accion: () => agregarNumero('0')),
                          boton('.', accion: () => agregarNumero('.')),

                          boton(
                            '=',
                            color: turquesa,
                            textoColor: Colors.white,
                            accion: () {
                              setState(() {
                                calcular();
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }
}
