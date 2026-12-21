// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/i18n/build_context_extensions.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/constants/dimensions.dart';
import 'package:mona/ui/views/calculator/dose_conversion.dart';
import 'package:mona/ui/views/calculator/level_conversion.dart';
import 'package:provider/provider.dart';

const double _cardRadius = 18;
const double _tileRadius = 14;
const double _gap = 12;

/// Converts estradiol and testosterone levels between the units blood tests
/// report them in. Everything typed is kept for the next visit.
class LevelCalculatorPage extends StatefulWidget {
  const LevelCalculatorPage({super.key});

  @override
  State<LevelCalculatorPage> createState() => _LevelCalculatorPageState();
}

class _LevelCalculatorPageState extends State<LevelCalculatorPage> {
  late final PreferencesService _preferences;
  final Map<CalculatorHormone, TextEditingController> _fields = {};
  final Map<CalculatorHormone, LevelUnit> _units = {};

  // The level a tapped row stood for, so that rounding does not add up.
  final Map<CalculatorHormone, double> _exactPgPerMl = {};

  @override
  void initState() {
    super.initState();
    _preferences = context.read<PreferencesService>();

    for (final hormone in CalculatorHormone.values) {
      final saved = _preferences.calculatorField(hormone.name) ?? '';
      _fields[hormone] = TextEditingController(text: saved);
      _units[hormone] = _savedUnit(hormone);
    }
  }

  @override
  void dispose() {
    for (final field in _fields.values) {
      field.dispose();
    }
    super.dispose();
  }

  LevelUnit _savedUnit(CalculatorHormone hormone) {
    final saved = _preferences.calculatorField('${hormone.name}_unit');
    for (final unit in LevelUnit.values) {
      if (unit.name == saved) return unit;
    }
    return hormone.defaultUnit;
  }

  void _onLevelChanged(CalculatorHormone hormone, String text) {
    setState(() => _exactPgPerMl.remove(hormone));
    _preferences.setCalculatorField(hormone.name, text);
  }

  void _onUnitChanged(CalculatorHormone hormone, LevelUnit unit) {
    setState(() {
      _units[hormone] = unit;
      _exactPgPerMl.remove(hormone);
    });
    _preferences.setCalculatorField('${hormone.name}_unit', unit.name);
  }

  /// Makes the level of a result row the one to convert from.
  void _useLevel(CalculatorHormone hormone, LevelUnit unit, double pgPerMl) {
    final level = hormone.fromPgPerMl(pgPerMl, unit);
    final text = formatLevelInput(level, context.intlLanguageTag);
    setState(() {
      _fields[hormone]!.text = text;
      _units[hormone] = unit;
      _exactPgPerMl[hormone] = pgPerMl;
    });
    _preferences.setCalculatorField(hormone.name, text);
    _preferences.setCalculatorField('${hormone.name}_unit', unit.name);
  }

