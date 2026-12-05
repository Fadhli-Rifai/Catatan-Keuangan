import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Import main agar bisa akses 'languageNotifier' & 'themeNotifier'
import '../main.dart';
import '../services/user_service.dart';
import '../models/user_model.dart';
import 'login_page.dart';

// [WAJIB] Import akses ke kamus bahasa
import '../l10n/app_localizations.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isDarkMode = false;
  bool _isLoading = false;
  String _currentLang = 'id'; // Default bahasa lokal

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _isDarkMode = prefs.getBool('is_dark_mode') ?? false;
      _currentLang = prefs.getString('language_code') ?? 'id';
    });
  }

  /// FUNGSI: Ganti Bahasa
  Future<void> _changeLanguage(String? newLang) async {
    if (newLang == null) return;

    // 1. Simpan ke SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', newLang);

    // 2. Update state lokal (dropdown)
    setState(() {
      _currentLang = newLang;
    });

    // 3. Update global notifier agar seluruh aplikasi berubah seketika
    languageNotifier.value = Locale(newLang);
  }

  /// FUNGSI: Ganti Tema
  Future<void> _toggleDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('is_dark_mode', value);

    setState(() => _isDarkMode = value);

    themeNotifier.value =
        value ? ThemeMode.dark : ThemeMode.light;
  }

  /// FUNGSI: Hapus Akun
  Future<void> _deleteAccount() async {
    setState(() => _isLoading = true);

    final l10n = AppLocalizations.of(context)!;

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id');

      if (userId != null) {
        bool success = await UserService.deleteUser(userId);

        if (success) {
          await prefs.clear();

          if (!mounted) return;

          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const LoginPage(),
            ),
            (route) => false,
          );

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.successDelete),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          throw Exception(
            'Gagal menghapus data dari server.',
          );
        }
      }
    } catch (e) {
      if (!mounted) return;

      _showErrorDialog('Error', e.toString());
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showDeleteConfirmation() {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteAccount),
        content: Text(l10n.deleteAccountSub),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              _deleteAccount();
            },
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog() {
    showDialog(
      context: context,
      builder: (ctx) =>
          const _ChangePasswordDialogContent(),
    );
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: 'Catatan Keuangan',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.account_balance_wallet,
        size: 50,
        color: Colors.deepPurple,
      ),
      children: [
        const SizedBox(height: 16),
        const Text(
          'Aplikasi manajemen keuangan pribadi.',
        ),
      ],
    );
  }

  void _showErrorDialog(
    String title,
    String content,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView(
              children: [
                const SizedBox(height: 16),

                // --- BAGIAN 1: TAMPILAN ---
                _buildSectionTitle(l10n.appearance),

                // [FITUR] Dropdown Bahasa
                ListTile(
                  leading: const Icon(
                    Icons.language,
                    color: Colors.deepPurple,
                  ),
                  title: Text(l10n.changeLang),
                  trailing: DropdownButton<String>(
                    value: _currentLang,
                    underline: Container(),
                    items: const [
                      DropdownMenuItem(
                        value: 'id',
                        child: Text('🇮🇩 Indonesia'),
                      ),
                      DropdownMenuItem(
                        value: 'en',
                        child: Text('🇺🇸 English'),
                      ),
                    ],
                    onChanged: _changeLanguage,
                  ),
                ),

                // Switch Dark Mode
                SwitchListTile(
                  secondary: Icon(
                    _isDarkMode
                        ? Icons.dark_mode
                        : Icons.light_mode,
                    color: Colors.deepPurple,
                  ),
                  title: Text(l10n.darkMode),
                  subtitle: Text(l10n.darkModeSub),
                  activeTrackColor: Colors.deepPurple,
                  value: _isDarkMode,
                  onChanged: _toggleDarkMode,
                ),

                const Divider(),

                // --- BAGIAN 2: AKUN ---
                _buildSectionTitle(l10n.account),

                ListTile(
                  leading: const Icon(
                    Icons.lock,
                    color: Colors.deepPurple,
                  ),
                  title: Text(l10n.changePass),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                  ),
                  onTap: _showChangePasswordDialog,
                ),

                const Divider(),

                // --- BAGIAN 3: INFORMASI ---
                _buildSectionTitle(l10n.info),

                ListTile(
                  leading: const Icon(
                    Icons.info_outline,
                    color: Colors.blue,
                  ),
                  title: Text(l10n.about),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                  ),
                  onTap: _showAboutDialog,
                ),

                const Divider(),

                // --- BAGIAN 4: ZONA BAHAYA ---
                _buildSectionTitle(l10n.dangerZone),

                ListTile(
                  leading: const Icon(
                    Icons.delete_forever,
                    color: Colors.red,
                  ),
                  title: Text(
                    l10n.deleteAccount,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    l10n.deleteAccountSub,
                  ),
                  onTap: _showDeleteConfirmation,
                ),
              ],
            ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: Colors.grey.shade600,
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
    );
  }
}

