class CardNumberFormatter {
  String format(String cardNumber) {
    final digitsOnly = cardNumber.replaceAll(RegExp(r'\D'), '');
    final buffer = StringBuffer();

    for (int i = 0; i < digitsOnly.length; i++) {
      buffer.write(digitsOnly[i]);
      final isEndOfGroup = (i + 1) % 4 == 0 && i + 1 != digitsOnly.length;
      if (isEndOfGroup) buffer.write(' ');
    }

    return buffer.toString();
  }

  /// Supprime les espaces pour retrouver le numéro brut
  String parse(String formattedCard) {
    return formattedCard.replaceAll(RegExp(r'\D'), '');
  }
}
