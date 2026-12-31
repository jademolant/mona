// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

package com.deliacheminot.mona

import java.util.Locale
import org.json.JSONException
import org.json.JSONObject

/**
 * The estradiol levels the app handed over: one every [stepMillis] from
 * [startMillis] on, and how a level is written. With a next injection comes
 * the [forecast]: the same levels, with that injection counted in.
 */
class LevelCurve(
    val startMillis: Long,
    val stepMillis: Long,
    val levels: List<Double>,
    val unit: String,
    val nowLabel: String,
    val decimals: Int,
    val decimalMark: String,
    val nextInjectionMillis: Long?,
    val forecast: List<Double>,
) {
    /**
     * The level at [millis]: in proportion between the two known levels around
     * it, and none outside of what the app handed over.
     */
    fun levelAt(millis: Long): Double = valueAt(levels, millis)

    /**
     * The level at [millis] once the next injection is taken: the one of
     * [levelAt] when no forecast came with the levels.
     */
    fun forecastAt(millis: Long): Double {
        return valueAt(if (forecast.size == levels.size) forecast else levels, millis)
    }

    /**
     * The curve as it is at [nowMillis]. The app may have handed it over long
     * ago: an injection that was still to come then and has not been taken
     * since is overdue, so it is due now, and what it adds to the levels
     * starts now.
     */
    fun asOf(nowMillis: Long): LevelCurve {
        val next = nextInjectionMillis ?: return this
        if (next >= nowMillis) return this

        val delay = nowMillis - next
        val delayed = levels.mapIndexed { index, level ->
            val planned = startMillis + index.toLong() * stepMillis - delay
            level + forecastAt(planned) - levelAt(planned)
        }
        return LevelCurve(
            startMillis = startMillis,
            stepMillis = stepMillis,
            levels = levels,
            unit = unit,
            nowLabel = nowLabel,
            decimals = decimals,
            decimalMark = decimalMark,
            nextInjectionMillis = nowMillis,
            forecast = delayed,
        )
    }

    /**
     * Until when a chart goes on to show what the next injection leads to: its
     * peak, where it adds the most to the levels, and some of the fall after
     * it. Null without a next injection.
     */
    fun forecastShownUntilMillis(): Long? {
        val next = nextInjectionMillis ?: return null
        if (forecast.size != levels.size || stepMillis <= 0L) return next

        var peak = 0
        for (index in levels.indices) {
            val added = forecast[index] - levels[index]
            if (added > forecast[peak] - levels[peak]) peak = index
        }
        val peakMillis = startMillis + peak.toLong() * stepMillis
        if (peakMillis <= next) return next
        return peakMillis + (peakMillis - next) / 2L
    }

    private fun valueAt(levels: List<Double>, millis: Long): Double {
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
                val ahead = json.optJSONArray("forecast")
                val forecast = List(ahead?.length() ?: 0) { index -> ahead!!.getDouble(index) }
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
                        nextInjectionMillis =
                            if (json.has("nextInjection")) json.getLong("nextInjection") else null,
                        forecast = forecast,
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

/** The levels between the bottom and the top of a chart. */
data class LevelRange(val lowest: Double, val highest: Double) {
    val span: Double get() = highest - lowest

    /** The multiples of [step] that fall within the range. */
    fun lines(step: Double): List<Double> {
        if (step <= 0.0) return emptyList()

        val first = Math.ceil(lowest / step).toInt()
        val last = Math.floor(highest / step).toInt()
        return (first..last).map { index -> index * step }
    }
}

/**
 * The range in which the chart shows [levels]: they fill its height, with a
 * little air around them. Levels that hardly change are not blown up: the
 * range is at least a fifth of the highest.
 */
fun fittedLevelRange(levels: List<Double>): LevelRange {
    val highest = levels.maxOrNull() ?: 0.0
    if (highest <= 0.0) return LevelRange(0.0, 1.0)

    val lowest = levels.minOrNull() ?: 0.0
    val spread = highest - lowest
    val span = spread.coerceAtLeast(highest / 5.0)
    val slack = (span - spread) / 2
    return LevelRange(
        lowest = (lowest - slack - span * 0.1).coerceAtLeast(0.0),
        highest = highest + slack + span * 0.1,
    )
}

private const val USUAL_NOW_SHARE = 0.8
private const val LEAST_NOW_SHARE = 0.25
private const val RIGHT_MARGIN_SHARE = 0.03

/**
 * Where now sits along the width of a chart that spans [windowMillis]: at four
 * fifths, most of it being what the levels have been. When there is something
 * to show up to [shownUntilMillis], now moves left to leave room for it, down
 * to a quarter of the width.
 */
fun nowShare(
    nowMillis: Long,
    nextMillis: Long?,
    shownUntilMillis: Long?,
    windowMillis: Long,
): Double {
    if (nextMillis == null || shownUntilMillis == null) return USUAL_NOW_SHARE
    if (shownUntilMillis <= nowMillis || windowMillis <= 0L) return USUAL_NOW_SHARE

    // An injection too far ahead to be shown moves nothing.
    val room = 1.0 - RIGHT_MARGIN_SHARE
    val window = windowMillis.toDouble()
    if ((nextMillis - nowMillis).toDouble() / window > room - LEAST_NOW_SHARE) return USUAL_NOW_SHARE

    val share = room - (shownUntilMillis - nowMillis).toDouble() / window
    return share.coerceIn(LEAST_NOW_SHARE, USUAL_NOW_SHARE)
}
