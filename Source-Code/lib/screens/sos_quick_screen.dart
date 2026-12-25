import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class SosQuickScreen extends StatefulWidget {
  const SosQuickScreen({super.key});

  @override
  State<SosQuickScreen> createState() => _SosQuickScreenState();
}

class _SosQuickScreenState extends State<SosQuickScreen> {
  bool _beaconActive = false;
  bool _flashOn = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggleBeacon() {
    setState(() {
      _beaconActive = !_beaconActive;
      _flashOn = _beaconActive;
    });
    _timer?.cancel();
    if (_beaconActive) {
      _timer = Timer.periodic(const Duration(milliseconds: 550), (_) {
        if (!mounted) return;
        setState(() => _flashOn = !_flashOn);
      });
    }
  }

  Future<void> _copyText(String label, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied $label: $value')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);

    final bgColor = _beaconActive && _flashOn
        ? const Color(0xFFEF4444)
        : theme.scaffoldBackgroundColor;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      color: bgColor,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Quick SOS Assistant'),
          backgroundColor: _beaconActive && _flashOn
              ? const Color(0xFFDC2626)
              : null,
          foregroundColor: _beaconActive && _flashOn ? Colors.white : null,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              color: _beaconActive && _flashOn
                  ? Colors.white
                  : AppTheme.emergencyRed.withValues(alpha: 0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: const BorderSide(color: AppTheme.emergencyRed),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    Icon(
                      _beaconActive
                          ? Icons.warning_amber_rounded
                          : Icons.flashlight_on_rounded,
                      size: 46,
                      color: AppTheme.emergencyRed,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _beaconActive
                          ? 'Visual SOS Beacon Active'
                          : 'Visual Screen SOS Beacon',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppTheme.emergencyRed,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Flashes high-visibility red on screen to signal rescuers in dark or smoky areas.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: _toggleBeacon,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.emergencyRed,
                        foregroundColor: Colors.white,
                      ),
                      icon: Icon(
                        _beaconActive
                            ? Icons.stop_circle_rounded
                            : Icons.play_arrow_rounded,
                      ),
                      label: Text(
                        _beaconActive ? 'Stop Beacon' : 'Start SOS Beacon',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Emergency Helplines (Tap to Copy)',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final c in state.systemContacts)
                          ActionChip(
                            avatar: const Icon(
                              Icons.call_rounded,
                              size: 16,
                              color: AppTheme.emergencyRed,
                            ),
                            label: Text('${c.name} (${c.phone})'),
                            onPressed: () => _copyText(c.name, c.phone),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Universal Distress Signal Rules',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '• Whistle / Sound: 3 sharp blasts, pause, repeat.\n'
                      '• Morse SOS: 3 short • • •, 3 long — — —, 3 short • • •.\n'
                      '• Conserve battery: Lower screen brightness & send SMS instead of voice calls.\n'
                      '• Stay calm & state your landmark, injuries, and count of people.',
                      style: TextStyle(height: 1.55, fontSize: 13.5),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
