import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Acerca de'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => _shareApp(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Logo y nombre de la app
            Center(
              child: Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.flutter_dash,
                      size: 80,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Mi App Prueba',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Versión 1.0.0',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Build 1',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Descripción
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Descripción',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Mi App Prueba es una aplicación de demostración desarrollada con Flutter '
                      'que muestra las capacidades del framework para crear aplicaciones móviles '
                      'modernas y funcionales.',
                      style: TextStyle(fontSize: 16, height: 1.5),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Esta aplicación incluye múltiples pantallas, navegación con barra inferior, '
                      'gestión de estado con Provider, y una interfaz de usuario atractiva '
                      'siguiendo las mejores prácticas de Material Design.',
                      style: TextStyle(fontSize: 16, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Características
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Características Principales',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildFeatureItem('Navegación intuitiva con múltiples pantallas'),
                    _buildFeatureItem('Gestión de estado global con Provider'),
                    _buildFeatureItem('Interfaz de usuario moderna y responsive'),
                    _buildFeatureItem('Temas personalizables (claro/oscuro)'),
                    _buildFeatureItem('Configuraciones avanzadas del usuario'),
                    _buildFeatureItem('Perfil de usuario editable'),
                    _buildFeatureItem('Soporte para múltiples idiomas'),
                    _buildFeatureItem('Notificaciones configurables'),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Información técnica
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Información Técnica',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildTechInfo('Framework', 'Flutter'),
                    _buildTechInfo('Lenguaje', 'Dart'),
                    _buildTechInfo('Versión de Flutter', '3.9.0'),
                    _buildTechInfo('Versión de Dart', '3.9.0'),
                    _buildTechInfo('Plataformas', 'Android, iOS, Web, Desktop'),
                    _buildTechInfo('Arquitectura', 'Provider Pattern'),
                    _buildTechInfo('UI Framework', 'Material Design 3'),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Enlaces útiles
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Enlaces Útiles',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildLinkItem(
                      'Documentación de Flutter',
                      'https://flutter.dev/docs',
                      Icons.description,
                    ),
                    _buildLinkItem(
                      'Comunidad Flutter',
                      'https://flutter.dev/community',
                      Icons.people,
                    ),
                    _buildLinkItem(
                      'GitHub de Flutter',
                      'https://github.com/flutter/flutter',
                      Icons.code,
                    ),
                    _buildLinkItem(
                      'Pub.dev (Paquetes)',
                      'https://pub.dev',
                      Icons.inventory,
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Créditos
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Créditos y Agradecimientos',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Esta aplicación fue desarrollada como proyecto de demostración '
                      'para mostrar las capacidades de Flutter y las mejores prácticas '
                      'de desarrollo móvil.',
                      style: TextStyle(fontSize: 16, height: 1.5),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Agradecimientos especiales a:',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    _buildCreditItem('Equipo de Flutter', 'por el increíble framework'),
                    _buildCreditItem('Comunidad Flutter', 'por el soporte continuo'),
                    _buildCreditItem('Material Design', 'por las guías de diseño'),
                    _buildCreditItem('Provider Package', 'por la gestión de estado'),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Información de contacto
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Contacto y Soporte',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildContactItem(
                      'Email',
                      'soporte@miapp.com',
                      Icons.email,
                      () => _launchEmail('soporte@miapp.com'),
                    ),
                    _buildContactItem(
                      'Teléfono',
                      '+34 900 123 456',
                      Icons.phone,
                      () => _launchPhone('+34900123456'),
                    ),
                    _buildContactItem(
                      'Sitio Web',
                      'www.miapp.com',
                      Icons.language,
                      () => _launchUrl('https://www.miapp.com'),
                    ),
                    _buildContactItem(
                      'Horario de Atención',
                      'Lunes a Viernes: 9:00 - 18:00',
                      Icons.access_time,
                      null,
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Botones de acción
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _rateApp(context),
                    icon: const Icon(Icons.star),
                    label: const Text('Calificar App'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _shareApp(context),
                    icon: const Icon(Icons.share),
                    label: const Text('Compartir'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _showPrivacyPolicy(context),
                icon: const Icon(Icons.privacy_tip),
                label: const Text('Política de Privacidad'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Footer
            Center(
              child: Column(
                children: [
                  Text(
                    '© 2024 Mi App Prueba. Todos los derechos reservados.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Desarrollado con ❤️ usando Flutter',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            size: 20,
            color: Colors.green[600],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTechInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkItem(String title, String url, IconData icon) {
    return Builder(
      builder: (context) => ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(title),
        trailing: const Icon(Icons.open_in_new),
        onTap: () => _launchUrl(url),
      ),
    );
  }

  Widget _buildCreditItem(String name, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.favorite,
            size: 16,
            color: Colors.red[400],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(
    String label,
    String value,
    IconData icon,
    VoidCallback? onTap,
  ) {
    return Builder(
      builder: (context) => ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(label),
        subtitle: Text(value),
        trailing: onTap != null ? const Icon(Icons.arrow_forward_ios) : null,
        onTap: onTap,
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _launchEmail(String email) async {
    final Uri uri = Uri.parse('mailto:$email');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _launchPhone(String phone) async {
    final Uri uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _rateApp(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Redirigiendo a la tienda de aplicaciones...'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _shareApp(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Compartiendo aplicación...'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showPrivacyPolicy(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Política de Privacidad'),
        content: const SingleChildScrollView(
          child: Text(
            'Esta aplicación respeta tu privacidad y no recopila información personal '
            'sin tu consentimiento explícito. Todos los datos se almacenan localmente '
            'en tu dispositivo y no se comparten con terceros.\n\n'
            'Para más información, visita nuestra política de privacidad completa '
            'en nuestro sitio web.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}

