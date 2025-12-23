import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rubipay/core/routes/routes.dart';
import 'package:rubipay/presentation/bloc/country/country_bloc.dart';
import 'package:rubipay/presentation/bloc/country/country_event.dart';

import '../../../data/models/api_models.dart';
import '../../bloc/country/country_state.dart';

/// Écran simplifié pour la sélection du pays
class PhoneCountrySelectionScreen extends StatefulWidget {
  const PhoneCountrySelectionScreen({super.key});

  @override
  State<PhoneCountrySelectionScreen> createState() =>
      _CountrySelectionScreenState();
}

class _CountrySelectionScreenState extends State<PhoneCountrySelectionScreen> {
  final _searchController = TextEditingController();
  List<Country> _filteredCountries = [];
  List<Country> _allCountries = [];

  @override
  void initState() {
    super.initState();
    _loadCountries();
    _searchController.addListener(_filterCountries);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadCountries() {
    context.read<CountryBloc>().add(CountryLoadAll());
  }

  void _filterCountries() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredCountries = _allCountries;
      } else {
        final lowerQuery = query.toLowerCase();
        _filteredCountries = _allCountries.where((country) {
          return country.name.toLowerCase().contains(lowerQuery) ||
              country.phoneCode.contains(lowerQuery) ||
              country.code.toLowerCase().contains(lowerQuery);
        }).toList();
      }
    });
  }

  void _selectCountry(Country country) {
    final result = {
      'code': country.code.toUpperCase(),
      'dialCode': country.phoneCode,
    };

    // Si on peut revenir en arrière → on renvoie le résultat
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(result);
    } else {
      // Sinon : première ouverture → on navigue vers PhoneScreen
      context.go(AppRoutes.phoneLogin, extra: result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Pays', style: theme.textTheme.displaySmall),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.close, size: 30),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocConsumer<CountryBloc, CountryState>(
        listener: (context, state) {
          if (state is CountryLoaded) {
            setState(() {
              _allCountries = state.countries;
              _filteredCountries = state.countries;
            });
          }
        },
        builder: (context, state) {
          if (state is CountryLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16.h),
                  Text(
                    state.message ?? 'Chargement...',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }
          if (state is CountryError) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(32.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64.sp, color: Colors.red),
                    SizedBox(height: 16.h),
                    Text(
                      'Erreur',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.red,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      state.message,
                      style: theme.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    ElevatedButton.icon(
                      onPressed: _loadCountries,
                      icon: Icon(Icons.refresh_rounded),
                      label: Text('Réessayer'),
                    ),
                  ],
                ),
              ),
            );
          }
          if (state is! CountryLoaded || _allCountries.isEmpty) {
            return Center(child: Text('Aucun pays disponible'));
          }
          return Column(
            children: [
              // Barre de recherche
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Rechercher un pays...',
                    prefixIcon: const Icon(Icons.search),

                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              _filterCountries();
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.transparent,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ),

              const Divider(height: 1),

              // Liste des pays
              Expanded(
                child: _filteredCountries.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.search_off,
                              size: 48,
                              color: Colors.grey,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Aucun pays trouvé',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: _filteredCountries.length,
                        itemBuilder: (context, index) {
                          final country = _filteredCountries[index];

                          return ListTile(
                            leading: Text(
                              country.flagEmoji,
                              style: const TextStyle(fontSize: 40),
                            ),
                            title: Row(
                              children: [
                                Text(
                                  country.name,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w300,
                                    // color: isDark ? Colors.white : Colors.black,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '(${country.phoneCode})',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w300,
                                    // color: isDark
                                    //     ? Colors.grey[400]
                                    //     : Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),

                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => _selectCountry(country),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
