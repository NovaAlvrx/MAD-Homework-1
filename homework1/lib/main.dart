import 'package:flutter/material.dart';

void main() => runApp(CalculatorApp());

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CalculatorApp',
      home: CalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  double? _firstOperand;
  String? _operator;
  bool _shouldResetDisplay = false;

  void _onDigitPress(String digit) {
    setState(() {
      if (_shouldResetDisplay || _display == '0') {
        _display = digit;
        _shouldResetDisplay = false;
      } else {
        _display += digit;
      }
    });
  }

  void _onOperatorPress(String operator) {
    setState(() {
      if (_firstOperand == null) {
        _firstOperand = double.parse(_display);
      } else if (_operator != null) {
        _calculate();
      }
      _operator = operator;
      _shouldResetDisplay = true;
    });
  }

  void _onEqualsPress() {
    setState(() {
      if (_firstOperand != null && _operator != null) {
        _calculate();
        _operator = null;
        _firstOperand = null;
        _shouldResetDisplay = true;
      }
    });
  }

  void _calculate() {
    double secondOperand = double.parse(_display);
    switch (_operator) {
      case '+':
        _firstOperand = _firstOperand! + secondOperand;
        break;
      case '-':
        _firstOperand = _firstOperand! - secondOperand;
        break;
      case '*':
        _firstOperand = _firstOperand! * secondOperand;
        break;
      case '/':
        if (secondOperand != 0) {
          _firstOperand = _firstOperand! / secondOperand;
        } else {
          _display = 'Error'; // division by zero
          return;
        }
        break;
    }
    _display = _firstOperand!.toString();
  }

  void _onClearPress() {
    setState(() {
      _display = '0';
      _firstOperand = null;
      _operator = null;
      _shouldResetDisplay = false;
    });
  }

  Widget _buildButton(String text, {Color? color, Function()? onPressed}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(1.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[200],
            padding: EdgeInsets.all(24.0),
      ),
          child: Text(
            text,
            style: TextStyle(fontSize: 24.0, color: Colors.black),
          ),
          onPressed: onPressed ?? () => _onDigitPress(text),
        ),
      ),
    );
  }


// Build the calculator UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CalculatorApp")),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.all(24),
              child: Text(
                _display,
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // Calculator buttons
          Row(children: [
            _buildButton('7'),
            _buildButton('8'),
            _buildButton('9'),
            _buildButton('/', onPressed: () => _onOperatorPress('/')),
          ]), 
          Row(children: [
            _buildButton('4'),
            _buildButton('5'),
            _buildButton('6'),
            _buildButton('*', onPressed: () => _onOperatorPress('*')),
          ]),
          Row(children: [
            _buildButton('1'),
            _buildButton('2'),
            _buildButton('3'),
            _buildButton('-', onPressed: () => _onOperatorPress('-')),
          ]),
          Row(children: [
            _buildButton('0'),
            _buildButton('C', onPressed: _onClearPress),
            _buildButton('=', onPressed: _onEqualsPress),
            _buildButton('+', onPressed: () => _onOperatorPress('+')),
          ]),
        ],
      ),
    );
  }
}
