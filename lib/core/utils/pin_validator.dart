/// Utilitaire de validation pour les codes PIN
library;

class PINValidator {
  /// Liste des PINs interdits (trop simples ou prévisibles)
  static const Set<String> _weakPins = {
    // Répétitions
    '0000', '1111', '2222', '3333', '4444',
    '5555', '6666', '7777', '8888', '9999',

    // Séquences communes
    '1234', '4321', '0123', '3210',
    '2345', '5432', '3456', '6543',

    // Années communes (naissances probables)
    '1990', '1991', '1992', '1993', '1994', '1995',
    '1996', '1997', '1998', '1999', '2000', '2001',
    '2002', '2003', '2004', '2005', '2006', '2007',
    '2008', '2009', '2010', '2015', '2020', '2021',
    '2022', '2023', '2024',
  };

  /// Valider un code PIN
  static PINValidationResult validate(String pin) {
    // Vérifier la longueur
    if (pin.length != 4) {
      return PINValidationResult(
        isValid: false,
        strength: PINStrength.invalid,
        error: 'Le PIN doit contenir exactement 4 chiffres',
      );
    }

    // Vérifier que ce sont bien des chiffres
    if (!RegExp(r'^\d{4}$').hasMatch(pin)) {
      return PINValidationResult(
        isValid: false,
        strength: PINStrength.invalid,
        error: 'Le PIN doit contenir uniquement des chiffres',
      );
    }

    // Vérifier si le PIN est dans la liste des interdits
    if (_weakPins.contains(pin)) {
      return PINValidationResult(
        isValid: false,
        strength: PINStrength.weak,
        error: 'Ce code est trop simple. Choisissez un autre code',
        suggestion: 'Évitez 0000, 1234, votre année de naissance, etc.',
      );
    }

    // Vérifier les séquences montantes/descendantes
    if (_isSequence(pin)) {
      return PINValidationResult(
        isValid: false,
        strength: PINStrength.weak,
        error: 'Ce code est une séquence trop simple',
        suggestion: 'Évitez les séquences comme 1234, 5678, etc.',
      );
    }

    // Calculer la force du PIN
    final strength = _calculateStrength(pin);

    return PINValidationResult(
      isValid: true,
      strength: strength,
      suggestion: _getSuggestion(strength),
    );
  }

  /// Vérifier si deux PINs correspondent
  static bool match(String pin1, String pin2) {
    return pin1 == pin2 && pin1.length == 4 && pin2.length == 4;
  }

  /// Vérifier si le PIN est une séquence
  static bool _isSequence(String pin) {
    final digits = pin.split('').map(int.parse).toList();

    // Vérifier séquence croissante ou décroissante
    bool isAscending = true;
    bool isDescending = true;

    for (int i = 0; i < digits.length - 1; i++) {
      final diff = digits[i + 1] - digits[i];

      // Séquence croissante : différence de +1
      if (diff != 1) isAscending = false;

      // Séquence décroissante : différence de -1
      if (diff != -1) isDescending = false;
    }

    return isAscending || isDescending;
  }

  /// Calculer la force d'un PIN
  static PINStrength _calculateStrength(String pin) {
    int score = 0;

    // Points pour la diversité des chiffres
    final uniqueDigits = pin.split('').toSet().length;
    score += uniqueDigits; // Max 4 points

    // Points si pas de paires adjacentes identiques
    bool hasAdjacentPairs = false;
    for (int i = 0; i < pin.length - 1; i++) {
      if (pin[i] == pin[i + 1]) {
        hasAdjacentPairs = true;
        break;
      }
    }
    if (!hasAdjacentPairs) score += 2;

    // Déterminer la force selon le score
    if (score >= 6) {
      return PINStrength.strong;
    } else if (score >= 4) {
      return PINStrength.medium;
    } else {
      return PINStrength.weak;
    }
  }

  /// Obtenir une suggestion selon la force
  static String _getSuggestion(PINStrength strength) {
    switch (strength) {
      case PINStrength.strong:
        return '✓ Excellent choix ! Ce code est sécurisé';
      case PINStrength.medium:
        return '✓ Bon code. Vous pouvez l\'utiliser';
      case PINStrength.weak:
        return '⚠️ Ce code pourrait être plus sécurisé';
      case PINStrength.invalid:
        return '';
    }
  }

  /// Générer un PIN aléatoire sécurisé
  static String generateSecure() {
    final random = DateTime.now().millisecondsSinceEpoch;
    String pin;

    do {
      pin = ((random + DateTime.now().microsecond) % 10000).toString().padLeft(
        4,
        '0',
      );
    } while (validate(pin).strength != PINStrength.strong);

    return pin;
  }

  /// Obtenir un message d'aide pour créer un bon PIN
  static String getHelpMessage() {
    return '''
Conseils pour un bon code PIN :
• Évitez 0000, 1234 ou votre année de naissance
• Évitez les séquences (1234, 5678, etc.)
• Utilisez des chiffres variés
• Choisissez un code que vous retiendrez facilement
    ''';
  }
}

/// Force d'un PIN
enum PINStrength {
  invalid,
  weak,
  medium,
  strong;

  String get label {
    switch (this) {
      case PINStrength.invalid:
        return 'Invalide';
      case PINStrength.weak:
        return 'Faible';
      case PINStrength.medium:
        return 'Moyen';
      case PINStrength.strong:
        return 'Fort';
    }
  }

  String get emoji {
    switch (this) {
      case PINStrength.invalid:
        return '❌';
      case PINStrength.weak:
        return '⚠️';
      case PINStrength.medium:
        return '✓';
      case PINStrength.strong:
        return '✓✓';
    }
  }
}

/// Résultat de validation d'un PIN
class PINValidationResult {
  final bool isValid;
  final PINStrength strength;
  final String? error;
  final String? suggestion;

  const PINValidationResult({
    required this.isValid,
    required this.strength,
    this.error,
    this.suggestion,
  });

  /// Message à afficher à l'utilisateur
  String get message {
    if (error != null) return error!;
    if (suggestion != null) return suggestion!;
    return '';
  }

  /// Couleur suggérée pour l'UI
  String get colorHex {
    switch (strength) {
      case PINStrength.invalid:
      case PINStrength.weak:
        return '#EF476F'; // Rouge
      case PINStrength.medium:
        return '#FFA500'; // Orange
      case PINStrength.strong:
        return '#06D6A0'; // Vert
    }
  }
}
