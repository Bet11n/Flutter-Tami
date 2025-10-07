import 'package:flutter/material.dart';

void main() {
  runApp(const OperacionesApp());
}

class OperacionesApp extends StatelessWidget {
  const OperacionesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora Profesional',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4CAF50),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const OperacionesPage(),
    );
  }
}

class OperacionesPage extends StatefulWidget {
  const OperacionesPage({super.key});

  @override
  State<OperacionesPage> createState() => _OperacionesPageState();
}

class _OperacionesPageState extends State<OperacionesPage> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();
  double resultado = 0;
  String operacion = "";
  bool mostrarResultado = false;

  void calcular(String tipo) {
    final double n1 = double.tryParse(num1Controller.text) ?? 0;
    final double n2 = double.tryParse(num2Controller.text) ?? 0;

    setState(() {
      operacion = tipo;
      mostrarResultado = true;
      switch (tipo) {
        case 'Suma':
          resultado = n1 + n2;
          break;
        case 'Resta':
          resultado = n1 - n2;
          break;
        case 'Multiplicación':
          resultado = n1 * n2;
          break;
        case 'División':
          resultado = n2 != 0 ? n1 / n2 : double.nan;
          break;
      }
    });
  }

  void limpiar() {
    setState(() {
      num1Controller.clear();
      num2Controller.clear();
      resultado = 0;
      operacion = "";
      mostrarResultado = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FDF8),
      appBar: AppBar(
        title: const Text(
          'Calculadora Profesional',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        backgroundColor: const Color(0xFF2E7D32),
        elevation: 4,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Tarjeta de entrada de datos
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.calculate_outlined,
                            color: Color(0xFF4CAF50),
                            size: 24,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Ingrese los números',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2E7D32),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: num1Controller,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Primer número',
                          labelStyle: const TextStyle(color: Color(0xFF666666)),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFF4CAF50)),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: const Icon(Icons.numbers, color: Color(0xFF4CAF50)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: num2Controller,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Segundo número',
                          labelStyle: const TextStyle(color: Color(0xFF666666)),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFF4CAF50)),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: const Icon(Icons.numbers, color: Color(0xFF4CAF50)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),

              // Botones de operaciones
              const Text(
                'Seleccione una operación:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF555555),
                ),
              ),
              
              const SizedBox(height: 16),
              
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  _buildOperationButton('Suma', Icons.add, const Color(0xFF4CAF50)),
                  _buildOperationButton('Resta', Icons.remove, const Color(0xFF4CAF50)),
                  _buildOperationButton('Multiplicación', Icons.close, const Color(0xFF4CAF50)),
                  _buildOperationButton('División', Icons.percent, const Color(0xFF4CAF50)),
                ],
              ),
              
              const SizedBox(height: 24),

              // Botón limpiar
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: limpiar,
                  icon: const Icon(Icons.cleaning_services, color: Color(0xFF666666)),
                  label: const Text(
                    'Limpiar',
                    style: TextStyle(color: Color(0xFF666666)),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: const BorderSide(color: Color(0xFFE0E0E0)),
                  ),
                ),
              ),
              
              const SizedBox(height: 24),

              // Resultado
              if (mostrarResultado)
                Card(
                  elevation: 4,
                  color: const Color(0xFFE8F5E8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.emoji_events_outlined,
                          color: Color(0xFF2E7D32),
                          size: 32,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          operacion,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          resultado.isNaN ? "Error: División entre cero" : resultado.toStringAsFixed(2),
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1B5E20),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '= ${num1Controller.text} ${_getOperatorSymbol(operacion)} ${num2Controller.text}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF666666),
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOperationButton(String operation, IconData icon, Color color) {
    return ElevatedButton.icon(
      onPressed: () => calcular(operation),
      icon: Icon(icon, size: 20),
      label: Text(operation),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 2,
      ),
    );
  }

  String _getOperatorSymbol(String operation) {
    switch (operation) {
      case 'Suma':
        return '+';
      case 'Resta':
        return '-';
      case 'Multiplicación':
        return '×';
      case 'División':
        return '÷';
      default:
        return '';
    }
  }
}