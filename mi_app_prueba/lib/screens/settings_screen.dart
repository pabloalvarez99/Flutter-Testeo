import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _biometricEnabled = false;
  double _fontSize = 16.0;
  String _selectedLanguage = 'Español';

  final List<String> _languages = ['Español', 'English', 'Français', 'Deutsch'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              _showHelpDialog();
            },
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, child) {
          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              // Sección de Apariencia
              _buildSectionHeader('Apariencia', Icons.palette),
              const SizedBox(height: 8),
              
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Modo Oscuro'),
                      subtitle: const Text('Cambiar entre tema claro y oscuro'),
                      secondary: const Icon(Icons.dark_mode),
                      value: _darkModeEnabled,
                      onChanged: (value) {
                        setState(() {
                          _darkModeEnabled = value;
                        });
                        if (value) {
                          appProvider.toggleTheme();
                        }
                      },
                    ),
                    ListTile(
                      title: const Text('Tamaño de Fuente'),
                      subtitle: Text('${_fontSize.round()}px'),
                      leading: const Icon(Icons.text_fields),
                      trailing: SizedBox(
                        width: 200,
                        child: Slider(
                          value: _fontSize,
                          min: 12.0,
                          max: 24.0,
                          divisions: 12,
                          label: '${_fontSize.round()}px',
                          onChanged: (value) {
                            setState(() {
                              _fontSize = value;
                            });
                          },
                        ),
                      ),
                    ),
                    ListTile(
                      title: const Text('Idioma'),
                      subtitle: Text(_selectedLanguage),
                      leading: const Icon(Icons.language),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showLanguageDialog(),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Sección de Notificaciones
              _buildSectionHeader('Notificaciones', Icons.notifications),
              const SizedBox(height: 8),
              
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Notificaciones Push'),
                      subtitle: const Text('Recibir notificaciones de la aplicación'),
                      secondary: const Icon(Icons.push_pin),
                      value: _notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          _notificationsEnabled = value;
                        });
                      },
                    ),
                    if (_notificationsEnabled) ...[
                      ListTile(
                        title: const Text('Sonido'),
                        subtitle: const Text('Reproducir sonido en notificaciones'),
                        leading: const Icon(Icons.volume_up),
                        trailing: Switch(
                          value: true,
                          onChanged: (value) {},
                        ),
                      ),
                      ListTile(
                        title: const Text('Vibración'),
                        subtitle: const Text('Vibrar al recibir notificaciones'),
                        leading: const Icon(Icons.vibration),
                        trailing: Switch(
                          value: true,
                          onChanged: (value) {},
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Sección de Seguridad
              _buildSectionHeader('Seguridad', Icons.security),
              const SizedBox(height: 8),
              
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Autenticación Biométrica'),
                      subtitle: const Text('Usar huella dactilar o Face ID'),
                      secondary: const Icon(Icons.fingerprint),
                      value: _biometricEnabled,
                      onChanged: (value) {
                        setState(() {
                          _biometricEnabled = value;
                        });
                      },
                    ),
                    ListTile(
                      title: const Text('Cambiar Contraseña'),
                      subtitle: const Text('Actualizar contraseña de acceso'),
                      leading: const Icon(Icons.lock),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showMessage('Cambiar contraseña'),
                    ),
                    ListTile(
                      title: const Text('Autenticación de Dos Factores'),
                      subtitle: const Text('Configurar 2FA para mayor seguridad'),
                      leading: const Icon(Icons.verified_user),
                      trailing: Switch(
                        value: false,
                        onChanged: (value) {},
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Sección de Datos
              _buildSectionHeader('Datos y Almacenamiento', Icons.storage),
              const SizedBox(height: 8),
              
              Card(
                child: Column(
                  children: [
                    ListTile(
                      title: const Text('Almacenamiento'),
                      subtitle: const Text('Gestionar espacio de almacenamiento'),
                      leading: const Icon(Icons.sd_storage),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showStorageInfo(),
                    ),
                    ListTile(
                      title: const Text('Exportar Datos'),
                      subtitle: const Text('Descargar todos tus datos'),
                      leading: const Icon(Icons.download),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showMessage('Exportar datos'),
                    ),
                    ListTile(
                      title: const Text('Eliminar Datos'),
                      subtitle: const Text('Borrar todos los datos de la aplicación'),
                      leading: const Icon(Icons.delete_forever),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showDeleteConfirmation(),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Sección de Acerca de
              _buildSectionHeader('Acerca de', Icons.info),
              const SizedBox(height: 8),
              
              Card(
                child: Column(
                  children: [
                    ListTile(
                      title: const Text('Versión'),
                      subtitle: const Text('1.0.0'),
                      leading: const Icon(Icons.info_outline),
                    ),
                    ListTile(
                      title: const Text('Términos y Condiciones'),
                      subtitle: const Text('Leer términos de uso'),
                      leading: const Icon(Icons.description),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showMessage('Términos y condiciones'),
                    ),
                    ListTile(
                      title: const Text('Política de Privacidad'),
                      subtitle: const Text('Información sobre privacidad'),
                      leading: const Icon(Icons.privacy_tip),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showMessage('Política de privacidad'),
                    ),
                    ListTile(
                      title: const Text('Contacto'),
                      subtitle: const Text('Soporte y contacto'),
                      leading: const Icon(Icons.contact_support),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showContactDialog(),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Botón de Restaurar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _showRestoreDialog(),
                  icon: const Icon(Icons.restore),
                  label: const Text('Restaurar Configuración por Defecto'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Theme.of(context).primaryColor),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Seleccionar Idioma'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _languages.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(_languages[index]),
                trailing: _selectedLanguage == _languages[index]
                    ? const Icon(Icons.check, color: Colors.green)
                    : null,
                onTap: () {
                  setState(() {
                    _selectedLanguage = _languages[index];
                  });
                  Navigator.pop(context);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ayuda'),
        content: const Text(
          'Esta pantalla te permite personalizar la aplicación según tus preferencias. '
          'Puedes cambiar el tema, notificaciones, seguridad y más.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Entendido'),
          ),
        ],
      ),
    );
  }

  void _showStorageInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Información de Almacenamiento'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Aplicación: 15.2 MB'),
            Text('Datos del usuario: 2.1 MB'),
            Text('Caché: 8.7 MB'),
            Text('Total: 26.0 MB'),
          ],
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

  void _showDeleteConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar Eliminación'),
        content: const Text(
          '¿Estás seguro de que quieres eliminar todos los datos? '
          'Esta acción no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showMessage('Datos eliminados');
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  void _showRestoreDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Restaurar Configuración'),
        content: const Text(
          '¿Estás seguro de que quieres restaurar la configuración por defecto? '
          'Se perderán todos los cambios personalizados.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showMessage('Configuración restaurada');
            },
            child: const Text('Restaurar'),
          ),
        ],
      ),
    );
  }

  void _showContactDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Contacto'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Email: soporte@miapp.com'),
            Text('Teléfono: +34 900 123 456'),
            Text('Horario: L-V 9:00-18:00'),
          ],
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

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

