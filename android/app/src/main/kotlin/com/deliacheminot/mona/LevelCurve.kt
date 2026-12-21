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

    /** The level as the chart of the app writes it for now. */
    fun label(level: Double): String {
        val digits = decimals.coerceIn(0, 6)
        val number = String.format(Locale.ROOT, "%.${digits}f", level)
        return nowLabel.replace("{}", number.replace(".", decimalMark)) + " " + unit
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
