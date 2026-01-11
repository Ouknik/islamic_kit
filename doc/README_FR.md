# Guide du développeur - Islamic Kit

## Vue d'ensemble

**Islamic Kit** est une bibliothèque Flutter complète conçue pour faciliter l'ajout de contenu islamique à n'importe quelle application Flutter sans avoir besoin de concevoir une interface utilisateur complexe ou une logique de programmation compliquée.

## Fonctionnalités principales

### 📖 Module du Coran
- Texte complet du Coran (fonctionne hors ligne)
- Structure des sourates et versets
- Fonction de recherche dans le Coran
- Système de wird quotidien

### 🕌 Module des horaires de prière
- Calcul précis des horaires de prière
- Support de plusieurs méthodes de calcul:
  - Ligue Islamique Mondiale
  - Umm Al-Qura (Arabie Saoudite)
  - Autorité Générale Égyptienne
  - ISNA (Amérique du Nord)
  - Université des Sciences Islamiques de Karachi
  - Institut de Géophysique de Téhéran
- Notifications automatiques pour les heures de prière

### 📿 Module des Adhkar
- Adhkar du matin
- Adhkar du soir
- Adhkar après la prière
- Adhkar du sommeil
- Rappels automatiques

### 📜 Module des Hadiths
- Notifications quotidiennes de hadiths
- Collection des Quarante Nawawi
- Traductions multilingues

### 🔔 Système de notifications
- Notifications locales (fonctionnent même lorsque l'application est fermée)
- Planification intelligente basée sur:
  - Les horaires de prière
  - Les préférences de l'utilisateur
  - Les heures spécifiées

## Installation

Ajoutez la bibliothèque à votre fichier `pubspec.yaml`:

```yaml
dependencies:
  islamic_kit: ^1.0.0
```

Puis exécutez:
```bash
flutter pub get
```

## Utilisation de base

### Configuration simple (sans configuration)

```dart
import 'package:flutter/material.dart';
import 'package:islamic_kit/islamic_kit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialiser Islamic Kit
  await IslamicKit.autoInit();
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    _checkOnboarding();
  }

  Future<void> _checkOnboarding() async {
    if (IslamicKit.shouldShowOnboarding()) {
      await Future.delayed(Duration(seconds: 1));
      IslamicKit.showOnboarding(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mon Application')),
      body: Center(child: Text('Bienvenue!')),
    );
  }
}
```

C'est tout! La bibliothèque va:
1. ✅ Détecter le premier lancement
2. ✅ Afficher les écrans d'accueil
3. ✅ Sauvegarder les décisions de l'utilisateur
4. ✅ Planifier les notifications
5. ✅ Tout gérer en interne

## Utilisation avancée

Pour les développeurs qui veulent plus de contrôle:

```dart
// Vérifier les préférences de l'utilisateur
final config = IslamicKit.getUserPreferences();

// Activer/désactiver des fonctionnalités spécifiques
await IslamicKit.enablePrayerReminders();
await IslamicKit.disablePrayerReminders();
await IslamicKit.enableAdhkar();
await IslamicKit.disableAdhkar();

// Changer la langue
await IslamicKit.setLanguage('fr'); // ar, en, fr

// Réinitialiser l'écran d'accueil (pour les tests)
await IslamicKit.resetOnboarding();

// Initialisation avec configuration personnalisée
await IslamicKit.autoInit(
  config: IslamicKitConfig(
    defaultLanguage: 'fr',
    enablePrayerReminders: true,
    enableAdhkarReminders: true,
    enableQuranWird: true,
    enableDailyHadith: true,
    calculationMethod: PrayerCalculationMethod.muslimWorldLeague,
  ),
);
```

## Support des langues

- 🇸🇦 Arabe
- 🇬🇧 Anglais
- 🇫🇷 Français

## Support des plateformes

- ✅ iOS
- ✅ Android
- 🚧 Web (bientôt)
- 🚧 macOS (bientôt)
- 🚧 Windows (bientôt)
- 🚧 Linux (bientôt)

## API principale

### Initialisation
- `IslamicKit.autoInit()` - Initialiser la bibliothèque
- `IslamicKit.shouldShowOnboarding()` - Vérifier si l'accueil doit être affiché
- `IslamicKit.showOnboarding()` - Afficher les écrans d'accueil

### Gestion des fonctionnalités
- `IslamicKit.enablePrayerReminders()` - Activer les rappels de prière
- `IslamicKit.disablePrayerReminders()` - Désactiver les rappels de prière
- `IslamicKit.enableAdhkar()` - Activer les rappels d'adhkar
- `IslamicKit.disableAdhkar()` - Désactiver les rappels d'adhkar

### Paramètres
- `IslamicKit.getUserPreferences()` - Obtenir les paramètres de l'utilisateur
- `IslamicKit.setLanguage()` - Changer la langue
- `IslamicKit.getLanguage()` - Obtenir la langue actuelle
- `IslamicKit.resetOnboarding()` - Réinitialiser l'accueil

## Licence

Ce projet est sous licence MIT - voir le fichier [LICENSE](LICENSE) pour plus de détails.

---

Fait avec ❤️ pour la Oummah musulmane
