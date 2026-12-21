package com.deliacheminot.mona

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.DashPathEffect
import android.graphics.Paint
import android.graphics.Path
import android.net.Uri
import android.os.Build
import android.util.TypedValue
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.GlanceTheme
import androidx.glance.Image
import androidx.glance.ImageProvider
import androidx.glance.LocalSize
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.SizeMode
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.background
import androidx.glance.currentState
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.ContentScale
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.padding
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import es.antonborri.home_widget.actionStartActivity
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale

private const val PADDING_DP = 12f
private const val LABEL_TEXT_SP = 12f
private const val AXIS_TEXT_SP = 10f

// Dates are written at least this far apart.
private const val DATE_SPACING_DP = 44f
private const val WINDOW_DAYS = 14

// What a tap on the widget opens: the app reads it to show the levels chart.
private const val LEVELS_URI = "mona://levels"

// The chart shows this many days around now.
private const val WINDOW_MILLIS = WINDOW_DAYS * 24L * 60L * 60L * 1000L
private const val SAMPLES = 160

private fun GlanceModifier.appWidgetBackgroundRadius(): GlanceModifier =
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
        cornerRadius(android.R.dimen.system_app_widget_background_radius)
    } else {
        cornerRadius(16.dp)
    }

class HrtGlanceWidget : GlanceAppWidget() {

    override val stateDefinition = HomeWidgetGlanceStateDefinition()

