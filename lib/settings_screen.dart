import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.onClearHistory,
    required this.onLogout,
    required this.isGuest,
    required this.isDark,
  });

  final void Function() onClearHistory;
  final void Function() onLogout;
  final bool isGuest;
  final bool isDark;

  Color get _card => isDark ? const Color(0xFF1E293B) : Colors.white;
  Color get _border => isDark ? const Color(0xFF334155) : const Color(0xFFE5E7EB);
  Color get _title => isDark ? const Color(0xFFF1F5F9) : const Color(0xFF111827);
  Color get _sub => isDark ? const Color(0xFF94A3B8) : const Color(0xFF4B5563);
  Color get _label => isDark ? const Color(0xFF64748B) : const Color(0xFF9CA3AF);

  Widget _buildOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
    required VoidCallback onTap,
    bool danger = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: danger ? const Color(0xFFFCA5A5).withAlpha(isDark ? 50 : 255) : _border),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: iconColor.withAlpha(20), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 20, color: iconColor),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, 
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, 
                      color: danger ? const Color(0xFFEF4444) : _title)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: TextStyle(fontSize: 12, color: _sub)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: danger ? const Color(0xFFEF4444) : _label),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Settings', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: _title)),
                const SizedBox(height: 6),
                Text('Manage your account and preferences.', style: TextStyle(fontSize: 14, color: _sub)),
                const SizedBox(height: 40),

                Text('PREFERENCES', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _label, letterSpacing: 1.2)),
                const SizedBox(height: 12),
                _buildOption(icon: Icons.notifications, title: 'Notifications', subtitle: 'Manage study reminders', iconColor: const Color(0xFF1D4ED8), onTap: () {}),
                _buildOption(icon: Icons.palette, title: 'Appearance', subtitle: isDark ? 'Dark mode active' : 'Light mode active', iconColor: Colors.purple, onTap: () {}),
                _buildOption(icon: Icons.language, title: 'Language', subtitle: 'English (default)', iconColor: Colors.teal, onTap: () {}),

                const SizedBox(height: 28),
                Text('DATA', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _label, letterSpacing: 1.2)),
                const SizedBox(height: 12),
                _buildOption(
                  icon: Icons.delete_outline,
                  title: 'Clear Quiz History',
                  subtitle: 'Permanently remove all past attempts',
                  iconColor: Colors.orange,
                  danger: false,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        backgroundColor: _card,
                        title: Text('Clear History?', style: TextStyle(color: _title)),
                        content: Text('This will permanently delete all your past quiz attempts.', style: TextStyle(color: _sub)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                          ElevatedButton(
                            onPressed: () { Navigator.pop(ctx); onClearHistory(); },
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                            child: const Text('Clear'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                if (!isGuest)
                  _buildOption(
                    icon: Icons.logout,
                    title: 'Sign Out',
                    subtitle: 'Log out from your account',
                    iconColor: const Color(0xFFEF4444),
                    danger: true,
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: _card,
                          title: Text('Sign Out?', style: TextStyle(color: _title)),
                          content: Text('Are you sure you want to log out?', style: TextStyle(color: _sub)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                            ElevatedButton(
                              onPressed: () { Navigator.pop(ctx); onLogout(); },
                              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFEF4444), foregroundColor: Colors.white),
                              child: const Text('Sign Out'),
                            ),
                          ],
                        ),
                      );
                    },
                  )
                else
                  _buildOption(
                    icon: Icons.login,
                    title: 'Login / Register',
                    subtitle: 'Save your progress in the cloud',
                    iconColor: const Color(0xFF10B981),
                    onTap: onLogout, // For now, reuse logout to trigger "guest to login" flow if needed, or just keep it simple
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
