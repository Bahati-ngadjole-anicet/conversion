import 'dart:io';

// Fonction : Arabe -> Romain
String arabeVersRomain(int nombre) {
  if (nombre <= 0 || nombre > 3999) {
    throw Exception("Le nombre doit être entre 1 et 3999.");
  }

  List<int> valeurs = [
    1000, 900, 500, 400,
    100, 90, 50, 40,
    10, 9, 5, 4,
    1
  ];

  List<String> symboles = [
    "M", "CM", "D", "CD",
    "C", "XC", "L", "XL",
    "X", "IX", "V", "IV",
    "I"
  ];

  String resultat = "";

  for (int i = 0; i < valeurs.length; i++) {
    while (nombre >= valeurs[i]) {
      resultat += symboles[i];
      nombre -= valeurs[i];
    }
  }

  return resultat;
}

// Fonction : Romain -> Arabe
int romainVersArabe(String romain) {
  romain = romain.toUpperCase();

  Map<String, int> valeurs = {
    "I": 1,
    "V": 5,
    "X": 10,
    "L": 50,
    "C": 100,
    "D": 500,
    "M": 1000
  };

  int total = 0;
  int precedent = 0;

  for (int i = romain.length - 1; i >= 0; i--) {
    String lettre = romain[i];

    if (!valeurs.containsKey(lettre)) {
      throw Exception("Nombre romain invalide.");
    }

    int valeur = valeurs[lettre]!;

    if (valeur < precedent) {
      total -= valeur;
    } else {
      total += valeur;
      precedent = valeur;
    }
  }

  if (total <= 0 || total > 3999) {
    throw Exception("Le nombre romain dépasse la limite (1 - 3999).");
  }

  return total;
}

void main() {
  print("Choisissez une option :");
  print("1 - Arabe vers Romain");
  print("2 - Romain vers Arabe");

  String? choix = stdin.readLineSync();

  if (choix == "1") {
    print("Entrez un nombre (1 - 3999) :");
    int nombre = int.parse(stdin.readLineSync()!);

    try {
      print("Résultat : ${arabeVersRomain(nombre)}");
    } catch (e) {
      print(e);
    }

  } else if (choix == "2") {
    print("Entrez un nombre romain :");
    String romain = stdin.readLineSync()!;

    try {
      print("Résultat : ${romainVersArabe(romain)}");
    } catch (e) {
      print(e);
    }

  } else {
    print("Option invalide.");
  }
}