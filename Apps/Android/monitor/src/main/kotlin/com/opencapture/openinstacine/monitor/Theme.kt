package com.opencapture.openinstacine.monitor

import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.Density
import com.opencapture.monitorui.MonitorAppTheme

/** OpenCine's shared operator colours, design tokens and type under this app's names. */
typealias BrandColors = com.opencapture.monitorui.MonitorBrandColors
typealias LiveDesign = com.opencapture.monitorui.MonitorDesign
typealias LiveType = com.opencapture.monitorui.MonitorType

object OpcFonts {
    val sora = com.opencapture.monitorui.MonitorTypography.fontFamily
    val plex =
        FontFamily(
            Font(R.font.ibm_plex_sans_regular, FontWeight.Normal),
            Font(R.font.ibm_plex_sans_medium, FontWeight.Medium),
            Font(R.font.ibm_plex_sans_semibold, FontWeight.SemiBold),
            Font(R.font.ibm_plex_sans_bold, FontWeight.Bold),
        )
    val mono = sora
}

@Composable
fun OpenInstaCineTheme(content: @Composable () -> Unit) {
    val config = LocalConfiguration.current
    val base = LocalDensity.current
    val minSide = minOf(config.screenWidthDp, config.screenHeightDp)
    val maxSide = maxOf(config.screenWidthDp, config.screenHeightDp)
    val scale = if (minSide < 360 || maxSide < 540) {
        minOf(minSide / 390f, maxSide / 580f).coerceIn(0.56f, 0.84f)
    } else {
        1f
    }
    val effective = if (scale < 1f) {
        Density(
            density = base.density * scale,
            fontScale = (base.fontScale * 0.94f).coerceAtLeast(0.85f),
        )
    } else {
        base
    }
    CompositionLocalProvider(LocalDensity provides effective) {
        MonitorAppTheme(content)
    }
}
