import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

// ---------------------------------------------------------------------------
// Add Vehicle (type picker)
// ---------------------------------------------------------------------------

class _VehicleType {
  final String label;
  final IconData icon;

  const _VehicleType(this.label, this.icon);
}

const _vehicleTypes = [
  _VehicleType('Car', Icons.directions_car),
  _VehicleType('SUV', Icons.directions_car_filled),
  _VehicleType('Truck', Icons.local_shipping),
  _VehicleType('Van', Icons.airport_shuttle),
];

class AddVehicleScreen extends StatefulWidget {
  const AddVehicleScreen({super.key});

  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              trailing: TextButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
                child: const Text(
                  'Skip',
                  style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 200,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const AppArt('car_add', width: 320),
                          Positioned(
                            top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.add, color: Colors.white, size: 30),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Add Your Vehicle',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: AppColors.navy),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Let's keep your car safer\nand easier to track",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.muted, fontSize: 16),
                    ),
                    const SizedBox(height: 24),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.6,
                      children: List.generate(
                        _vehicleTypes.length,
                        (i) => _TypeCard(
                          type: _vehicleTypes[i],
                          selected: i == _selected,
                          onTap: () => setState(() => _selected = i),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      label: 'Next',
                      icon: Icons.arrow_forward,
                      onPressed: () => Navigator.pushNamed(context, '/vehicle-details'),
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

class _TypeCard extends StatelessWidget {
  final _VehicleType type;
  final bool selected;
  final VoidCallback onTap;

  const _TypeCard({required this.type, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
            width: selected ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(type.icon, size: 40, color: AppColors.navy),
                  const SizedBox(height: 6),
                  Text(
                    type.label,
                    style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.navy),
                  ),
                ],
              ),
            ),
            if (selected)
              const Positioned(
                top: 8,
                right: 8,
                child: Icon(Icons.check_circle, color: AppColors.primary, size: 22),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Vehicle Details
// ---------------------------------------------------------------------------

const _brandModels = {
  'Toyota': ['Corolla', 'Camry', 'Yaris', 'RAV4'],
  'Hyundai': ['Elantra', 'Accent', 'Tucson'],
  'Nissan': ['Sunny', 'Sentra', 'Patrol'],
  'Kia': ['Cerato', 'Sportage', 'Sorento'],
};

class VehicleDetailsScreen extends StatefulWidget {
  const VehicleDetailsScreen({super.key});

  @override
  State<VehicleDetailsScreen> createState() => _VehicleDetailsScreenState();
}

class _VehicleDetailsScreenState extends State<VehicleDetailsScreen> {
  final _plate = TextEditingController();
  final _years = List.generate(30, (i) => '${DateTime.now().year - i}');

  String? _brand;
  String? _model;
  String? _year;

  @override
  void dispose() {
    _plate.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const ScreenHeader(title: 'Vehicle Details'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Faded car behind a camera button, as in the mockup.
                    InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Hook up image_picker here')),
                      ),
                      child: Container(
                        height: 170,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F8FA),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Opacity(opacity: 0.18, child: const AppArt('car_my', width: 300)),
                            const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 28,
                                  backgroundColor: AppColors.primary,
                                  child: Icon(Icons.camera_alt, color: Colors.white),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'Add Car Photo',
                                  style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.navy),
                                ),
                                Text('Tap to upload', style: TextStyle(fontSize: 13, color: AppColors.muted)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        for (final name in const ['infiniti_side', 'infiniti_rear', 'infiniti_front'])
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: AppArt(name, height: 90, fit: BoxFit.cover),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _SelectField(
                      label: 'Brand',
                      icon: Icons.directions_car_outlined,
                      hint: 'Select Brand',
                      value: _brand,
                      items: _brandModels.keys.toList(),
                      onChanged: (v) => setState(() {
                        _brand = v;
                        _model = null;
                      }),
                    ),
                    const SizedBox(height: 12),
                    _SelectField(
                      label: 'Model',
                      icon: Icons.sell_outlined,
                      hint: 'Select Model',
                      value: _model,
                      items: _brand == null ? const <String>[] : _brandModels[_brand]!,
                      onChanged: (v) => setState(() => _model = v),
                    ),
                    const SizedBox(height: 12),
                    _SelectField(
                      label: 'Year',
                      icon: Icons.calendar_today_outlined,
                      hint: 'Select Year',
                      value: _year,
                      items: _years,
                      onChanged: (v) => setState(() => _year = v),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 64,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: AppTheme.cardDecoration(),
                      child: Row(
                        children: [
                          const Icon(Icons.confirmation_number_outlined, color: AppColors.muted),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'License Plate',
                                  style: TextStyle(fontSize: 12, color: AppColors.muted),
                                ),
                                TextField(
                                  controller: _plate,
                                  decoration: const InputDecoration(
                                    isDense: true,
                                    hintText: 'Enter Plate Number',
                                    hintStyle: TextStyle(color: AppColors.muted),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    PrimaryButton(
                      label: 'Next',
                      icon: Icons.arrow_forward,
                      onPressed: () => Navigator.pushNamed(context, '/my-vehicle'),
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

class _SelectField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _SelectField({
    required this.label,
    required this.hint,
    required this.icon,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: AppTheme.cardDecoration(),
      child: Row(
        children: [
          Icon(icon, color: AppColors.muted),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    isDense: true,
                    value: value,
                    hint: Text(hint, style: const TextStyle(color: AppColors.muted)),
                    icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.muted),
                    items: items
                        .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                        .toList(),
                    onChanged: onChanged,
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

// ---------------------------------------------------------------------------
// My Vehicle
// ---------------------------------------------------------------------------

class MyVehicleScreen extends StatelessWidget {
  const MyVehicleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: 'My Vehicle',
              trailing: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_vert, color: AppColors.navy),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AppArt('car_my', width: 340),
                    const Text(
                      'EAGLE X7',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.navy),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      '2026 • Dark Maroon',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: AppColors.muted),
                    ),
                    const SizedBox(height: 14),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.verified_user, color: AppColors.primary, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Protected & Connected',
                              style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                            ),
                            SizedBox(width: 6),
                            CircleAvatar(radius: 4, backgroundColor: AppColors.primary),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      decoration: AppTheme.cardDecoration(),
                      child: Column(
                        children: [
                          IntrinsicHeight(
                            child: Row(
                              children: const [
                                _StatCell(icon: Icons.local_gas_station_outlined, label: 'Fuel Level', value: '72%'),
                                VerticalDivider(width: 1),
                                _StatCell(icon: Icons.location_on_outlined, label: 'Last Location', value: 'Mogadishu, Somalia'),
                              ],
                            ),
                          ),
                          const Divider(height: 1),
                          IntrinsicHeight(
                            child: Row(
                              children: const [
                                _StatCell(icon: Icons.access_time, label: 'Last Update', value: '2 min ago'),
                                VerticalDivider(width: 1),
                                _StatCell(
                                  icon: Icons.signal_cellular_alt,
                                  label: 'Connection',
                                  value: 'Online',
                                  valueColor: AppColors.primary,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      decoration: AppTheme.cardDecoration(),
                      child: Column(
                        children: [
                          _MenuRow(
                            icon: Icons.directions_car_outlined,
                            label: 'View Details',
                            onTap: () => Navigator.pushNamed(context, '/vehicle-details'),
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          _MenuRow(
                            icon: Icons.edit_outlined,
                            label: 'Edit Information',
                            onTap: () => Navigator.pushNamed(context, '/vehicle-details'),
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          _MenuRow(
                            icon: Icons.description_outlined,
                            label: 'Vehicle Documents',
                            onTap: () {},
                          ),
                        ],
                      ),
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

class _StatCell extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _StatCell({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 24),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: valueColor ?? AppColors.navy,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuRow({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500, color: AppColors.navy)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
      onTap: onTap,
    );
  }
}
