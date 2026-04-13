import 'package:flutter/material.dart';
import 'package:quiz/models/user_profile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.profile,
    required this.onLogout,
    required this.isGuest,
    required this.isDark,
  });

  final UserProfile profile;
  final void Function() onLogout;
  final bool isGuest;
  final bool isDark;

  Color get _card => isDark ? const Color(0xFF1E293B) : Colors.white;
  Color get _border => isDark ? const Color(0xFF334155) : const Color(0xFFE5E7EB);
  Color get _title => isDark ? const Color(0xFFF1F5F9) : const Color(0xFF111827);
  Color get _sub => isDark ? const Color(0xFF94A3B8) : const Color(0xFF4B5563);

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF1D4ED8).withAlpha(15), 
              borderRadius: BorderRadius.circular(10)
            ),
            child: Icon(icon, size: 20, color: Color(0xFF6366F1)),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 10, color: _sub, fontWeight: FontWeight.w700, letterSpacing: 0.8)),
              const SizedBox(height: 4),
              Text(value, style: TextStyle(fontSize: 15, color: _title, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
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
            padding: const EdgeInsets.all(40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('My Profile', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: _title)),
                const SizedBox(height: 6),
                Text(isGuest ? 'Join our community to unlock all features.' : 'Your personal account details.', 
                  style: TextStyle(fontSize: 14, color: _sub)),
                const SizedBox(height: 40),

                if (isGuest) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: _card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _border),
                      boxShadow: [BoxShadow(color: Colors.black.withAlpha(isDark ? 20 : 5), blurRadius: 10)],
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.account_circle_outlined, size: 64, color: Color(0xFF6366F1)),
                        const SizedBox(height: 20),
                        Text('Guest User', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _title)),
                        const SizedBox(height: 8),
                        Text(
                          'Sign in to sync your quiz history, track progress across devices, and compete on the global leaderboard.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13, color: _sub, height: 1.5),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: onLogout, // Navigate to login
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6366F1),
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text('Login or Create Account', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                ] else ...[
                  // Avatar
                  Center(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 48,
                          backgroundColor: const Color(0xFF6366F1),
                          child: Text(
                            profile.username[0].toUpperCase(),
                            style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(profile.username, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _title)),
                        const SizedBox(height: 4),
                        Text('Active Student', style: TextStyle(fontSize: 13, color: _sub)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  _buildInfoRow(Icons.person, 'USERNAME', profile.username),
                  _buildInfoRow(Icons.email_outlined, 'EMAIL ADDRESS', profile.email.isEmpty ? 'Not provided' : profile.email),
                  _buildInfoRow(Icons.phone_outlined, 'MOBILE NUMBER', profile.phone.isEmpty ? 'Not provided' : profile.phone),

                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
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
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? const Color(0xFF422006).withAlpha(0) : const Color(0xFFFEF2F2),
                        foregroundColor: const Color(0xFFEF4444),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: Color(0xFFFCA5A5)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: const Icon(Icons.logout, size: 18),
                      label: const Text('Sign Out', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
