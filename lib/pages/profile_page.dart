import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
 final VoidCallback? onNext;
  const ProfilePage({super.key, this.onNext});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Stack(
      children: [
        SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 160,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [Color(0xFF0A0F1E), Color(0xFF0A3D62)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(radius: 44, backgroundColor: c.primary.withValues(alpha: 0.2), child: const Icon(Icons.person, size: 44, color: Colors.white)),
                    const SizedBox(height: 8),
                    Text('Top Flutter', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white)),
                    Text('TopFlutter@example.com', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ListTile(leading: const Icon(Icons.phone), title: const Text('الهاتف'), subtitle: const Text('777555666')),
              ListTile(leading: const Icon(Icons.location_on), title: const Text('الموقع'), subtitle: const Text('حضرموت')),
              ListTile(leading: const Icon(Icons.work), title: const Text('المهنة'), subtitle: const Text('مطور تطبيقات')),
              const SizedBox(height: 16),
              const SizedBox(height: 32),
            ],
          ),
        ),
        Positioned(
          bottom: 16,
          right: 16,
          child: FloatingActionButton.small(onPressed: onNext, child: const Icon(Icons.arrow_forward)),
        ),
      ],
    );
  }
}
