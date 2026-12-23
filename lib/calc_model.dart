class CalculatorModel {
  final double num1;
  final double num2;
  final double result;
  final String operation;

  CalculatorModel({
    required this.num1,
    required this.num2,
    required this.operation,
    required this.result,
  });

  String get operationName {
    switch (operation) {
      case '+':
        return 'penambahan';
      case '-':
        return 'pengurangan';
      case '*':
      case '×':
        return 'perkalian';
      case '/':
      case '÷':
        return 'pembagian';
      default:
        return 'perhitungan';
    }
  }

  String get summaryText => 'Hasil dari $num1 $operation $num2 adalah $result';
  String get description =>
      'Hasil dari operasi $operationName antara $num1 dan $num2 adalah $result';
}
