// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

package com.deliacheminot.mona

import java.util.Locale
import org.json.JSONException
import org.json.JSONObject

/**
 * The estradiol levels the app handed over: one every [stepMillis] from
 * [startMillis] on, and how a level is written.
 */
class LevelCurve(
    val startMillis: Long,
    val stepMillis: Long,
    val levels: List<Double>,
    val unit: String,
    val nowLabel: String,
    val decimals: Int,
    val decimalMark: String,
) {
    /**
     * The level at [millis]: in proportion between the two known levels around
     * it, and none outside of what the app handed over.
     */
    fun levelAt(millis: Long): Double {
        if (levels.isEmpty() || stepMillis <= 0L) return 0.0

        val last = levels.size - 1
        val position = (millis - startMillis).toDouble() / stepMillis.toDouble()
        if (position < 0.0 || position > last.toDouble()) return 0.0

        val before = position.toInt().coerceAtMost(last)
        val after = (before + 1).coerceAtMost(last)
        val share = position - before.toDouble()
        return levels[before] + (levels[after] - levels[before]) * share
    }

    /** A level with [digits] decimals and the decimal mark chosen in the app. */
    fun number(level: Double, digits: Int): String {
        val text = String.format(Locale.ROOT, "%.${digits.coerceIn(0, 6)}f", level)
        return text.replace(".", decimalMark)
    }

    /** The level as the chart of the app writes it for now. */
    fun label(level: Double): String {
        return nowLabel.replace("{}", number(level, decimals)) + " " + unit
    }

    companion object {
        /** Null when the app handed over nothing that can be drawn. */
        fun parse(text: String?): LevelCurve? {
            if (text.isNullOrEmpty()) return null

            return try {
                val json = JSONObject(text)
                val saved = json.getJSONArray("levels")
                val levels = List(saved.length()) { index -> saved.getDouble(index) }
                if (levels.isEmpty()) {
                    null
                } else {
                    LevelCurve(
                        startMillis = json.getLong("start"),
                        stepMillis = json.getLong("step"),
                        levels = levels,
                        unit = json.getString("unit"),
                        nowLabel = json.getString("now"),
                        decimals = json.getInt("decimals"),
                        decimalMark = json.getString("mark"),
                    )
                }
            } catch (error: JSONException) {
                null
            }
        }
    }
}

/**
 * The distance between the lines of an axis that goes up to about three times
 * [roughStep]: the closest of 1, 2 or 5 times a power of ten that is no smaller.
 */
fun niceAxisStep(roughStep: Double): Double {
    if (roughStep <= 0.0 || roughStep.isNaN() || roughStep.isInfinite()) return 1.0

    val magnitude = Math.pow(10.0, Math.floor(Math.log10(roughStep)))
    val share = roughStep / magnitude
    val nice = when {
        share <= 1.0 -> 1.0
        share <= 2.0 -> 2.0
        share <= 5.0 -> 5.0
        else -> 10.0
    }
    return nice * magnitude
}
