// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

package com.deliacheminot.mona

import org.junit.Assert.assertEquals
import org.junit.Assert.assertSame
import org.junit.Test

class LevelCurveTest {
    // One level every 10 from 0 on. The injection due at 20 adds 0, 8, 4, 0.
    private fun curve(nextInjectionMillis: Long?) = LevelCurve(
        startMillis = 0L,
        stepMillis = 10L,
        levels = listOf(9.0, 8.0, 7.0, 6.0, 5.0, 4.0, 3.0, 2.0),
        unit = "pg/mL",
        nowLabel = "{}",
        decimals = 0,
        decimalMark = ".",
        nextInjectionMillis = nextInjectionMillis,
        forecast = listOf(9.0, 8.0, 7.0, 14.0, 9.0, 4.0, 3.0, 2.0),
    )

    @Test
    fun overdueInjection_isDueNow() {
        val late = curve(20L).asOf(40L)

        assertEquals(40L, late.nextInjectionMillis)
        assertEquals(listOf(9.0, 8.0, 7.0, 6.0, 5.0, 12.0, 7.0, 2.0), late.forecast)
        assertEquals(55L, late.forecastShownUntilMillis())
    }

    @Test
    fun overdueInjection_leavesTheLevelsAsTheyAre() {
        assertEquals(curve(20L).levels, curve(20L).asOf(40L).levels)
    }

    @Test
    fun injectionStillToCome_keepsItsMoment() {
        val early = curve(20L)

        assertSame(early, early.asOf(15L))
    }

    @Test
    fun noInjection_changesNothing() {
        val alone = curve(null)

        assertSame(alone, alone.asOf(40L))
    }

    @Test
    fun range_fitsTheLevels() {
        assertEquals(LevelRange(90.0, 210.0), fittedLevelRange(listOf(100.0, 200.0, 150.0)))
    }

    @Test
    fun range_neverGoesBelowZero() {
        assertEquals(LevelRange(0.0, 110.0), fittedLevelRange(listOf(0.0, 100.0)))
        assertEquals(LevelRange(0.0, 1.0), fittedLevelRange(listOf(0.0, 0.0)))
    }

    @Test
    fun range_doesNotBlowUpFlatLevels() {
        assertEquals(LevelRange(98.0, 102.0), fittedLevelRange(listOf(100.0, 100.0)))
    }

    @Test
    fun lines_areTheMultiplesWithinTheRange() {
        assertEquals(listOf(100.0, 150.0, 200.0), LevelRange(90.0, 210.0).lines(50.0))
        assertEquals(listOf(0.0, 50.0), LevelRange(0.0, 60.0).lines(50.0))
    }
}
