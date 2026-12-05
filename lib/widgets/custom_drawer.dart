import 'package:flutter/material.dart';
import '../pages/settings_page.dart';
import '../l10n/app_localizations.dart';

class CustomDrawer extends StatelessWidget {
  final String? name;
  final String? email;
  final String? avatar;

  final VoidCallback onLogout;
  final VoidCallback onProfileTap;

  const CustomDrawer({
    super.key,
    required this.name,
    required this.email,
    required this.avatar,
    required this.onLogout,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Drawer(
      child: Column(
        children: [
          _buildDrawerHeader(name, email, avatar),

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.home,
                    color: Colors.deepPurple,
                  ),
                  title: Text(l10n.menuHome),
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),

                ListTile(
                  leading: const Icon(
                    Icons.person,
                    color: Colors.deepPurple,
                  ),
                  title: Text(l10n.menuProfile),
                  onTap: onProfileTap,
                ),

                ListTile(
                  leading: const Icon(
                    Icons.settings,
                    color: Colors.deepPurple,
                  ),
                  title: Text(l10n.menuSettings),
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const SettingsPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          const Divider(),

          ListTile(
            leading: const Icon(
              Icons.logout,
              color: Colors.red,
            ),
            title: Text(l10n.menuLogout),
            onTap: onLogout,
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader(
    String? name,
    String? email,
    String? avatar,
  ) {
    final displayName = name ?? 'Pengguna';
    final displayEmail = email ?? '-';

    return UserAccountsDrawerHeader(
      accountName: Text(
        displayName,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      accountEmail: Text(displayEmail),
      currentAccountPicture: CircleAvatar(
        backgroundColor: Colors.grey.shade300,
        backgroundImage:
            (avatar != null && avatar.isNotEmpty)
                ? NetworkImage(avatar)
                : null,
        child: (avatar == null || avatar.isEmpty)
            ? Icon(
                Icons.person,
                size: 40,
                color: Colors.grey.shade700,
              )
            : null,
      ),
      decoration: const BoxDecoration(
        color: Colors.deepPurple,
      ),
    );
  }
}