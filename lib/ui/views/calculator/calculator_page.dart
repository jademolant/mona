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

enum _Section { dose, levels }

/// The fields of the dose section, by the name they are saved under.
class _DoseField {
  static const concentration = 'conc';
  static const tick = 'tick';
  static const mg = 'mg';
  static const ml = 'ml';
  static const ticks = 'ticks';
}

const _sectionField = 'tab';
const double _cardRadius = 18;
const double _tileRadius = 14;
const double _gap = 12;

/// Converts doses between mg, mL and syringe ticks, and hormone levels
/// between units. Everything typed is kept for the next visit.
class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  late final PreferencesService _preferences;
  final Map<String, TextEditingController> _fields = {};
  final Map<CalculatorHormone, LevelUnit> _units = {};

  // The level a tapped row stood for, so that rounding does not add up.
  final Map<CalculatorHormone, double> _exactPgPerMl = {};
  _Section _section = _Section.dose;

  @override
  void initState() {
    super.initState();
    _preferences = context.read<PreferencesService>();

    final savedSection = _preferences.calculatorField(_sectionField);
    if (savedSection == _Section.levels.name) _section = _Section.levels;

    final language = LocaleSettings.currentLocale.languageTag;
    final locale = intlSafeLanguageTag(language);
    final defaultTick = NumberFormat('0.##', locale).format(0.01);
    _addField(_DoseField.concentration, orElse: '40');
    _addField(_DoseField.tick, orElse: defaultTick);
    _addField(_DoseField.mg);
    _addField(_DoseField.ml);
    _addField(_DoseField.ticks);
    for (final hormone in CalculatorHormone.values) {
      _addField(hormone.name);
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

  /// Opens [field] with what was saved, or with [orElse] when that is empty.
  void _addField(String field, {String orElse = ''}) {
    final saved = _preferences.calculatorField(field) ?? '';
    final text = saved.trim().isEmpty ? orElse : saved;
    _fields[field] = TextEditingController(text: text);
  }

  LevelUnit _savedUnit(CalculatorHormone hormone) {
    final saved = _preferences.calculatorField('${hormone.name}_unit');
    for (final unit in LevelUnit.values) {
      if (unit.name == saved) return unit;
    }
    return hormone.defaultUnit;
  }

  double _number(String field) => parseDecimal(_fields[field]!.text);

  void _selectSection(_Section section) {
    setState(() => _section = section);
    _preferences.setCalculatorField(_sectionField, section.name);
  }

  void _onDoseChanged(String field, String text) {
    setState(() {});
    _preferences.setCalculatorField(field, text);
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
      _fields[hormone.name]!.text = text;
      _units[hormone] = unit;
      _exactPgPerMl[hormone] = pgPerMl;
    });
    _preferences.setCalculatorField(hormone.name, text);
    _preferences.setCalculatorField('${hormone.name}_unit', unit.name);
  }

  /// The level typed for [hormone], in pg/mL. NaN when there is none.
  double _pgPerMl(CalculatorHormone hormone) {
    final typed = _number(hormone.name);
    if (typed.isNaN) return double.nan;

    final exact = _exactPgPerMl[hormone];
    return exact ?? hormone.toPgPerMl(typed, _units[hormone]!);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDose = _section == _Section.dose;
    final cards = isDose ? _doseCards(context) : _levelCards(context);

    final selector = SegmentedButton<_Section>(
      segments: [
        ButtonSegment(
          value: _Section.dose,
          label: Text(t.calculatorDose),
          icon: const Icon(Symbols.syringe_rounded),
        ),
        ButtonSegment(
          value: _Section.levels,
          label: Text(t.nav_levels),
          icon: const Icon(Symbols.labs_rounded),
        ),
      ],
      selected: {_section},
      onSelectionChanged: (selection) => _selectSection(selection.first),
    );
    final savedNote = Text(
      t.calculatorSavedOnDevice,
      textAlign: TextAlign.center,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );

    final children = <Widget>[selector, const SizedBox(height: _gap)];
    for (final card in cards) {
      children.add(card);
      children.add(const SizedBox(height: _gap));
    }
    children.add(savedNote);

    return ListView(
      padding: const EdgeInsets.all(borderPadding),
      children: children,
    );
  }

  List<Widget> _doseCards(BuildContext context) {
    final locale = context.intlLanguageTag;
    final conversion = DoseConversion(
      concentration: _number(_DoseField.concentration),
      tick: _number(_DoseField.tick),
    );
    final mg = _number(_DoseField.mg);
    final ml = _number(_DoseField.ml);
    final ticks = _number(_DoseField.ticks);
    String shown(double dose) => formatDose(dose, locale);

    return [
      _CalculatorCard(
        badge: '⚙',
        title: t.calculatorVialAndSyringe,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _NumberField(
                  controller: _fields[_DoseField.concentration]!,
                  label: t.concentration,
                  unit: 'mg/mL',
                  onChanged: _onDoseChanged,
                  field: _DoseField.concentration,
                ),
              ),
              const SizedBox(width: _gap),
              Expanded(
                child: _NumberField(
                  controller: _fields[_DoseField.tick]!,
                  label: t.calculatorTickValue,
                  unit: 'mL',
                  onChanged: _onDoseChanged,
                  field: _DoseField.tick,
                ),
              ),
            ],
          ),
        ],
      ),
      _CalculatorCard(
        badge: '1',
        title: t.calculatorConvertMg,
        children: [
          _NumberField(
            controller: _fields[_DoseField.mg]!,
            label: t.calculatorEnterMg,
            unit: 'mg',
            onChanged: _onDoseChanged,
            field: _DoseField.mg,
            isLarge: true,
          ),
          const SizedBox(height: _gap),
          _ResultRow(
            first: _Result(shown(conversion.mlFromMg(mg)), 'mL'),
            second: _Result(
              shown(conversion.ticksFromMg(mg)),
              t.calculatorTicks,
            ),
          ),
        ],
      ),
      _CalculatorCard(
        badge: '2',
        title: t.calculatorConvertMl,
        children: [
          _NumberField(
            controller: _fields[_DoseField.ml]!,
            label: t.calculatorEnterMl,
            unit: 'mL',
            onChanged: _onDoseChanged,
            field: _DoseField.ml,
            isLarge: true,
          ),
          const SizedBox(height: _gap),
          _ResultRow(
            first: _Result(shown(conversion.mgFromMl(ml)), 'mg'),
            second: _Result(
              shown(conversion.ticksFromMl(ml)),
              t.calculatorTicks,
            ),
          ),
        ],
      ),
      _CalculatorCard(
        badge: '3',
        title: t.calculatorConvertTicks,
        children: [
          _NumberField(
            controller: _fields[_DoseField.ticks]!,
            label: t.calculatorEnterTicks,
            unit: t.calculatorTicks,
            onChanged: _onDoseChanged,
            field: _DoseField.ticks,
            isLarge: true,
          ),
          const SizedBox(height: _gap),
          _ResultRow(
            first: _Result(shown(conversion.mlFromTicks(ticks)), 'mL'),
            second: _Result(shown(conversion.mgFromTicks(ticks)), 'mg'),
          ),
        ],
      ),
    ];
  }

  List<Widget> _levelCards(BuildContext context) {
    final cards = <Widget>[];
    for (final hormone in CalculatorHormone.values) {
      cards.add(_levelCard(context, hormone));
    }
    return cards;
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _NumberField(
                controller: _fields[hormone.name]!,
                label: label,
                onChanged: (_, text) => _onLevelChanged(hormone, text),
                field: hormone.name,
                isLarge: true,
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

/// One step of the calculator: a badge, a title and what belongs to it.
class _CalculatorCard extends StatelessWidget {
  const _CalculatorCard({
    required this.badge,
    required this.title,
    required this.children,
    this.subtitle,
  });

  final String badge;
  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final subtitle = this.subtitle;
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
            if (subtitle != null) Text(subtitle, style: mutedStyle),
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

/// A field to type a number in. It tells [onChanged] which [field] changed.
class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.controller,
    required this.label,
    required this.onChanged,
    required this.field,
    this.unit,
    this.isLarge = false,
  });

  final TextEditingController controller;
  final String label;
  final void Function(String field, String text) onChanged;
  final String field;
  final String? unit;
  final bool isLarge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isInvalid = isInvalidDecimal(controller.text);
    final textStyle = isLarge
        ? theme.textTheme.headlineSmall
        : theme.textTheme.titleMedium;
    final fill = isLarge ? colors.tertiaryContainer : colors.primaryContainer;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_tileRadius),
      borderSide: BorderSide(color: colors.outline, width: isLarge ? 2 : 1.5),
    );

    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: textStyle?.copyWith(fontWeight: FontWeight.w700),
      onChanged: (text) => onChanged(field, text),
      decoration: InputDecoration(
        labelText: label,
        suffixText: unit,
        errorText: isInvalid ? t.mustBePositiveNumber : null,
        filled: true,
        fillColor: fill,
        border: border,
        enabledBorder: border,
      ),
    );
  }
}

/// A converted amount and its unit.
class _Result {
  const _Result(this.value, this.unit);

  final String value;
  final String unit;
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({required this.first, required this.second});

  final _Result first;
  final _Result second;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _ResultBox(child: _ResultText(first))),
        const SizedBox(width: 10),
        Expanded(child: _ResultBox(child: _ResultText(second))),
      ],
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

class _ResultText extends StatelessWidget {
  const _ResultText(this.result);

  final _Result result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final valueStyle = theme.textTheme.headlineSmall?.copyWith(
      color: theme.colorScheme.primary,
      fontWeight: FontWeight.w800,
    );
    final unitStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(result.value, style: valueStyle),
        Text(result.unit, style: unitStyle),
      ],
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
