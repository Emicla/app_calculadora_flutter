import 'package:calculadora/enums/operation.type.dart';
import 'package:calculadora/pages/historic.page.dart';
import 'package:calculadora/widgets/button.widget.dart';
import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  late String displayNumber;
  late List<String> historic;

  @override
  void initState() {
    displayNumber = "0";
    historic = [];
    super.initState();
  }

  void setOperationType (OperationTypeEnum newType) {
    setState(() {
      displayNumber += newType.symbol;
    });
  }

  void clear () {
    setState(() {
      displayNumber = "0";
    });
  }

  void appendNumber (String stringNumber) {
    setState(() {
      if (displayNumber == "0") {
        displayNumber = stringNumber;

      } else {
        displayNumber += stringNumber;
        
      }
    });
  }

  List<double> parseNumbers (String expression) {
    RegExp regExp = RegExp(r"[0-9]+\.?[0-9]*");

    var matches = regExp.allMatches(expression);

    List<double> numbers = [];

    for (var match in matches) {
      String numberText = match.group(0)!;

      numbers.add(double.parse(numberText));
    }

    return numbers;
  }

  List<OperationTypeEnum> getOperators (String expression) {
    final charactersOperations = expression.characters.where(
      (character) => OperationTypeEnum.values.any(
        (operation) => operation.symbol == character
      )
    );

    return charactersOperations.map(
      (character) => OperationTypeEnum.values.firstWhere(
        (operation) => operation.symbol == character
      )
    ).toList();
  }

  void resolvePriorityOperations (
    List<double> numbers, 
    List<OperationTypeEnum> operators
  ) {
    int index = 0;

    while (index < operators.length) {
      if (operators[index] == OperationTypeEnum.multiplication) {
        numbers[index] = numbers[index] * numbers[index + 1];
        numbers.removeAt(index + 1);
        operators.removeAt(index);
        
      } else if (operators[index] == OperationTypeEnum.division) {
        numbers[index] = numbers[index] / numbers[index + 1];
        numbers.removeAt(index + 1);
        operators.removeAt(index);

      } else {
        index++;
      }
    }
  }

  double resolveAdditionAndSubstraction (
    List<double> numbers, 
    List<OperationTypeEnum> operators
  ) {
    int index = 0;

    while (index < operators.length) {
      if (operators[index] == OperationTypeEnum.addition) {
        numbers[0] = numbers[0] + numbers[index + 1];
        
      } else if (operators[index] == OperationTypeEnum.substraction) {
        numbers[0] = numbers[0] - numbers[index + 1];

      }
      
      index++;
    }

    return numbers[0];
  }

  void calculate () {
    // Muda virgulas para pontos
    String expression = displayNumber.replaceAll(",", ".");

    // Extrai os numeros no formato double
    List<double> numbers = parseNumbers(expression);

    // Extrai os operadores
    List<OperationTypeEnum> operators = getOperators(expression);

    resolvePriorityOperations(numbers, operators);
    final result = resolveAdditionAndSubstraction(numbers, operators);

    setState(() {
      displayNumber = result.toString().replaceAll(".", ",");
      historic.add("$expression = $result");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, 
                MaterialPageRoute(builder: (_) => HistoricPage(historic: historic,))
              );
            }, 
            icon: Icon(Icons.history)
          )
        ],
      ),
      
      body: Column(
        children: [
          Container(
            height: 200,
            width: double.maxFinite,
            color: Colors.black12,
            child: Align(
              alignment: Alignment.bottomRight,
              child: Text(displayNumber, 
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold)
              ),
            ),
          ),
          
          SizedBox(height: 20),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ButtonWidget(
                    color: Colors.red,
                    text: "C",
                    onPressed: () {
                      clear();
                    },
                  ),

                  ButtonWidget(
                    color: Colors.orange,
                    text: "\u232B",
                    onPressed: () {},
                  ),

                  ButtonWidget(
                    color: Colors.blue,
                    textColor: Colors.white,
                    text: "÷",
                    onPressed: () {
                      setOperationType(OperationTypeEnum.division);
                    },
                  ),
                ],
              ),

              Row(
                children: [
                  ButtonWidget(
                    text: "7",
                    onPressed: () {
                      appendNumber("7");
                    },
                  ),

                  ButtonWidget(
                    text: "8",
                    onPressed: () {
                      appendNumber("8");
                    },
                  ),

                  ButtonWidget(
                    text: "9",
                    onPressed: () {
                      appendNumber("9");
                    },
                  ),

                  ButtonWidget(
                    color: Colors.blue,
                    textColor: Colors.white,
                    text: "X",
                    onPressed: () {
                      setOperationType(OperationTypeEnum.multiplication);
                    },
                  ),
                ],
              ),

              Row(
                children: [
                  ButtonWidget(
                    text: "4",
                    onPressed: () {
                      appendNumber("4");
                    },
                  ),

                  ButtonWidget(
                    text: "5",
                    onPressed: () {
                      appendNumber("5");
                    },
                  ),

                  ButtonWidget(
                    text: "6",
                    onPressed: () {
                      appendNumber("6");
                    },
                  ),

                  ButtonWidget(
                    color: Colors.blue,
                    textColor: Colors.white,
                    text: "-",
                    onPressed: () {
                      setOperationType(OperationTypeEnum.substraction);
                    },
                  ),
                ],
              ),

              Row(
                children: [
                  ButtonWidget(
                    text: "1",
                    onPressed: () {
                      appendNumber("1");
                    },
                  ),

                  ButtonWidget(
                    text: "2",
                    onPressed: () {
                      appendNumber("2");
                    },
                  ),

                  ButtonWidget(
                    text: "3",
                    onPressed: () {
                      appendNumber("3");
                    },
                  ),

                  ButtonWidget(
                    color: Colors.blue,
                    textColor: Colors.white,
                    text: "+",
                    onPressed: () {
                      setOperationType(OperationTypeEnum.addition);
                    },
                  ),
                ],
              ),

              Row(
                children: [
                  ButtonWidget(
                    text: "0",
                    onPressed: () {
                      appendNumber("0");
                    },
                  ),

                  ButtonWidget(
                    text: ",",
                    onPressed: () {
                      appendNumber(",");
                    },
                  ),

                  ButtonWidget(
                    text: "=",
                    onPressed: () {
                      calculate();
                    },
                    color: Colors.green,
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}