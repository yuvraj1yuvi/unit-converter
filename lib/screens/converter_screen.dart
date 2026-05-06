import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/unit_category.dart';
import '../providers/converter_provider.dart';
import '../providers/history_provider.dart';
import '../widgets/unit_dropdown.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  late AnimationController _swapAnimationController;
  late Animation<double> _swapAnimation;

  @override
  void initState() {
    super.initState();
    _swapAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _swapAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _swapAnimationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _swapAnimationController.dispose();
    super.dispose();
  }

  void _saveToHistory(ConverterProvider converter) {
    if (converter.inputValue.isEmpty || converter.result == 'Invalid') return;

    final record = ConversionRecord(
      category: converter.selectedCategory.name,
      inputValue: double.tryParse(converter.inputValue) ?? 0,
      fromUnit:
          '${converter.fromUnit.name} (${converter.fromUnit.abbreviation})',
      toUnit: '${converter.toUnit.name} (${converter.toUnit.abbreviation})',
      result: double.tryParse(converter.result) ?? 0,
      timestamp: DateTime.now(),
    );

    Provider.of<HistoryProvider>(context, listen: false).addRecord(record);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Conversion saved to history'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final converter = Provider.of<ConverterProvider>(context);
    final colorScheme = Theme.of(context).colorScheme;
    final category = converter.selectedCategory;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(category.icon, color: category.color, size: 24),
            const SizedBox(width: 10),
            Text(category.name),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Input Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: category.color.withAlpha(60),
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  // From Unit
                  UnitDropdown(
                    label: 'FROM',
                    selectedUnit: converter.fromUnit,
                    units: category.units,
                    onChanged: converter.setFromUnit,
                  ),
                  const SizedBox(height: 16),

                  // Input Field
                  TextField(
                    controller: _controller,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true, signed: true),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Enter value',
                      hintStyle: TextStyle(
                        color: colorScheme.onSurface.withAlpha(80),
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                      suffixIcon: _controller.text.isNotEmpty
                          ? IconButton(
                              icon: Icon(Icons.clear_rounded,
                                  color: colorScheme.onSurface.withAlpha(120)),
                              onPressed: () {
                                _controller.clear();
                                converter.setInputValue('');
                              },
                            )
                          : null,
                    ),
                    onChanged: (value) {
                      converter.setInputValue(value);
                      setState(() {});
                    },
                  ),

                  const SizedBox(height: 20),

                  // Swap Button
                  GestureDetector(
                    onTap: () {
                      converter.swapUnits();
                      _swapAnimationController.forward(from: 0);
                    },
                    child: AnimatedBuilder(
                      animation: _swapAnimation,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: _swapAnimation.value * 3.14159,
                          child: child,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: category.color.withAlpha(30),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: category.color.withAlpha(80),
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          Icons.swap_vert_rounded,
                          color: category.color,
                          size: 28,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // To Unit
                  UnitDropdown(
                    label: 'TO',
                    selectedUnit: converter.toUnit,
                    units: category.units,
                    onChanged: converter.setToUnit,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Result Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    category.color.withAlpha(40),
                    category.color.withAlpha(15),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: category.color.withAlpha(60),
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'RESULT',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface.withAlpha(150),
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      converter.result,
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w700,
                        color: category.color,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    converter.toUnit.abbreviation,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: colorScheme.onSurface.withAlpha(150),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Action Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _ActionButton(
                        icon: Icons.copy_rounded,
                        label: 'Copy',
                        color: category.color,
                        onTap: () {
                          Clipboard.setData(
                              ClipboardData(text: converter.result));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('Copied to clipboard'),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 16),
                      _ActionButton(
                        icon: Icons.save_rounded,
                        label: 'Save',
                        color: category.color,
                        onTap: () => _saveToHistory(converter),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Quick reference info
            if (converter.inputValue.isNotEmpty &&
                converter.result != 'Invalid')
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer.withAlpha(150),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '${converter.inputValue} ${converter.fromUnit.abbreviation} = ${converter.result} ${converter.toUnit.abbreviation}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: colorScheme.onSurface.withAlpha(180),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: color.withAlpha(20),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withAlpha(50)),
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
