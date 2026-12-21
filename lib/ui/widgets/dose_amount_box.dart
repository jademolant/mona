// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/views/calculator/dose_conversion.dart';
import 'package:mona/ui/widgets/forms/form_text_field.dart';
import 'package:mona/util/regex_patterns.dart';

/// The taken amount of an injection, in milligrams, millilitres and syringe
/// ticks. Typing one of them fills in the other two.
class DoseAmountBox extends StatefulWidget {
  const DoseAmountBox({
    super.key,
    required this.mgController,
    required this.conversion,
    required this.onChanged,
    required this.onEditVialAndSyringe,
    this.errorText,
  });

  /// Holds the milligrams: the amount the intake is recorded with.
  final TextEditingController mgController;
  final DoseConversion conversion;

  /// Called when the milligrams changed, whichever amount was typed.
  final VoidCallback onChanged;
  final VoidCallback onEditVialAndSyringe;
  final String? errorText;

  @override
  State<DoseAmountBox> createState() => _DoseAmountBoxState();
}

class _DoseAmountBoxState extends State<DoseAmountBox> {
  final TextEditingController _mlController = TextEditingController();
  final TextEditingController _ticksController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fillFromMg();
  }

  @override
  void didUpdateWidget(DoseAmountBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    final before = oldWidget.conversion;
    final now = widget.conversion;
    final isSameVial = _isSame(before.concentration, now.concentration);
    final isSameSyringe = _isSame(before.tick, now.tick);
    if (!isSameVial || !isSameSyringe) _fillFromMg();
  }

  @override
  void dispose() {
    _mlController.dispose();
    _ticksController.dispose();
    super.dispose();
  }

  // NaN stands for a value that was not given, and is the same as itself.
  bool _isSame(double a, double b) => a == b || (a.isNaN && b.isNaN);

  void _fillFromMg() {
    final mg = parseDecimal(widget.mgController.text);
    final amounts = widget.conversion.fromMg(mg);
    _mlController.text = formatAmountInput(amounts.ml);
    _ticksController.text = formatAmountInput(amounts.ticks);
  }

  void _onMgChanged() {
    _fillFromMg();
    widget.onChanged();
  }

  void _onMlChanged() {
    final ml = parseDecimal(_mlController.text);
    final amounts = widget.conversion.fromMl(ml);
    widget.mgController.text = formatAmountInput(amounts.mg);
    _ticksController.text = formatAmountInput(amounts.ticks);
    widget.onChanged();
  }

  void _onTicksChanged() {
    final ticks = parseDecimal(_ticksController.text);
    final amounts = widget.conversion.fromTicks(ticks);
    widget.mgController.text = formatAmountInput(amounts.mg);
    _mlController.text = formatAmountInput(amounts.ml);
    widget.onChanged();
  }

  Widget _field(
    TextEditingController controller,
    String unit,
    VoidCallback onChanged, {
    String? errorText,
  }) {
    return Expanded(
      child: FormTextField(
        controller: controller,
        label: unit,
        onChanged: onChanged,
        inputType: const TextInputType.numberWithOptions(decimal: true),
        errorText: errorText,
        regexFormatter: RegexPatterns.floatNumber,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final titleStyle = theme.textTheme.titleSmall?.copyWith(
      color: colors.onSurfaceVariant,
    );

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.fromLTRB(16, 4, 8, 8),
      decoration: BoxDecoration(
        border: Border.all(color: colors.outline),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(t.takenAmount, style: titleStyle)),
              IconButton(
                tooltip: t.calculatorVialAndSyringe,
                onPressed: widget.onEditVialAndSyringe,
                icon: const Icon(Symbols.syringe_rounded),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _field(
                  widget.mgController,
                  'mg',
                  _onMgChanged,
                  errorText: widget.errorText,
                ),
                const SizedBox(width: 8),
                _field(_mlController, 'mL', _onMlChanged),
                const SizedBox(width: 8),
                _field(_ticksController, t.calculatorTicks, _onTicksChanged),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
