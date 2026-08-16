import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/location_provider.dart';
import '../theme/app_theme.dart';
import 'order_history_screen.dart';
import 'zip_entry_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final location = context.watch<LocationProvider>().selected;

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: AppColors.primary, size: 30),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Kavitha R', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                        SizedBox(height: 2),
                        Text('+91 98xxxxxx10', style: TextStyle(color: Colors.white70, fontSize: 12.5)),
                        Text('kavitha@example.com', style: TextStyle(color: Colors.white70, fontSize: 12.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _SectionLabel('Delivery Address'),
            const SizedBox(height: 8),
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ZipEntryScreen()),
              ),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_on_outlined, color: AppColors.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            location == null ? 'No address set' : '${location.locality}, ${location.city}',
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                          ),
                          if (location != null)
                            Text('PIN ${location.zip} · ETA ~${location.etaMinutes} mins',
                                style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppColors.textMuted),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            _SectionLabel('Manage'),
            const SizedBox(height: 8),
            _MenuTile(
              icon: Icons.receipt_long_outlined,
              label: 'My Orders',
              subtitle: 'Track, reorder or view order history',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const OrderHistoryScreen()),
              ),
            ),
            _MenuTile(
              icon: Icons.location_city_outlined,
              label: 'Saved Addresses',
              subtitle: 'Home, work & other addresses',
              onTap: () => _comingSoon(context),
            ),
            _MenuTile(
              icon: Icons.account_balance_wallet_outlined,
              label: 'Payment Methods',
              subtitle: 'UPI, cards & wallet',
              onTap: () => _comingSoon(context),
            ),
            _MenuTile(
              icon: Icons.notifications_none,
              label: 'Notifications',
              subtitle: 'Offers, order updates',
              onTap: () => _comingSoon(context),
            ),
            const SizedBox(height: 20),
            _SectionLabel('Support'),
            const SizedBox(height: 8),
            _MenuTile(
              icon: Icons.help_outline,
              label: 'Help & Support',
              subtitle: 'FAQs and contact us',
              onTap: () => _comingSoon(context),
            ),
            _MenuTile(
              icon: Icons.info_outline,
              label: 'About Farm Fresh',
              subtitle: 'App version 1.0.0 (demo)',
              onTap: () => _comingSoon(context),
            ),
            _MenuTile(
              icon: Icons.logout,
              label: 'Log Out',
              subtitle: null,
              iconColor: AppColors.danger,
              labelColor: AppColors.danger,
              onTap: () => _comingSoon(context),
            ),
          ],
        ),
      ),
    );
  }

  void _comingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Demo only — not wired up yet'), duration: Duration(seconds: 1)),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 0.5),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? labelColor;

  const _MenuTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
    this.iconColor,
    this.labelColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Icon(icon, color: iconColor ?? AppColors.primary),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: labelColor)),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(subtitle!, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                    ],
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}
