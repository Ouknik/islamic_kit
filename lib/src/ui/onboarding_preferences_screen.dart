import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../core/islamic_kit_config.dart';
import '../core/storage_manager.dart';

/// Onboarding Preferences Screen
class OnboardingPreferencesScreen extends StatefulWidget {
  final StorageManager storageManager;
  final Function(IslamicKitConfig) onComplete;
  final String languageCode;

  const OnboardingPreferencesScreen({
    Key? key,
    required this.storageManager,
    required this.onComplete,
    required this.languageCode,
  }) : super(key: key);

  @override
  State<OnboardingPreferencesScreen> createState() => _OnboardingPreferencesScreenState();
}

class _OnboardingPreferencesScreenState extends State<OnboardingPreferencesScreen> {
  bool _prayerTimes = true;
  bool _adhkar = true;
  bool _quranWird = true;
  bool _hadith = true;
  bool _salawat = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations(widget.languageCode);
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.green.shade600,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.green.shade600,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.tune,
                    size: 48,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.chooseFeatures,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            
            // Preferences List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  _buildPreferenceItem(
                    title: l10n.prayerTimes,
                    icon: Icons.access_time,
                    value: _prayerTimes,
                    onChanged: (value) => setState(() => _prayerTimes = value),
                  ),
                  const SizedBox(height: 12),
                  _buildPreferenceItem(
                    title: l10n.morningEveningAdhkar,
                    icon: Icons.wb_sunny,
                    value: _adhkar,
                    onChanged: (value) => setState(() => _adhkar = value),
                  ),
                  const SizedBox(height: 12),
                  _buildPreferenceItem(
                    title: l10n.dailyQuran,
                    icon: Icons.menu_book,
                    value: _quranWird,
                    onChanged: (value) => setState(() => _quranWird = value),
                  ),
                  const SizedBox(height: 12),
                  _buildPreferenceItem(
                    title: l10n.dailyHadith,
                    icon: Icons.format_quote,
                    value: _hadith,
                    onChanged: (value) => setState(() => _hadith = value),
                  ),
                  const SizedBox(height: 12),
                  _buildPreferenceItem(
                    title: l10n.salawatReminders,
                    icon: Icons.favorite,
                    value: _salawat,
                    onChanged: (value) => setState(() => _salawat = value),
                  ),
                ],
              ),
            ),
            
            // Activate Button
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _activateFeatures,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade600,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    l10n.activateFeatures,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreferenceItem({
    required String title,
    required IconData icon,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: value ? Colors.green.shade200 : Colors.grey.shade200,
          width: 2,
        ),
      ),
      child: CheckboxListTile(
        title: Row(
          children: [
            Icon(
              icon,
              color: Colors.green.shade700,
              size: 24,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        value: value,
        onChanged: (newValue) => onChanged(newValue ?? false),
        activeColor: Colors.green.shade600,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _activateFeatures() {
    final config = IslamicKitConfig(
      defaultLanguage: widget.languageCode,
      enablePrayerReminders: _prayerTimes,
      enableAdhkarReminders: _adhkar,
      enableQuranWird: _quranWird,
      enableDailyHadith: _hadith,
      enableSalawatReminders: _salawat,
    );
    
    widget.onComplete(config);
  }
}
