import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  String _selectedLanguage = 'es';
  double _fontSize = 16.0;
  bool _notificationsEnabled = true;
  String _userName = 'Usuario';
  String _userEmail = 'usuario@ejemplo.com';

  // Getters
  bool get isDarkMode => _isDarkMode;
  String get selectedLanguage => _selectedLanguage;
  double get fontSize => _fontSize;
  bool get notificationsEnabled => _notificationsEnabled;
  String get userName => _userName;
  String get userEmail => _userEmail;

  // Constructor
  AppProvider() {
    _loadSettings();
  }

  // Cargar configuración guardada
  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
      _selectedLanguage = prefs.getString('selectedLanguage') ?? 'es';
      _fontSize = prefs.getDouble('fontSize') ?? 16.0;
      _notificationsEnabled = prefs.getBool('notificationsEnabled') ?? true;
      _userName = prefs.getString('userName') ?? 'Usuario';
      _userEmail = prefs.getString('userEmail') ?? 'usuario@ejemplo.com';
      notifyListeners();
    } catch (e) {
      // Si hay error, usar valores por defecto
      debugPrint('Error loading settings: $e');
    }
  }

  // Guardar configuración
  Future<void> _saveSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isDarkMode', _isDarkMode);
      await prefs.setString('selectedLanguage', _selectedLanguage);
      await prefs.setDouble('fontSize', _fontSize);
      await prefs.setBool('notificationsEnabled', _notificationsEnabled);
      await prefs.setString('userName', _userName);
      await prefs.setString('userEmail', _userEmail);
    } catch (e) {
      debugPrint('Error saving settings: $e');
    }
  }

  // Cambiar tema
  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    await _saveSettings();
    notifyListeners();
  }

  // Cambiar idioma
  Future<void> changeLanguage(String language) async {
    _selectedLanguage = language;
    await _saveSettings();
    notifyListeners();
  }

  // Cambiar tamaño de fuente
  Future<void> changeFontSize(double size) async {
    _fontSize = size;
    await _saveSettings();
    notifyListeners();
  }

  // Cambiar estado de notificaciones
  Future<void> toggleNotifications() async {
    _notificationsEnabled = !_notificationsEnabled;
    await _saveSettings();
    notifyListeners();
  }

  // Actualizar información del usuario
  Future<void> updateUserInfo(String name, String email) async {
    _userName = name;
    _userEmail = email;
    await _saveSettings();
    notifyListeners();
  }

  // Restaurar configuración por defecto
  Future<void> resetToDefaults() async {
    _isDarkMode = false;
    _selectedLanguage = 'es';
    _fontSize = 16.0;
    _notificationsEnabled = true;
    _userName = 'Usuario';
    _userEmail = 'usuario@ejemplo.com';
    await _saveSettings();
    notifyListeners();
  }

  // Obtener tema actual
  ThemeData getCurrentTheme() {
    if (_isDarkMode) {
      return ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2196F3),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Color(0xFF1976D2),
          foregroundColor: Colors.white,
        ),
        cardTheme: CardThemeData(
          color: Colors.grey[800],
          elevation: 2,
        ),
        scaffoldBackgroundColor: Colors.grey[900],
      );
    } else {
      return ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2196F3),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Color(0xFF2196F3),
          foregroundColor: Colors.white,
        ),
      );
    }
  }

  // Obtener idioma actual
  String getCurrentLanguage() {
    switch (_selectedLanguage) {
      case 'en':
        return 'English';
      case 'fr':
        return 'Français';
      case 'de':
        return 'Deutsch';
      default:
        return 'Español';
    }
  }

  // Obtener texto localizado
  String getLocalizedText(String key) {
    final Map<String, Map<String, String>> translations = {
      'es': {
        'home': 'Inicio',
        'profile': 'Perfil',
        'settings': 'Configuración',
        'about': 'Acerca de',
        'welcome': '¡Bienvenido a Mi App Prueba!',
        'description': 'Esta es una aplicación de demostración que muestra las capacidades de Flutter.',
        'features': 'Funcionalidades',
        'theme': 'Tema',
        'language': 'Idioma',
        'notifications': 'Notificaciones',
        'security': 'Seguridad',
        'data': 'Datos y Almacenamiento',
        'contact': 'Contacto',
        'help': 'Ayuda',
        'version': 'Versión',
        'privacy': 'Política de Privacidad',
        'terms': 'Términos y Condiciones',
      },
      'en': {
        'home': 'Home',
        'profile': 'Profile',
        'settings': 'Settings',
        'about': 'About',
        'welcome': 'Welcome to My Test App!',
        'description': 'This is a demo application that showcases Flutter capabilities.',
        'features': 'Features',
        'theme': 'Theme',
        'language': 'Language',
        'notifications': 'Notifications',
        'security': 'Security',
        'data': 'Data & Storage',
        'contact': 'Contact',
        'help': 'Help',
        'version': 'Version',
        'privacy': 'Privacy Policy',
        'terms': 'Terms & Conditions',
      },
      'fr': {
        'home': 'Accueil',
        'profile': 'Profil',
        'settings': 'Paramètres',
        'about': 'À propos',
        'welcome': 'Bienvenue dans Mon App Test!',
        'description': 'Ceci est une application de démonstration qui présente les capacités de Flutter.',
        'features': 'Fonctionnalités',
        'theme': 'Thème',
        'language': 'Langue',
        'notifications': 'Notifications',
        'security': 'Sécurité',
        'data': 'Données et Stockage',
        'contact': 'Contact',
        'help': 'Aide',
        'version': 'Version',
        'privacy': 'Politique de Confidentialité',
        'terms': 'Termes et Conditions',
      },
      'de': {
        'home': 'Startseite',
        'profile': 'Profil',
        'settings': 'Einstellungen',
        'about': 'Über',
        'welcome': 'Willkommen in Meiner Test-App!',
        'description': 'Dies ist eine Demo-Anwendung, die die Fähigkeiten von Flutter zeigt.',
        'features': 'Funktionen',
        'theme': 'Thema',
        'language': 'Sprache',
        'notifications': 'Benachrichtigungen',
        'security': 'Sicherheit',
        'data': 'Daten & Speicher',
        'contact': 'Kontakt',
        'help': 'Hilfe',
        'version': 'Version',
        'privacy': 'Datenschutzrichtlinie',
        'terms': 'Nutzungsbedingungen',
      },
    };

    return translations[_selectedLanguage]?[key] ?? 
           translations['es']?[key] ?? 
           key;
  }

  // Obtener estadísticas del usuario
  Map<String, dynamic> getUserStats() {
    return {
      'daysActive': 7,
      'activities': 12,
      'achievements': 3,
      'lastLogin': DateTime.now().subtract(const Duration(hours: 2)),
      'totalTime': const Duration(hours: 24, minutes: 30),
    };
  }

  // Simular actualización de datos
  Future<void> refreshData() async {
    // Simular delay de red
    await Future.delayed(const Duration(milliseconds: 500));
    notifyListeners();
  }

  // Verificar si hay actualizaciones disponibles
  Future<bool> checkForUpdates() async {
    // Simular verificación de actualizaciones
    await Future.delayed(const Duration(milliseconds: 300));
    return false; // No hay actualizaciones por ahora
  }

  // Exportar datos del usuario
  Future<String> exportUserData() async {
    // Simular exportación
    await Future.delayed(const Duration(milliseconds: 1000));
    return '''
{
  "userInfo": {
    "name": "$_userName",
    "email": "$_userEmail"
  },
  "settings": {
    "isDarkMode": $_isDarkMode,
    "language": "$_selectedLanguage",
    "fontSize": $_fontSize,
    "notifications": $_notificationsEnabled
  },
  "stats": {
    "daysActive": 7,
    "activities": 12,
    "achievements": 3
  },
  "exportDate": "${DateTime.now().toIso8601String()}"
}
    '''.trim();
  }

  // Limpiar caché
  Future<void> clearCache() async {
    // Simular limpieza de caché
    await Future.delayed(const Duration(milliseconds: 800));
    notifyListeners();
  }

  // Obtener información del sistema
  Map<String, String> getSystemInfo() {
    return {
      'appVersion': '1.0.0',
      'buildNumber': '1',
      'flutterVersion': '3.9.0',
      'dartVersion': '3.9.0',
      'platform': 'Android/iOS/Web/Desktop',
      'deviceInfo': 'Simulated Device',
    };
  }
}

