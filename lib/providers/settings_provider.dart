import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/hive_service.dart';

// Theme notifier
class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.system) {
    _loadTheme();
  }

  void _loadTheme() {
    final themeIndex =
        HiveService.getSetting<int>('theme_mode', defaultValue: 0);
    state = ThemeMode.values[themeIndex!];
  }

  Future<void> setTheme(ThemeMode themeMode) async {
    state = themeMode;
    await HiveService.setSetting('theme_mode', themeMode.index);
  }

  Future<void> toggleTheme() async {
    switch (state) {
      case ThemeMode.light:
        await setTheme(ThemeMode.dark);
        break;
      case ThemeMode.dark:
        await setTheme(ThemeMode.light);
        break;
      case ThemeMode.system:
        await setTheme(ThemeMode.light);
        break;
    }
  }
}

// Currency notifier
class CurrencyNotifier extends StateNotifier<String> {
  CurrencyNotifier() : super('IDR') {
    _loadCurrency();
  }

  void _loadCurrency() {
    final currency =
        HiveService.getSetting<String>('currency', defaultValue: 'IDR');
    state = currency!;
  }

  Future<void> setCurrency(String currency) async {
    state = currency;
    await HiveService.setSetting('currency', currency);
  }
}

// Settings providers
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier();
});

final currencyProvider = StateNotifierProvider<CurrencyNotifier, String>((ref) {
  return CurrencyNotifier();
});

// Available currencies
final availableCurrenciesProvider = Provider<Map<String, String>>((ref) {
  return {
    'IDR': 'Indonesian Rupiah (Rp)',
    'USD': 'US Dollar (\$)',
    'EUR': 'Euro (€)',
    'GBP': 'British Pound (£)',
    'JPY': 'Japanese Yen (¥)',
    'CNY': 'Chinese Yuan (¥)',
    'SGD': 'Singapore Dollar (S\$)',
    'MYR': 'Malaysian Ringgit (RM)',
    'THB': 'Thai Baht (฿)',
  };
});

// Currency symbol provider
final currencySymbolProvider = Provider<String>((ref) {
  final currency = ref.watch(currencyProvider);

  switch (currency) {
    case 'IDR':
      return 'Rp';
    case 'USD':
      return '\$';
    case 'EUR':
      return '€';
    case 'GBP':
      return '£';
    case 'JPY':
    case 'CNY':
      return '¥';
    case 'SGD':
      return 'S\$';
    case 'MYR':
      return 'RM';
    case 'THB':
      return '฿';
    default:
      return currency;
  }
});

// First time setup flag
final isFirstTimeProvider = StateProvider<bool>((ref) {
  return HiveService.getSetting<bool>('is_first_time', defaultValue: true) ??
      true;
});

// Language provider (for future internationalization)
final languageProvider = StateProvider<String>((ref) {
  return HiveService.getSetting<String>('language', defaultValue: 'en') ?? 'en';
});
