import 'package:flutter/material.dart';

import '../core/utils/country_detection_service.dart';

/// 🎨 Widget de Debug pour tester différents pays
/// À utiliser uniquement en développement !
class CountryMockDebugWidget extends StatelessWidget {
  final VoidCallback? onCountryChanged;

  const CountryMockDebugWidget({super.key, this.onCountryChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.orange.shade100,
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.bug_report, color: Colors.orange.shade700, size: 20),
              const SizedBox(width: 8),
              Text(
                'MODE DEBUG - Émulateur',
                style: TextStyle(
                  color: Colors.orange.shade700,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: Icon(
                  Icons.close,
                  size: 18,
                  color: Colors.orange.shade700,
                ),
                onPressed: () {
                  // Fermer le widget
                },
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                'Pays Mock:',
                style: TextStyle(color: Colors.orange.shade700, fontSize: 12),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _CountryDropdown(
                  onChanged: (country) {
                    // Recharger la page
                    onCountryChanged?.call();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '💡 Changer MOCK_COUNTRY_FOR_EMULATOR dans le code',
            style: TextStyle(
              color: Colors.orange.shade700,
              fontSize: 10,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}

class _CountryDropdown extends StatelessWidget {
  final Function(String)? onChanged;

  const _CountryDropdown({this.onChanged});

  @override
  Widget build(BuildContext context) {
    final currentCountry = CountryDetectionService.MOCK_COUNTRY_FOR_EMULATOR;
    final countries = CountryMockHelper.availableCountries;

    return DropdownButton<String>(
      value: currentCountry,
      isExpanded: true,
      isDense: true,
      items: countries.entries.map((entry) {
        final code = entry.key;
        final data = entry.value;
        return DropdownMenuItem(
          value: code,
          child: Text(
            '${data['flag']} ${data['name']} (${data['dial']})',
            style: const TextStyle(fontSize: 12),
          ),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          // Afficher un message pour changer dans le code
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Changez MOCK_COUNTRY_FOR_EMULATOR = "$value" dans country_detection_service.dart',
              ),
              backgroundColor: Colors.orange,
              duration: const Duration(seconds: 4),
            ),
          );
          onChanged?.call(value);
        }
      },
    );
  }
}

/// 🎯 Floating Action Button pour accès rapide au changement de pays
class CountryMockDebugFAB extends StatefulWidget {
  const CountryMockDebugFAB({super.key});

  @override
  State<CountryMockDebugFAB> createState() => _CountryMockDebugFABState();
}

class _CountryMockDebugFABState extends State<CountryMockDebugFAB> {
  bool _showPanel = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_showPanel) ...[
          Container(
            width: 300,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: CountryMockDebugWidget(
              onCountryChanged: () {
                // Recharger l'app
                setState(() {});
              },
            ),
          ),
        ],
        FloatingActionButton(
          onPressed: () {
            setState(() {
              _showPanel = !_showPanel;
            });
          },
          mini: true,
          backgroundColor: Colors.orange,
          child: Icon(
            _showPanel ? Icons.close : Icons.flag,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
