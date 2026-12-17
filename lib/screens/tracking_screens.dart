import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

// ---------------------------------------------------------------------------
// Live Tracking
// ---------------------------------------------------------------------------

class LiveTrackingScreen extends StatelessWidget {
  const LiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: 'Live Tracking',
              trailing: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.my_location, color: AppColors.navy),
              ),
            ),
            // The map artwork already contains the "Your Car" bubble, the car pin
            // and the map buttons from the mockup.
            const Expanded(
              child: SizedBox(
                width: double.infinity,
                child: AppArt('live_map', fit: BoxFit.cover),
              ),
            ),
            const _CarInfoSheet(),
          ],
        ),
      ),
    );
  }
}

class _CarInfoSheet extends StatelessWidget {
  const _CarInfoSheet();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const AppArt('car_sheet', width: 150),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'EAGLE X7',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.navy),
                    ),
                    Text('2026 • Dark Maroon', style: TextStyle(color: AppColors.muted)),
                    SizedBox(height: 6),
                    _OnlineChip(),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Row(
            children: [
              Expanded(child: _Stat(icon: Icons.speed, value: '0 km/h', label: 'Speed')),
              Expanded(child: _Stat(icon: Icons.route, value: '12.5 km', label: 'Trip Distance')),
              Expanded(child: _Stat(icon: Icons.schedule, value: '45 min', label: 'Trip Time')),
            ],
          ),
          const SizedBox(height: 18),
          PrimaryButton(
            label: 'Start Navigation',
            icon: Icons.navigation_outlined,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _OnlineChip extends StatelessWidget {
  const _OnlineChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(radius: 4, backgroundColor: AppColors.primary),
          SizedBox(width: 6),
          Text(
            'Online',
            style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _Stat({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.navy),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.navy)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Saved Parking
// ---------------------------------------------------------------------------

class SavedParkingScreen extends StatelessWidget {
  const SavedParkingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: 'Saved Parking',
              trailing: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.delete_outline, color: AppColors.danger),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: const AppArt('parking_garage', height: 200, fit: BoxFit.cover),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Parking Location',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.navy),
                    ),
                    const SizedBox(height: 12),
                    const _DetailRow(icon: Icons.location_on, text: 'Elite Hotel, Mogadishu'),
                    const SizedBox(height: 8),
                    const _DetailRow(icon: Icons.schedule, text: 'Today, 3:20 PM'),
                    const SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: const AppArt('parking_map', height: 190, fit: BoxFit.cover),
                    ),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      label: 'Get Directions',
                      icon: Icons.navigation_outlined,
                      onPressed: () {},
                    ),
                    const SizedBox(height: 12),
                    PrimaryButton(
                      label: 'Remove Location',
                      icon: Icons.delete_outline,
                      outlined: true,
                      onPressed: () {},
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

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DetailRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(width: 10),
        Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
