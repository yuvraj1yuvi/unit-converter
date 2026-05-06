import '../models/unit_category.dart';

class ConverterService {
  /// Convert a value from one unit to another within the same category.
  /// For non-temperature: converts via base unit using factors.
  /// For temperature: uses specific formulas.
  static double convert({
    required double value,
    required ConversionUnit from,
    required ConversionUnit to,
    required bool isTemperature,
  }) {
    if (isTemperature) {
      return _convertTemperature(value, from.abbreviation, to.abbreviation);
    }
    // Convert to base unit first, then to target unit
    double baseValue = value / from.factor;
    return baseValue * to.factor;
  }

  static double _convertTemperature(
      double value, String fromAbbr, String toAbbr) {
    if (fromAbbr == toAbbr) return value;

    // Convert to Celsius first
    double celsius;
    switch (fromAbbr) {
      case '°C':
        celsius = value;
        break;
      case '°F':
        celsius = (value - 32) * 5 / 9;
        break;
      case 'K':
        celsius = value - 273.15;
        break;
      default:
        celsius = value;
    }

    // Convert from Celsius to target
    switch (toAbbr) {
      case '°C':
        return celsius;
      case '°F':
        return celsius * 9 / 5 + 32;
      case 'K':
        return celsius + 273.15;
      default:
        return celsius;
    }
  }

  /// Format result nicely — remove trailing zeros but keep precision
  static String formatResult(double value) {
    if (value == 0) return '0';
    if (value.abs() >= 1e9 || (value.abs() < 1e-6 && value != 0)) {
      return value.toStringAsExponential(6);
    }
    // Up to 10 decimal places, then trim trailing zeros
    String result = value.toStringAsFixed(10);
    // Remove trailing zeros after decimal point
    if (result.contains('.')) {
      result = result.replaceAll(RegExp(r'0+$'), '');
      result = result.replaceAll(RegExp(r'\.$'), '');
    }
    return result;
  }
}
