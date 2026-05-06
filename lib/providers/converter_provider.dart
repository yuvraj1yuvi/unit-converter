import 'package:flutter/material.dart';
import '../models/unit_category.dart';
import '../data/conversion_data.dart';
import '../services/converter_service.dart';

class ConverterProvider extends ChangeNotifier {
  UnitCategory _selectedCategory = ConversionData.categories[0];
  late ConversionUnit _fromUnit;
  late ConversionUnit _toUnit;
  String _inputValue = '';
  String _result = '0';

  ConverterProvider() {
    _fromUnit = _selectedCategory.units[0];
    _toUnit = _selectedCategory.units[1];
  }

  UnitCategory get selectedCategory => _selectedCategory;
  ConversionUnit get fromUnit => _fromUnit;
  ConversionUnit get toUnit => _toUnit;
  String get inputValue => _inputValue;
  String get result => _result;
  List<UnitCategory> get categories => ConversionData.categories;

  void selectCategory(UnitCategory category) {
    _selectedCategory = category;
    _fromUnit = category.units[0];
    _toUnit = category.units.length > 1 ? category.units[1] : category.units[0];
    _inputValue = '';
    _result = '0';
    notifyListeners();
  }

  void setFromUnit(ConversionUnit unit) {
    _fromUnit = unit;
    _convert();
    notifyListeners();
  }

  void setToUnit(ConversionUnit unit) {
    _toUnit = unit;
    _convert();
    notifyListeners();
  }

  void setInputValue(String value) {
    _inputValue = value;
    _convert();
    notifyListeners();
  }

  void swapUnits() {
    final temp = _fromUnit;
    _fromUnit = _toUnit;
    _toUnit = temp;
    _convert();
    notifyListeners();
  }

  void _convert() {
    if (_inputValue.isEmpty) {
      _result = '0';
      return;
    }
    final parsed = double.tryParse(_inputValue);
    if (parsed == null) {
      _result = 'Invalid';
      return;
    }
    final convertedValue = ConverterService.convert(
      value: parsed,
      from: _fromUnit,
      to: _toUnit,
      isTemperature: _selectedCategory.isTemperature,
    );
    _result = ConverterService.formatResult(convertedValue);
  }
}
