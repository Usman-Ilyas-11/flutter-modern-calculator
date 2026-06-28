import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({Key? key}) : super(key: key);

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  bool isDarkMode = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Calculator',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primaryColor: const Color(0xFFC5A059),
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFC5A059),
      ),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: CalculatorScreen(
        onThemeChanged: (value) {
          setState(() {
            isDarkMode = value;
          });
        },
        isDarkMode: isDarkMode,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  final Function(bool) onThemeChanged;
  final bool isDarkMode;

  const CalculatorScreen({
    Key? key,
    required this.onThemeChanged,
    required this.isDarkMode,
  }) : super(key: key);

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = '0';
  String previousValue = '';
  String operation = '';
  bool shouldResetDisplay = false;

  void onNumberPressed(String number) {
    setState(() {
      if (shouldResetDisplay) {
        display = number;
        shouldResetDisplay = false;
      } else {
        if (display == '0') {
          display = number;
        } else {
          display += number;
        }
      }
    });
  }

  void onOperationPressed(String op) {
    setState(() {
      if (operation.isNotEmpty && !shouldResetDisplay) {
        calculate();
      }
      previousValue = display;
      operation = op;
      shouldResetDisplay = true;
    });
  }

  void calculate() {
    if (previousValue.isEmpty || operation.isEmpty) return;

    double prev = double.parse(previousValue);
    double curr = double.parse(display);
    double result = 0;

    switch (operation) {
      case '+':
        result = prev + curr;
        break;
      case '-':
        result = prev - curr;
        break;
      case '×':
        result = prev * curr;
        break;
      case '÷':
        result = curr != 0 ? prev / curr : 0;
        break;
    }

    setState(() {
      display = result.toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '');
      previousValue = '';
      operation = '';
      shouldResetDisplay = true;
    });
  }

  void onEqual() {
    if (previousValue.isEmpty || operation.isEmpty) return;
    calculate();
  }

  void onClear() {
    setState(() {
      display = '0';
      previousValue = '';
      operation = '';
      shouldResetDisplay = false;
    });
  }

  void onBackspace() {
    setState(() {
      if (display.length > 1) {
        display = display.substring(0, display.length - 1);
      } else {
        display = '0';
      }
    });
  }

  void onDecimal() {
    setState(() {
      if (!display.contains('.')) {
        display += '.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final isDark = widget.isDarkMode;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [const Color(0xFF0F2233), const Color(0xFF1F3C58)]
                : [Colors.grey[200]!, Colors.grey[100]!],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(isMobile ? 16.0 : 20.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Calculator',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: const Color(0xFFC5A059),
                        fontWeight: FontWeight.bold,
                        fontSize: isMobile ? 28 : 36,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                        color: const Color(0xFFC5A059),
                      ),
                      onPressed: () => widget.onThemeChanged(!widget.isDarkMode),
                    ),
                  ],
                ),
                SizedBox(height: isMobile ? 20 : 30),
                Container(
                  padding: EdgeInsets.all(isMobile ? 16 : 20),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF1F3C58).withOpacity(0.5)
                        : Colors.white.withOpacity(0.7),
                    border: Border.all(
                      color: const Color(0xFFC5A059).withOpacity(0.3),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFC5A059).withOpacity(0.1),
                        blurRadius: 20,
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (operation.isNotEmpty)
                        Text(
                          '$previousValue $operation',
                          style: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black54,
                            fontSize: isMobile ? 16 : 18,
                          ),
                        ),
                      SizedBox(height: operation.isNotEmpty ? 10 : 0),
                      Text(
                        display,
                        style: TextStyle(
                          color: const Color(0xFFC5A059),
                          fontSize: isMobile ? 40 : 48,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: isMobile ? 20 : 30),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: isMobile ? 4 : 4,
                    mainAxisSpacing: isMobile ? 10 : 12,
                    crossAxisSpacing: isMobile ? 10 : 12,
                    childAspectRatio: 1.0,
                    children: [
                      CalcButton(
                        text: 'C',
                        onPressed: onClear,
                        backgroundColor: Colors.red.withOpacity(0.8),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '←',
                        onPressed: onBackspace,
                        backgroundColor: Colors.orange.withOpacity(0.8),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '÷',
                        onPressed: () => onOperationPressed('÷'),
                        backgroundColor: const Color(0xFFC5A059),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '×',
                        onPressed: () => onOperationPressed('×'),
                        backgroundColor: const Color(0xFFC5A059),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '7',
                        onPressed: () => onNumberPressed('7'),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '8',
                        onPressed: () => onNumberPressed('8'),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '9',
                        onPressed: () => onNumberPressed('9'),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '-',
                        onPressed: () => onOperationPressed('-'),
                        backgroundColor: const Color(0xFFC5A059),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '4',
                        onPressed: () => onNumberPressed('4'),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '5',
                        onPressed: () => onNumberPressed('5'),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '6',
                        onPressed: () => onNumberPressed('6'),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '+',
                        onPressed: () => onOperationPressed('+'),
                        backgroundColor: const Color(0xFFC5A059),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '1',
                        onPressed: () => onNumberPressed('1'),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '2',
                        onPressed: () => onNumberPressed('2'),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '3',
                        onPressed: () => onNumberPressed('3'),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '=',
                        onPressed: onEqual,
                        backgroundColor: Colors.green.withOpacity(0.8),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '0',
                        onPressed: () => onNumberPressed('0'),
                        isMobile: isMobile,
                      ),
                      CalcButton(
                        text: '.',
                        onPressed: onDecimal,
                        isMobile: isMobile,
                      ),
                    ],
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

class CalcButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final bool isMobile;

  const CalcButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    required this.isMobile,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor ??
              (isDark ? const Color(0xFF1F3C58) : Colors.white),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: const Color(0xFFC5A059).withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(15),
            splashColor: const Color(0xFFC5A059).withOpacity(0.2),
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: isMobile ? 20 : 24,
                  fontWeight: FontWeight.bold,
                  color: backgroundColor != null
                      ? Colors.white
                      : const Color(0xFFC5A059),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}