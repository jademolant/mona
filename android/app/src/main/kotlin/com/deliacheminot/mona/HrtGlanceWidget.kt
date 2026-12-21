package com.deliacheminot.mona

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.DashPathEffect
import android.graphics.Paint
import android.graphics.Path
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
import java.util.Locale

private const val PADDING_DP = 12f
private const val LABEL_TEXT_SP = 12f

// The chart shows this long before and after now.
private const val HALF_WINDOW_MILLIS = 7L * 24L * 60L * 60L * 1000L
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

        GlanceTheme {
            val curveColor = GlanceTheme.colors.primary.getColor(context).toArgb()
            val nowColor = GlanceTheme.colors.tertiary.getColor(context).toArgb()

            Box(
                modifier = GlanceModifier
                    .fillMaxSize()
                    .background(GlanceTheme.colors.widgetBackground)
                    .appWidgetBackgroundRadius()
                    .padding(PADDING_DP.dp)
                    .clickable(onClick = actionStartActivity<MainActivity>(context)),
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
                    val nowMillis = System.currentTimeMillis()
                    val chart = drawChart(
                        context = context,
                        curve = curve,
                        widthDp = size.width.value - PADDING_DP * 2f,
                        heightDp = size.height.value - PADDING_DP * 2f,
                        curveColor = curveColor,
                        nowColor = nowColor,
                        nowMillis = nowMillis,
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
     * a dot on the curve and the level written next to them.
     */
    private fun drawChart(
        context: Context,
        curve: LevelCurve,
        widthDp: Float,
        heightDp: Float,
        curveColor: Int,
        nowColor: Int,
        nowMillis: Long,
    ): Bitmap {
        val metrics = context.resources.displayMetrics
        val density = metrics.density
        val widthPx = (widthDp * density).toInt().coerceAtLeast(1)
        val heightPx = (heightDp * density).toInt().coerceAtLeast(1)
        val width = widthPx.toFloat()
        val height = heightPx.toFloat()
        val labelSize =
            TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, LABEL_TEXT_SP, metrics)

        val bitmap = Bitmap.createBitmap(widthPx, heightPx, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)

        val from = nowMillis - HALF_WINDOW_MILLIS
        val samples = List(SAMPLES + 1) { index ->
            curve.levelAt(from + 2L * HALF_WINDOW_MILLIS * index.toLong() / SAMPLES.toLong())
        }
        val highest = (samples.maxOrNull() ?: 0.0).coerceAtLeast(1.0)

        // The label is written above the highest level.
        val top = labelSize * 1.6f
        val stroke = 2f * density
        val bottom = height - stroke
        fun x(index: Int): Float = width * index.toFloat() / SAMPLES.toFloat()
        fun y(level: Double): Float = bottom - (level / highest).toFloat() * (bottom - top)

        val line = Path()
        line.moveTo(x(0), y(samples[0]))
        for (index in 1..SAMPLES) {
            line.lineTo(x(index), y(samples[index]))
        }
        val area = Path(line)
        area.lineTo(width, height)
        area.lineTo(0f, height)
        area.close()

        val paint = Paint(Paint.ANTI_ALIAS_FLAG)
        paint.style = Paint.Style.FILL
        paint.color = curveColor
        paint.alpha = 77
        canvas.drawPath(area, paint)

        paint.style = Paint.Style.STROKE
        paint.alpha = 255
        paint.strokeWidth = stroke
        canvas.drawPath(line, paint)

        val centre = width / 2f
        val nowLine = Path()
        nowLine.moveTo(centre, 0f)
        nowLine.lineTo(centre, height)
        paint.color = nowColor
        paint.strokeWidth = 1.5f * density
        paint.pathEffect = DashPathEffect(floatArrayOf(6f * density, 4f * density), 0f)
        canvas.drawPath(nowLine, paint)
        paint.pathEffect = null

        val nowLevel = curve.levelAt(nowMillis)
        paint.style = Paint.Style.FILL
        canvas.drawCircle(centre, y(nowLevel), 4f * density, paint)

        val label = curve.label(nowLevel)
        val gap = 6f * density
        paint.textSize = labelSize
        paint.isFakeBoldText = true
        val labelWidth = paint.measureText(label)
        val fitsOnTheRight = centre + gap + labelWidth <= width
        val labelX = if (fitsOnTheRight) centre + gap else centre - gap - labelWidth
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
