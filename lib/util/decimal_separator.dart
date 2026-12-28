// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

/// The mark the app writes before the decimals of a number.
enum DecimalSeparator {
  point('.', ','),
  comma(',', '.');

  const DecimalSeparator(this.mark, this.groupMark);

  final String mark;

  /// The mark between thousands that goes with [mark].
  final String groupMark;

  /// Writes a number with this mark. [number] has no thousands separators,
  /// and may have been typed with either mark.
  String write(String number) => number.replaceAll(groupMark, mark);

  /// Writes a number that has English thousands separators.
  String writeGrouped(String english) {
    if (this == point) return english;

    final marks = english.split('').map(_swapped);
    return marks.join();
  }

  String _swapped(String character) {
    if (character == '.') return mark;
    if (character == ',') return groupMark;
    return character;
  }
}