// === WIDGET DIALOG PASSWORD ===

class _ChangePasswordDialogContent
    extends StatefulWidget {
  const _ChangePasswordDialogContent();

  @override
  State<_ChangePasswordDialogContent>
      createState() =>
          __ChangePasswordDialogContentState();
}

class __ChangePasswordDialogContentState
    extends State<_ChangePasswordDialogContent> {
  final _formKey = GlobalKey<FormState>();

  final _oldPassController =
      TextEditingController();
  final _newPassController =
      TextEditingController();
  final _confirmPassController =
      TextEditingController();

  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isSaving = false;

  @override
  void dispose() {
    _oldPassController.dispose();
    _newPassController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }

  Future<void> _submitChangePassword() async {
    final l10n = AppLocalizations.of(context)!;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isSaving = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id');

      if (userId == null) {
        throw Exception('User ID not found');
      }

      final UserModel? currentUser =
          await UserService.getUserById(userId);

      if (currentUser == null) {
        throw Exception('User not found');
      }

      if (currentUser.password !=
          _oldPassController.text) {
        throw Exception(l10n.errorOldPass);
      }

      final updateData = {
        'password': _newPassController.text,
      };

      bool success =
          await UserService.updateUserProfile(
        userId,
        updateData,
      );

      if (!mounted) return;

      if (success) {
        Navigator.pop(context);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.successPass),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        throw Exception(
          'Failed to update password',
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e
                .toString()
                .replaceAll('Exception: ', ''),
          ),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.changePass),
      content: SizedBox(
        width: double.maxFinite,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Password Lama
                TextFormField(
                  controller: _oldPassController,
                  obscureText: _obscureOld,
                  decoration: InputDecoration(
                    labelText: l10n.passOld,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureOld
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureOld =
                              !_obscureOld;
                        });
                      },
                    ),
                  ),
                  validator: (val) =>
                      val!.isEmpty
                          ? l10n.required
                          : null,
                ),

                const SizedBox(height: 16),

                // Password Baru
                TextFormField(
                  controller: _newPassController,
                  obscureText: _obscureNew,
                  decoration: InputDecoration(
                    labelText: l10n.passNew,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureNew
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureNew =
                              !_obscureNew;
                        });
                      },
                    ),
                  ),
                  validator: (val) {
                    if (val == null ||
                        val.isEmpty) {
                      return l10n.required;
                    }

                    if (val.length < 6) {
                      return l10n.minChar;
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Konfirmasi Password
                TextFormField(
                  controller:
                      _confirmPassController,
                  obscureText: _obscureConfirm,
                  decoration: InputDecoration(
                    labelText: l10n.passConfirm,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirm
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureConfirm =
                              !_obscureConfirm;
                        });
                      },
                    ),
                  ),
                  validator: (val) {
                    if (val !=
                        _newPassController.text) {
                      return l10n.passMismatch;
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving
              ? null
              : () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        ElevatedButton(
          onPressed:
              _isSaving
                  ? null
                  : _submitChangePassword,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
          ),
          child: _isSaving
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : Text(l10n.save),
        ),
      ],
    );
  }
}