import 'package:flutter/material.dart';

class ConversionUnit {
  final String name;
  final String abbreviation;
  final double factor; // relative to base unit (first unit in the list)

  const ConversionUnit({
    required this.name,
    required this.abbreviation,
    required this.factor,
  });

  @override
  String toString() => '$name ($abbreviation)';
}

class UnitCategory {
  final String name;
  final IconData icon;
  final Color color;
  final List<ConversionUnit> units;
  final bool isTemperature;

  const UnitCategory({
    required this.name,
    required this.icon,
    required this.color,
    required this.units,
    this.isTemperature = false,
  });
}

class ConversionRecord {
  final String category;
  final double inputValue;
  final String fromUnit;
  final String toUnit;
  final double result;
  final DateTime timestamp;

  ConversionRecord({
    required this.category,
    required this.inputValue,
    required this.fromUnit,
    required this.toUnit,
    required this.result,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'category': category,
        'inputValue': inputValue,
        'fromUnit': fromUnit,
        'toUnit': toUnit,
        'result': result,
        'timestamp': timestamp.toIso8601String(),
      };

  factory ConversionRecord.fromJson(Map<String, dynamic> json) {
    return ConversionRecord(
      category: json['category'],
      inputValue: json['inputValue'],
      fromUnit: json['fromUnit'],
      toUnit: json['toUnit'],
      result: json['result'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
