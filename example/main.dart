import 'package:flutter/material.dart';
import 'package:islamic_kit/islamic_kit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Islamic Kit with custom configuration
  await IslamicKit.autoInit(
    config: const IslamicKitConfig(
      defaultLanguage: 'ar',
      enablePrayerReminders: true,
      enableAdhkarReminders: true,
      enableQuranWird: true,
      enableDailyHadith: true,
      calculationMethod: PrayerCalculationMethod.ummAlQura,
    ),
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Islamic Kit Example',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    _checkOnboarding();
  }

  Future<void> _checkOnboarding() async {
    // Wait a moment for the UI to render
    await Future.delayed(const Duration(seconds: 1));
    
    // Check if onboarding should be shown
    if (IslamicKit.shouldShowOnboarding()) {
      IslamicKit.showOnboarding(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Islamic Kit Example'),
        backgroundColor: Colors.green.shade600,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ListView(
          children: [
            const Text(
              'Welcome to Islamic Kit Demo',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'This example demonstrates how to integrate Islamic Kit into your Flutter app.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 32),
            
            // Feature Cards
            _buildFeatureCard(
              icon: Icons.book,
              title: 'Quran',
              description: 'Access the complete Quran with translations',
              color: Colors.blue,
            ),
            const SizedBox(height: 12),
            _buildFeatureCard(
              icon: Icons.access_time,
              title: 'Prayer Times',
              description: 'Get accurate prayer times and reminders',
              color: Colors.green,
            ),
            const SizedBox(height: 12),
            _buildFeatureCard(
              icon: Icons.wb_sunny,
              title: 'Adhkar',
              description: 'Daily morning and evening remembrances',
              color: Colors.orange,
            ),
            const SizedBox(height: 12),
            _buildFeatureCard(
              icon: Icons.format_quote,
              title: 'Hadith',
              description: 'Daily hadith notifications',
              color: Colors.purple,
            ),
            const SizedBox(height: 32),
            
            // Control Buttons
            ElevatedButton.icon(
              onPressed: () => IslamicKit.showOnboarding(context),
              icon: const Icon(Icons.settings),
              label: const Text('Show Onboarding'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.green.shade600,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () async {
                await IslamicKit.resetOnboarding();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Onboarding reset successfully')),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Reset Onboarding'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                side: BorderSide(color: Colors.green.shade600),
                foregroundColor: Colors.green.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
