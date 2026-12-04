import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';

class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  final _pinController = TextEditingController();
  String? _error;
  bool _canBiometric = false;
  int _failedAttempts = 0;
  DateTime? _lockedUntil;

  @override
  void initState() {
    super.initState();
    _checkBiometrics();
  }

  Future<void> _checkBiometrics() async {
    final sec = ref.read(securityServiceProvider);
    final can = await sec.canUseBiometrics();
    if (!mounted) return;
    setState(() => _canBiometric = can);
    if (can) {
      await _tryBiometric();
    }
  }

  Future<void> _tryBiometric() async {
    final ok = await ref.read(securityServiceProvider).authenticateBiometric();
    if (ok && mounted) {
      ref.read(isUnlockedProvider.notifier).unlock();
    }
  }

  Future<void> _verifyPin() async {
    final now = DateTime.now();
    if (_lockedUntil != null && now.isBefore(_lockedUntil!)) {
      final secs = _lockedUntil!.difference(now).inSeconds + 1;
      setState(() => _error = 'Too many attempts. Try again in ${secs}s.');
      return;
    }
    final ok = await ref
        .read(securityServiceProvider)
        .verifyPin(_pinController.text.trim());
    if (!mounted) return;
    if (ok) {
      _failedAttempts = 0;
      _lockedUntil = null;
      ref.read(isUnlockedProvider.notifier).unlock();
    } else {
      _failedAttempts++;
      if (_failedAttempts >= 5) {
        _lockedUntil = DateTime.now().add(const Duration(seconds: 30));
        _failedAttempts = 0;
        setState(() => _error = 'Too many incorrect PINs. Wait 30 seconds.');
      } else {
        setState(() => _error = 'Incorrect PIN. Please try again.');
      }
    }
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.lock_outline,
                    size: 56,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'MS Companion Locked',
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your health records are encrypted on this device.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _pinController,
                    keyboardType: TextInputType.number,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Enter PIN',
                      errorText: _error,
                      border: const OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _verifyPin(),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _verifyPin,
                      child: const Text('Unlock with PIN'),
                    ),
                  ),
                  if (_canBiometric) ...[
                    const SizedBox(height: 12),
                    TextButton.icon(
                      onPressed: _tryBiometric,
                      icon: const Icon(Icons.fingerprint),
                      label: const Text('Use Biometrics'),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
