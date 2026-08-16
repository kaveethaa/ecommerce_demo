import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/mock_data.dart';
import '../providers/location_provider.dart';
import '../theme/app_theme.dart';
import 'main_nav_screen.dart';

class ZipEntryScreen extends StatefulWidget {
  const ZipEntryScreen({super.key});

  @override
  State<ZipEntryScreen> createState() => _ZipEntryScreenState();
}

class _ZipEntryScreenState extends State<ZipEntryScreen> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _checking = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _checkZip() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _checking = true);
    await Future.delayed(const Duration(milliseconds: 500)); // mimic a lookup
    if (!mounted) return;
    setState(() => _checking = false);

    final ok = context.read<LocationProvider>().setZip(_controller.text.trim());
    if (ok && mounted) {
      if (Navigator.of(context).canPop()) {
        // Opened from Account > Delivery Address — just go back, the
        // already-visible MainNavScreen picks up the new location.
        Navigator.of(context).pop();
      } else {
        // First-run flow — replace this screen with the app shell.
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MainNavScreen()),
        );
      }
    } else {
      setState(() {}); // refresh to show error from provider
    }
  }

  @override
  Widget build(BuildContext context) {
    final error = context.watch<LocationProvider>().lastError;

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Center(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.eco, color: AppColors.primary, size: 28),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Farm Fresh',
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Groceries delivered in 30 minutes',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 40),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Check delivery availability',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Enter your area pin code to see what we can deliver to you',
                            style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _controller,
                            keyboardType: TextInputType.number,
                            maxLength: 6,
                            decoration: const InputDecoration(
                              hintText: 'Enter 6-digit pin code',
                              prefixIcon: Icon(Icons.location_on_outlined),
                              counterText: '',
                            ),
                            validator: (v) {
                              if (v == null || v.trim().length != 6) {
                                return 'Enter a valid 6-digit pin code';
                              }
                              return null;
                            },
                          ),
                          if (error != null) ...[
                            const SizedBox(height: 8),
                            Text(error, style: const TextStyle(color: AppColors.danger, fontSize: 12.5)),
                          ],
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _checking ? null : _checkZip,
                              child: _checking
                                  ? const SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                    )
                                  : const Text('Check & Continue'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'We currently deliver to',
                      style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: MockData.serviceableZips
                          .map((z) => ActionChip(
                                backgroundColor: Colors.white.withValues(alpha: 0.15),
                                label: Text(
                                  '${z.locality} · ${z.zip}',
                                  style: const TextStyle(color: Colors.black, fontSize: 11.5),
                                ),
                                onPressed: () {
                                  _controller.text = z.zip;
                                  _checkZip();
                                },
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
