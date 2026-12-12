/// Форматування чисел і грошей по-українськи: «1 200», «6 490 ₴».
/// Групи розрядів розділяє нерозривний пробіл.
String fmtNumber(num n) {
  final s = n.round().abs().toString();
  final b = StringBuffer(n < 0 ? '−' : '');
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(' ');
    b.write(s[i]);
  }
  return b.toString();
}

String fmtMoney(num n) => '${fmtNumber(n)} ₴';
