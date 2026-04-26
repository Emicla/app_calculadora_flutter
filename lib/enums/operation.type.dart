enum OperationTypeEnum {
  addition(symbol: "+"),
  substraction(symbol: "-"), 
  multiplication(symbol: "x"), 
  division(symbol: "÷"); 

  final String symbol;

  const OperationTypeEnum({required this.symbol});
}