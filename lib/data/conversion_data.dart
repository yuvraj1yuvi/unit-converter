import 'package:flutter/material.dart';
import '../models/unit_category.dart';

class ConversionData {
  static final List<UnitCategory> categories = [
    // 1. Length
    UnitCategory(
      name: 'Length',
      icon: Icons.straighten,
      color: const Color(0xFF6C63FF),
      units: const [
        ConversionUnit(name: 'Meter', abbreviation: 'm', factor: 1.0),
        ConversionUnit(name: 'Kilometer', abbreviation: 'km', factor: 0.001),
        ConversionUnit(name: 'Centimeter', abbreviation: 'cm', factor: 100.0),
        ConversionUnit(name: 'Millimeter', abbreviation: 'mm', factor: 1000.0),
        ConversionUnit(name: 'Mile', abbreviation: 'mi', factor: 0.000621371),
        ConversionUnit(name: 'Yard', abbreviation: 'yd', factor: 1.09361),
        ConversionUnit(name: 'Foot', abbreviation: 'ft', factor: 3.28084),
        ConversionUnit(name: 'Inch', abbreviation: 'in', factor: 39.3701),
      ],
    ),

    // 2. Weight / Mass
    UnitCategory(
      name: 'Weight',
      icon: Icons.fitness_center,
      color: const Color(0xFFFF6584),
      units: const [
        ConversionUnit(name: 'Kilogram', abbreviation: 'kg', factor: 1.0),
        ConversionUnit(name: 'Gram', abbreviation: 'g', factor: 1000.0),
        ConversionUnit(name: 'Milligram', abbreviation: 'mg', factor: 1000000.0),
        ConversionUnit(name: 'Pound', abbreviation: 'lb', factor: 2.20462),
        ConversionUnit(name: 'Ounce', abbreviation: 'oz', factor: 35.274),
        ConversionUnit(name: 'Metric Ton', abbreviation: 't', factor: 0.001),
        ConversionUnit(name: 'Stone', abbreviation: 'st', factor: 0.157473),
      ],
    ),

    // 3. Temperature (special handling)
    UnitCategory(
      name: 'Temperature',
      icon: Icons.thermostat,
      color: const Color(0xFFFF8C42),
      isTemperature: true,
      units: const [
        ConversionUnit(name: 'Celsius', abbreviation: '°C', factor: 1.0),
        ConversionUnit(name: 'Fahrenheit', abbreviation: '°F', factor: 1.0),
        ConversionUnit(name: 'Kelvin', abbreviation: 'K', factor: 1.0),
      ],
    ),

    // 4. Volume
    UnitCategory(
      name: 'Volume',
      icon: Icons.local_drink,
      color: const Color(0xFF43AA8B),
      units: const [
        ConversionUnit(name: 'Liter', abbreviation: 'L', factor: 1.0),
        ConversionUnit(name: 'Milliliter', abbreviation: 'mL', factor: 1000.0),
        ConversionUnit(name: 'US Gallon', abbreviation: 'gal', factor: 0.264172),
        ConversionUnit(name: 'US Cup', abbreviation: 'cup', factor: 4.22675),
        ConversionUnit(name: 'Fluid Ounce', abbreviation: 'fl oz', factor: 33.814),
        ConversionUnit(name: 'Tablespoon', abbreviation: 'tbsp', factor: 67.628),
        ConversionUnit(name: 'Teaspoon', abbreviation: 'tsp', factor: 202.884),
      ],
    ),

    // 5. Area
    UnitCategory(
      name: 'Area',
      icon: Icons.crop_square,
      color: const Color(0xFF577590),
      units: const [
        ConversionUnit(name: 'Square Meter', abbreviation: 'm²', factor: 1.0),
        ConversionUnit(name: 'Square Kilometer', abbreviation: 'km²', factor: 1e-6),
        ConversionUnit(name: 'Square Foot', abbreviation: 'ft²', factor: 10.7639),
        ConversionUnit(name: 'Square Mile', abbreviation: 'mi²', factor: 3.861e-7),
        ConversionUnit(name: 'Acre', abbreviation: 'ac', factor: 0.000247105),
        ConversionUnit(name: 'Hectare', abbreviation: 'ha', factor: 0.0001),
      ],
    ),

    // 6. Speed
    UnitCategory(
      name: 'Speed',
      icon: Icons.speed,
      color: const Color(0xFFF94144),
      units: const [
        ConversionUnit(name: 'Meter/second', abbreviation: 'm/s', factor: 1.0),
        ConversionUnit(name: 'Kilometer/hour', abbreviation: 'km/h', factor: 3.6),
        ConversionUnit(name: 'Miles/hour', abbreviation: 'mph', factor: 2.23694),
        ConversionUnit(name: 'Knots', abbreviation: 'kn', factor: 1.94384),
      ],
    ),

    // 7. Time
    UnitCategory(
      name: 'Time',
      icon: Icons.access_time_filled,
      color: const Color(0xFF90BE6D),
      units: const [
        ConversionUnit(name: 'Second', abbreviation: 's', factor: 1.0),
        ConversionUnit(name: 'Minute', abbreviation: 'min', factor: 1 / 60),
        ConversionUnit(name: 'Hour', abbreviation: 'hr', factor: 1 / 3600),
        ConversionUnit(name: 'Day', abbreviation: 'day', factor: 1 / 86400),
        ConversionUnit(name: 'Week', abbreviation: 'wk', factor: 1 / 604800),
        ConversionUnit(name: 'Month', abbreviation: 'mo', factor: 1 / 2629746),
        ConversionUnit(name: 'Year', abbreviation: 'yr', factor: 1 / 31557600),
      ],
    ),

    // 8. Digital Storage
    UnitCategory(
      name: 'Digital Storage',
      icon: Icons.sd_storage,
      color: const Color(0xFFF3722C),
      units: const [
        ConversionUnit(name: 'Byte', abbreviation: 'B', factor: 1.0),
        ConversionUnit(name: 'Bit', abbreviation: 'bit', factor: 8.0),
        ConversionUnit(name: 'Kilobyte', abbreviation: 'KB', factor: 1 / 1024),
        ConversionUnit(name: 'Megabyte', abbreviation: 'MB', factor: 1 / (1024 * 1024)),
        ConversionUnit(name: 'Gigabyte', abbreviation: 'GB', factor: 1 / (1024 * 1024 * 1024)),
        ConversionUnit(
            name: 'Terabyte',
            abbreviation: 'TB',
            factor: 1 / (1024 * 1024 * 1024 * 1024)),
        ConversionUnit(
            name: 'Petabyte',
            abbreviation: 'PB',
            factor: 1 / (1024 * 1024 * 1024 * 1024 * 1024)),
      ],
    ),

    // 9. Pressure
    UnitCategory(
      name: 'Pressure',
      icon: Icons.compress,
      color: const Color(0xFF277DA1),
      units: const [
        ConversionUnit(name: 'Pascal', abbreviation: 'Pa', factor: 1.0),
        ConversionUnit(name: 'Kilopascal', abbreviation: 'kPa', factor: 0.001),
        ConversionUnit(name: 'Bar', abbreviation: 'bar', factor: 1e-5),
        ConversionUnit(name: 'PSI', abbreviation: 'psi', factor: 0.000145038),
        ConversionUnit(name: 'Atmosphere', abbreviation: 'atm', factor: 9.8692e-6),
      ],
    ),

    // 10. Energy
    UnitCategory(
      name: 'Energy',
      icon: Icons.bolt,
      color: const Color(0xFFFFD166),
      units: const [
        ConversionUnit(name: 'Joule', abbreviation: 'J', factor: 1.0),
        ConversionUnit(name: 'Kilojoule', abbreviation: 'kJ', factor: 0.001),
        ConversionUnit(name: 'Calorie', abbreviation: 'cal', factor: 0.239006),
        ConversionUnit(name: 'Kilocalorie', abbreviation: 'kcal', factor: 0.000239006),
        ConversionUnit(
            name: 'Kilowatt-hour', abbreviation: 'kWh', factor: 2.7778e-7),
        ConversionUnit(name: 'BTU', abbreviation: 'BTU', factor: 0.000947817),
      ],
    ),
  ];
}