  /// The level typed for [hormone], in pg/mL. NaN when there is none.
  double _pgPerMl(CalculatorHormone hormone) {
    final typed = parseDecimal(_fields[hormone]!.text);
    if (typed.isNaN) return double.nan;

    final exact = _exactPgPerMl[hormone];
    return exact ?? hormone.toPgPerMl(typed, _units[hormone]!);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final savedNote = Text(
      t.calculatorSavedOnDevice,
      textAlign: TextAlign.center,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );

    final children = <Widget>[];
    for (final hormone in CalculatorHormone.values) {
      children.add(_levelCard(context, hormone));
      children.add(const SizedBox(height: _gap));
    }
    children.add(savedNote);

    return Scaffold(
      appBar: AppBar(title: Text(t.levelCalculator)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(borderPadding),
          children: children,
        ),
      ),
    );
  }

  Widget _levelCard(BuildContext context, CalculatorHormone hormone) {
    final locale = context.intlLanguageTag;
    final isEstradiol = hormone == CalculatorHormone.estradiol;
    final name = isEstradiol ? t.estradiol : t.testosterone;
    final label = isEstradiol
        ? t.calculatorEnterEstradiol
        : t.calculatorEnterTestosterone;
    final molarMass = NumberFormat('0.00', locale).format(hormone.molarMass);
    final unit = _units[hormone]!;
    final pgPerMl = _pgPerMl(hormone);

    final rows = <Widget>[];
    for (final other in LevelUnit.values) {
      if (other == unit) continue;

      final level = hormone.fromPgPerMl(pgPerMl, other);
      VoidCallback? onTap;
      if (level.isFinite) onTap = () => _useLevel(hormone, other, pgPerMl);

      final row = _LevelRow(
        value: formatLevel(level, locale),
        unit: other.label,
        onTap: onTap,
      );
      rows.add(row);
    }

    return _CalculatorCard(
      badge: hormone.badge,
      title: '$name (${hormone.formula})',
      subtitle: '${t.calculatorMolarMass}: $molarMass g/mol',
      children: [
        Row(
          children: [
            Expanded(
              child: _LevelField(
                controller: _fields[hormone]!,
                label: label,
                onChanged: (text) => _onLevelChanged(hormone, text),
              ),
            ),
            const SizedBox(width: _gap),
            DropdownButton<LevelUnit>(
              value: unit,
              onChanged: (chosen) {
                if (chosen != null) _onUnitChanged(hormone, chosen);
              },
              items: [
                for (final choice in LevelUnit.values)
                  DropdownMenuItem(value: choice, child: Text(choice.label)),
              ],
            ),
          ],
        ),
        const SizedBox(height: _gap),
        _ResultBox(child: Column(children: rows)),
      ],
    );
  }
}

/// One hormone of the calculator: a badge, a title and what belongs to it.
class _CalculatorCard extends StatelessWidget {
  const _CalculatorCard({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String badge;
  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final titleStyle = theme.textTheme.titleMedium?.copyWith(
      color: colors.primary,
      fontWeight: FontWeight.w700,
    );
    final mutedStyle = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_cardRadius),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                _Badge(badge),
                const SizedBox(width: 10),
                Expanded(child: Text(title, style: titleStyle)),
              ],
            ),
            Text(subtitle, style: mutedStyle),
            const SizedBox(height: _gap),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelLarge?.copyWith(
      color: theme.colorScheme.onSecondary,
      fontWeight: FontWeight.w700,
    );

    return Container(
      constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.colorScheme.secondary,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Text(text, style: style),
    );
  }
}

/// The field a level is typed in.
class _LevelField extends StatelessWidget {
  const _LevelField({
    required this.controller,
    required this.label,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isInvalid = isInvalidDecimal(controller.text);
    final textStyle = theme.textTheme.headlineSmall;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_tileRadius),
      borderSide: BorderSide(color: colors.outline, width: 2),
    );

    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: textStyle?.copyWith(fontWeight: FontWeight.w700),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        errorText: isInvalid ? t.mustBePositiveNumber : null,
        filled: true,
        fillColor: colors.tertiaryContainer,
        border: border,
        enabledBorder: border,
      ),
    );
  }
}

class _ResultBox extends StatelessWidget {
  const _ResultBox({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(_tileRadius),
      ),
      child: child,
    );
  }
}

/// A level in another unit. Tapping it converts from that level instead.
class _LevelRow extends StatelessWidget {
  const _LevelRow({
    required this.value,
    required this.unit,
    required this.onTap,
  });

  final String value;
  final String unit;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final valueStyle = theme.textTheme.titleLarge?.copyWith(
      color: colors.primary,
      fontWeight: FontWeight.w800,
    );
    final unitStyle = theme.textTheme.bodyMedium?.copyWith(
      color: colors.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );
    final arrowColor = onTap == null ? Colors.transparent : colors.outline;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Expanded(child: Text(value, style: valueStyle)),
            Text(unit, style: unitStyle),
            const SizedBox(width: 10),
            Icon(Symbols.arrow_upward_rounded, size: 16, color: arrowColor),
          ],
        ),
      ),
    );
  }
}
