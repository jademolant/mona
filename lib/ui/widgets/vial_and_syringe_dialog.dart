// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter/material.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/widgets/forms/form_text_field.dart';
import 'package:mona/util/regex_patterns.dart';

/// What converts a dose in milligrams into millilitres and syringe ticks, as
/// the user typed it.
typedef VialAndSyringe = ({String concentration, String tick});

/// Asks for the concentration of the vial and the volume between two ticks of
/// the syringe. Gives back what was typed, or null when it was dismissed.
Future<VialAndSyringe?> showVialAndSyringeDialog(
  BuildContext context,
  VialAndSyringe current,
) {
  return showDialog<VialAndSyringe>(
    context: context,
    builder: (context) => _VialAndSyringeDialog(current),
  );
}

class _VialAndSyringeDialog extends StatefulWidget {
  const _VialAndSyringeDialog(this.current);

  final VialAndSyringe current;

  @override
  State<_VialAndSyringeDialog> createState() => _VialAndSyringeDialogState();
}

class _VialAndSyringeDialogState extends State<_VialAndSyringeDialog> {
  late final TextEditingController _concentrationController;
  late final TextEditingController _tickController;

  @override
  void initState() {
    super.initState();
    final current = widget.current;
    _concentrationController = TextEditingController(
      text: current.concentration,
    );
    _tickController = TextEditingController(text: current.tick);
  }

  @override
  void dispose() {
    _concentrationController.dispose();
    _tickController.dispose();
    super.dispose();
  }

  void _save() {
    final VialAndSyringe typed = (
      concentration: _concentrationController.text,
      tick: _tickController.text,
    );
    Navigator.of(context).pop(typed);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(t.calculatorVialAndSyringe),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FormTextField(
            controller: _concentrationController,
            label: t.vialConcentration,
            onChanged: () {},
            inputType: const TextInputType.numberWithOptions(decimal: true),
            suffixText: 'mg/mL',
            regexFormatter: RegexPatterns.floatNumber,
          ),
          FormTextField(
            controller: _tickController,
            label: t.calculatorTickValue,
            onChanged: () {},
            inputType: const TextInputType.numberWithOptions(decimal: true),
            suffixText: 'mL',
            regexFormatter: RegexPatterns.floatNumber,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.cancel),
        ),
        TextButton(onPressed: _save, child: Text(t.save)),
      ],
    );
  }
}
