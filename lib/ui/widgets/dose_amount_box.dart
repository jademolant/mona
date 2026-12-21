// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter/material.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/views/calculator/dose_conversion.dart';
import 'package:mona/ui/widgets/forms/form_text_field.dart';
import 'package:mona/util/decimal_separator.dart';
import 'package:mona/util/regex_patterns.dart';

/// The taken amount of an injection, in milligrams, millilitres and syringe
/// ticks. Typing one of them fills in the other two, with the concentration
/// of the vial and the volume of a tick written underneath.
class DoseAmountBox extends StatefulWidget {
  const DoseAmountBox({
    super.key,
    required this.mgController,
    required this.concentration,
    required this.tick,
    required this.separator,
    required this.onChanged,
    required this.onConcentrationChanged,
    required this.onTickChanged,
    this.errorText,
  });

  /// Holds the milligrams: the amount the intake is recorded with.
  final TextEditingController mgController;

  /// The concentration of the vial, in mg/mL, as last typed.
  final String concentration;

  /// The volume between two ticks of the syringe, in mL, as last typed.
  final String tick;
  final DecimalSeparator separator;

  /// Called when the milligrams changed, whichever amount was typed.
  final VoidCallback onChanged;
  final ValueChanged<String> onConcentrationChanged;
  final ValueChanged<String> onTickChanged;
  final String? errorText;

  @override
  State<DoseAmountBox> createState() => _DoseAmountBoxState();
}

class _DoseAmountBoxState extends State<DoseAmountBox> {
  final TextEditingController _mlController = TextEditingController();
  final TextEditingController _ticksController = TextEditingController();
  final TextEditingController _concentrationController =
      TextEditingController();
  final TextEditingController _tickController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _concentrationController.text = _written(widget.concentration);
    _tickController.text = _written(widget.tick);
    _fillFromMg();
  }

  @override
  void didUpdateWidget(DoseAmountBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Another vial or syringe was chosen: what was typed here is already
    // what the widget was given.
    final isSameVial = _isSame(widget.concentration, _concentrationController);
    final isSameSyringe = _isSame(widget.tick, _tickController);
    if (isSameVial && isSameSyringe) return;

    if (!isSameVial) {
      _concentrationController.text = _written(widget.concentration);
    }
    if (!isSameSyringe) _tickController.text = _written(widget.tick);
    _fillFromMg();
  }

  @override
  void dispose() {
    _mlController.dispose();
    _ticksController.dispose();
    _concentrationController.dispose();
    _tickController.dispose();
    super.dispose();
  }

  String _written(String number) => widget.separator.write(number);

  bool _isSame(String given, TextEditingController field) {
    return _written(given) == _written(field.text);
  }

  DoseConversion get _conversion {
    return DoseConversion(
      concentration: parseDecimal(_concentrationController.text),
      tick: parseDecimal(_tickController.text),
    );
  }

  String _amount(double amount) => _written(formatAmountInput(amount));

  void _fillFromMg() {
    final mg = parseDecimal(widget.mgController.text);
    final amounts = _conversion.fromMg(mg);
    _mlController.text = _amount(amounts.ml);
    _ticksController.text = _amount(amounts.ticks);
  }

  void _onMgChanged() {
    _fillFromMg();
    widget.onChanged();
  }

  void _onMlChanged() {
    final ml = parseDecimal(_mlController.text);
    final amounts = _conversion.fromMl(ml);
    widget.mgController.text = _amount(amounts.mg);
    _ticksController.text = _amount(amounts.ticks);
    widget.onChanged();
  }

  void _onTicksChanged() {
    final ticks = parseDecimal(_ticksController.text);
    final amounts = _conversion.fromTicks(ticks);
    widget.mgController.text = _amount(amounts.mg);
    _mlController.text = _amount(amounts.ml);
    widget.onChanged();
  }

  void _onConcentrationChanged() {
    _fillFromMg();
    widget.onConcentrationChanged(_concentrationController.text);
  }

  void _onTickChanged() {
    _fillFromMg();
    widget.onTickChanged(_tickController.text);
  }

  Widget _field(
    TextEditingController controller,
    String label,
    VoidCallback onChanged, {
    String? suffixText,
    String? errorText,
  }) {
    return Expanded(
      child: FormTextField(
        controller: controller,
        label: label,
        onChanged: onChanged,
        inputType: const TextInputType.numberWithOptions(decimal: true),
        suffixText: suffixText,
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
    final mgField = _field(
      widget.mgController,
      'mg',
      _onMgChanged,
      errorText: widget.errorText,
    );
    final concentrationField = _field(
      _concentrationController,
      t.doseConcentration,
      _onConcentrationChanged,
      suffixText: 'mg/mL',
    );
    final tickField = _field(
      _tickController,
      t.calculatorTickValue,
      _onTickChanged,
      suffixText: 'mL',
    );

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      decoration: BoxDecoration(
        border: Border.all(color: colors.outline),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(t.takenAmount, style: titleStyle),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              mgField,
              const SizedBox(width: 8),
              _field(_mlController, 'mL', _onMlChanged),
              const SizedBox(width: 8),
              _field(_ticksController, t.calculatorTicks, _onTicksChanged),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              concentrationField,
              const SizedBox(width: 8),
              tickField,
            ],
          ),
        ],
      ),
    );
  }
}