    override val sizeMode = SizeMode.Exact

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent { Content(context, currentState()) }
    }

    @Composable
    private fun Content(context: Context, state: HomeWidgetGlanceState) {
        val prefs = state.preferences
        val curve = LevelCurve.parse(prefs.getString("e2_levels", null))
        val localeTag = prefs.getString("app_locale", "en") ?: "en"
        val size = LocalSize.current
        val nowMillis = System.currentTimeMillis()
        // The address differs at every refresh: an address the app was already
        // opened with would only bring it to the front, without telling it.
        val levelsUri = Uri.parse("$LEVELS_URI?at=$nowMillis")

        GlanceTheme {
            val curveColor = GlanceTheme.colors.primary.getColor(context).toArgb()
            val nowColor = GlanceTheme.colors.tertiary.getColor(context).toArgb()
            val axisColor = GlanceTheme.colors.onSurfaceVariant.getColor(context).toArgb()
            val gridColor = GlanceTheme.colors.outline.getColor(context).toArgb()

            Box(
                modifier = GlanceModifier
                    .fillMaxSize()
                    .background(GlanceTheme.colors.widgetBackground)
                    .appWidgetBackgroundRadius()
                    .padding(PADDING_DP.dp)
                    .clickable(
                        onClick = actionStartActivity<MainActivity>(
                            context,
                            levelsUri,
                        ),
                    ),
                contentAlignment = Alignment.Center,
            ) {
                if (curve == null) {
                    Text(
                        text = localizedContext(context, localeTag)
                            .getString(R.string.hrt_home_widget_placeholder),
                        style = TextStyle(
                            color = GlanceTheme.colors.primary,
                            fontSize = 14.sp,
                        ),
                    )
                } else {
                    val chart = drawChart(
                        context = context,
                        curve = curve,
                        widthDp = size.width.value - PADDING_DP * 2f,
                        heightDp = size.height.value - PADDING_DP * 2f,
                        curveColor = curveColor,
                        nowColor = nowColor,
                        axisColor = axisColor,
                        gridColor = gridColor,
                        nowMillis = nowMillis,
                        locale = Locale.forLanguageTag(localeTag),
                    )
                    Image(
                        provider = ImageProvider(chart),
                        contentDescription = curve.label(curve.levelAt(nowMillis)),
                        contentScale = ContentScale.FillBounds,
                        modifier = GlanceModifier.fillMaxSize(),
                    )
                }
            }
        }
    }

    /**
     * The levels of the days around now, with now in the middle: a dashed line,
     * a dot on the curve and the level written next to them. Both axes are
     * numbered, over a dashed grid.
     */
    private fun drawChart(
        context: Context,
        curve: LevelCurve,
        widthDp: Float,
        heightDp: Float,
        curveColor: Int,
        nowColor: Int,
        axisColor: Int,
        gridColor: Int,
        nowMillis: Long,
        locale: Locale,
    ): Bitmap {
        val metrics = context.resources.displayMetrics
        val density = metrics.density
        val widthPx = (widthDp * density).toInt().coerceAtLeast(1)
        val heightPx = (heightDp * density).toInt().coerceAtLeast(1)
        val width = widthPx.toFloat()
        val height = heightPx.toFloat()
        val labelSize =
            TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, LABEL_TEXT_SP, metrics)
        val axisSize =
            TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, AXIS_TEXT_SP, metrics)

        val bitmap = Bitmap.createBitmap(widthPx, heightPx, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)

        // What comes after the next injection is a forecast that counts it in:
        // the chart leaves room for its peak.
        val nextInjection = curve.nextInjectionMillis
        val hasForecast = nextInjection != null && nextInjection > nowMillis
        val forecastFrom = if (hasForecast) nextInjection!! else Long.MAX_VALUE
        val shownUntil = if (hasForecast) curve.forecastShownUntilMillis() else null
        val share = nowShare(nowMillis, nextInjection, shownUntil, WINDOW_MILLIS)
        val from = nowMillis - (WINDOW_MILLIS * share).toLong()
        val to = from + WINDOW_MILLIS
        val samples = List(SAMPLES + 1) { index ->
            val millis = from + (to - from) * index.toLong() / SAMPLES.toLong()
            if (millis > forecastFrom) curve.forecastAt(millis) else curve.levelAt(millis)
        }
        val highest = (samples.maxOrNull() ?: 0.0).coerceAtLeast(1.0) * 1.1

        // The lines of the level axis, and how their numbers are written.
        val levelStep = niceAxisStep(highest / 3.0)
        val levelDigits = if (levelStep < 1.0) curve.decimals.coerceAtLeast(1) else 0
        val levelLines = ArrayList<Double>()
        var levelLine = 0.0
        while (levelLine <= highest) {
            levelLines.add(levelLine)
            levelLine += levelStep
        }

        val text = Paint(Paint.ANTI_ALIAS_FLAG)
        text.color = axisColor
        text.textSize = axisSize
        val gap = 4f * density
        var numbersWidth = 0f
        for (line in levelLines) {
            val numberWidth = text.measureText(curve.number(line, levelDigits))
            if (numberWidth > numbersWidth) numbersWidth = numberWidth
        }

        // The plot leaves room for the numbers on the left, the dates below and
        // the level of now above.
        val plotLeft = numbersWidth + gap
        val plotRight = width
        val plotTop = labelSize * 1.6f
        val plotBottom = height - axisSize * 1.5f
        val plotWidth = (plotRight - plotLeft).coerceAtLeast(1f)
        val plotHeight = (plotBottom - plotTop).coerceAtLeast(1f)
        fun xOf(millis: Long): Float =
            plotLeft + plotWidth * (millis - from).toFloat() / (to - from).toFloat()
        fun yOf(level: Double): Float = plotBottom - (level / highest).toFloat() * plotHeight

        val grid = Paint(Paint.ANTI_ALIAS_FLAG)
        grid.style = Paint.Style.STROKE
        grid.color = gridColor
        grid.alpha = 110
        grid.strokeWidth = density
        grid.pathEffect = DashPathEffect(floatArrayOf(3f * density, 3f * density), 0f)
        val gridLines = Path()

        text.textAlign = Paint.Align.RIGHT
        for (line in levelLines) {
            val y = yOf(line)
            gridLines.moveTo(plotLeft, y)
            gridLines.lineTo(plotRight, y)
            val number = curve.number(line, levelDigits)
            canvas.drawText(number, numbersWidth, y + axisSize * 0.35f, text)
        }

        // One date every few days, counted from today so that today is one.
        val datesThatFit = (plotWidth / (DATE_SPACING_DP * density)).toInt().coerceAtLeast(1)
        val daysApart = ((WINDOW_DAYS + datesThatFit - 1) / datesThatFit).coerceAtLeast(1)
        val pattern = android.text.format.DateFormat.getBestDateTimePattern(locale, "Md")
        val dateFormat = SimpleDateFormat(pattern, locale)
        val day = Calendar.getInstance()
        day.timeInMillis = nowMillis
        day.set(Calendar.HOUR_OF_DAY, 0)
        day.set(Calendar.MINUTE, 0)
        day.set(Calendar.SECOND, 0)
        day.set(Calendar.MILLISECOND, 0)
        while (day.timeInMillis - daysApart * 24L * 60L * 60L * 1000L >= from) {
            day.add(Calendar.DAY_OF_MONTH, -daysApart)
        }

        text.textAlign = Paint.Align.CENTER
        while (day.timeInMillis <= to) {
            val x = xOf(day.timeInMillis)
            if (x >= plotLeft) {
                gridLines.moveTo(x, plotTop)
                gridLines.lineTo(x, plotBottom)
                val date = dateFormat.format(Date(day.timeInMillis))
                val half = text.measureText(date) / 2f
                val dateX = x.coerceIn(half, (width - half).coerceAtLeast(half))
                canvas.drawText(date, dateX, height - axisSize * 0.2f, text)
            }
            day.add(Calendar.DAY_OF_MONTH, daysApart)
        }
        canvas.drawPath(gridLines, grid)

        val line = Path()
        line.moveTo(xOf(from), yOf(samples[0]))
        for (index in 1..SAMPLES) {
            val millis = from + (to - from) * index.toLong() / SAMPLES.toLong()
            line.lineTo(xOf(millis), yOf(samples[index]))
        }
        val area = Path(line)
        area.lineTo(plotRight, plotBottom)
        area.lineTo(plotLeft, plotBottom)
        area.close()

        val paint = Paint(Paint.ANTI_ALIAS_FLAG)
        // The curve up to the next injection, then the forecast in the colour
        // of what is still to come.
        val forecastX = if (forecastFrom <= to) xOf(forecastFrom) else width
        val parts = listOf(
            Triple(0f, forecastX, curveColor),
            Triple(forecastX, width, nowColor),
        )
        for ((partLeft, partRight, partColor) in parts) {
            canvas.save()
            canvas.clipRect(partLeft, 0f, partRight, height)
            paint.style = Paint.Style.FILL
            paint.color = partColor
            paint.alpha = 77
            canvas.drawPath(area, paint)
            paint.style = Paint.Style.STROKE
            paint.alpha = 255
            paint.strokeWidth = 2f * density
            canvas.drawPath(line, paint)
            canvas.restore()
        }

        val centre = xOf(nowMillis)
        val nowLine = Path()
        nowLine.moveTo(centre, 0f)
        nowLine.lineTo(centre, plotBottom)
        paint.color = nowColor
        paint.strokeWidth = 1.5f * density
        paint.pathEffect = DashPathEffect(floatArrayOf(6f * density, 4f * density), 0f)
        canvas.drawPath(nowLine, paint)
        paint.pathEffect = null

        val nowLevel = curve.levelAt(nowMillis)
        paint.style = Paint.Style.FILL
        canvas.drawCircle(centre, yOf(nowLevel), 4f * density, paint)

        // The next injection the schedules ask for: a ringed dot on the curve,
        // where the forecast begins.
        if (forecastFrom <= to) {
            val nextX = xOf(forecastFrom)
            val nextY = yOf(curve.levelAt(forecastFrom))
            canvas.drawCircle(nextX, nextY, 3.5f * density, paint)
            paint.style = Paint.Style.STROKE
            paint.strokeWidth = 1.5f * density
            canvas.drawCircle(nextX, nextY, 7f * density, paint)
            paint.style = Paint.Style.FILL
            paint.color = nowColor
        }

        val label = curve.label(nowLevel)
        val labelGap = 6f * density
        paint.textSize = labelSize
        paint.isFakeBoldText = true
        val labelWidth = paint.measureText(label)
        val fitsOnTheRight = centre + labelGap + labelWidth <= width
        val labelX = if (fitsOnTheRight) centre + labelGap else centre - labelGap - labelWidth
        canvas.drawText(label, labelX.coerceAtLeast(0f), labelSize, paint)

        return bitmap
    }

    private fun localizedContext(context: Context, localeTag: String): Context {
        val locale = Locale.forLanguageTag(localeTag)
        val config = android.content.res.Configuration(context.resources.configuration)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            config.setLocale(locale)
        } else {
            @Suppress("DEPRECATION")
            config.locale = locale
        }
        return context.createConfigurationContext(config)
    }
}
