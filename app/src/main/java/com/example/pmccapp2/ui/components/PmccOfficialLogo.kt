package com.example.pmccapp2.ui.components

import android.graphics.Paint
import android.graphics.Typeface
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.nativeCanvas
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.pmccapp2.ui.theme.BrightCyan
import com.example.pmccapp2.ui.theme.DeepBlue
import com.example.pmccapp2.ui.theme.FlameOrange
import com.example.pmccapp2.ui.theme.FlameRed
import com.example.pmccapp2.ui.theme.GoldenYellow
import com.example.pmccapp2.ui.theme.MidnightNavy
import com.example.pmccapp2.ui.theme.PmccTheme
import com.example.pmccapp2.ui.theme.PureWhite
import com.example.pmccapp2.ui.theme.RoyalBlue

/**
 * PMCC 4th Watch Official Church Logo Composable.
 * Features:
 * 1. Royal Blue Gradient PMCC lettering
 * 2. ISAIAH 45:6 badge
 * 3. Open Bible with gold edges
 * 4. Blue Globe with Gold Continents
 * 5. White Dove with olive branch
 * 6. Holy Spirit Flames in Flame Red, Flame Orange, and Gold
 */
@Composable
fun PmccOfficialLogo(
    modifier: Modifier = Modifier,
    showBackgroundAura: Boolean = true,
    showIntegratedText: Boolean = false,
) {
    Column(
        modifier = modifier,
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.Center
    ) {
        Box(
            modifier = Modifier
                .fillMaxWidth()
                .aspectRatio(1f),
            contentAlignment = Alignment.Center
        ) {
            Canvas(modifier = Modifier.fillMaxSize()) {
                val width = size.width
                val height = size.height
                val centerX = width / 2f
                val centerY = height / 2f

                // Background Radiant Aura
                if (showBackgroundAura) {
                    drawCircle(
                        brush = Brush.radialGradient(
                            colors = listOf(
                                GoldenYellow.copy(alpha = 0.30f),
                                BrightCyan.copy(alpha = 0.15f),
                                Color.Transparent
                            ),
                            center = Offset(centerX, centerY),
                            radius = width * 0.48f
                        ),
                        radius = width * 0.48f,
                        center = Offset(centerX, centerY)
                    )
                }

                // ==========================================
                // 1. HOLY SPIRIT FLAMES (Red, Orange, Gold)
                // ==========================================
                drawHolySpiritFlames(centerX, centerY, width)

                // ==========================================
                // 2. BLUE GLOBE WITH GOLD CONTINENTS
                // ==========================================
                drawBlueGlobeWithGoldContinents(centerX, centerY, width)

                // ==========================================
                // 3. WHITE DOVE WITH OLIVE BRANCH
                // ==========================================
                drawWhiteDoveWithOliveBranch(centerX, centerY, width)

                // ==========================================
                // 4. OPEN BIBLE WITH GOLD EDGES
                // ==========================================
                drawOpenBibleWithGoldEdges(centerX, centerY, width)

                // ==========================================
                // 5. ISAIAH 45:6 BADGE
                // ==========================================
                drawIsaiah456Badge(centerX, centerY, width)
            }
        }

        // ==========================================
        // 6. ROYAL BLUE GRADIENT PMCC LETTERING
        // ==========================================
        if (showIntegratedText) {
            Spacer(modifier = Modifier.height(8.dp))
            Text(
                text = "PMCC",
                style = TextStyle(
                    fontFamily = FontFamily.Serif,
                    fontWeight = FontWeight.Black,
                    fontSize = 28.sp,
                    letterSpacing = 3.sp,
                    brush = Brush.verticalGradient(
                        colors = listOf(RoyalBlue, DeepBlue)
                    )
                )
            )
            Text(
                text = "4th WATCH",
                style = TextStyle(
                    fontFamily = FontFamily.SansSerif,
                    fontWeight = FontWeight.ExtraBold,
                    fontSize = 14.sp,
                    color = GoldenYellow,
                    letterSpacing = 2.sp
                )
            )
        }
    }
}

/**
 * Holy Spirit Flames in Flame Red, Flame Orange, and Gold
 */
private fun DrawScope.drawHolySpiritFlames(centerX: Float, centerY: Float, totalWidth: Float) {
    val flameScale = totalWidth / 300f
    val flameBaseY = centerY - (10f * flameScale)

    // Outer Red Flame
    val outerFlamePath = Path().apply {
        moveTo(centerX, flameBaseY - (115f * flameScale))
        cubicTo(
            centerX + (35f * flameScale), flameBaseY - (85f * flameScale),
            centerX + (55f * flameScale), flameBaseY - (40f * flameScale),
            centerX + (45f * flameScale), flameBaseY
        )
        cubicTo(
            centerX + (35f * flameScale), flameBaseY + (25f * flameScale),
            centerX - (35f * flameScale), flameBaseY + (25f * flameScale),
            centerX - (45f * flameScale), flameBaseY
        )
        cubicTo(
            centerX - (55f * flameScale), flameBaseY - (40f * flameScale),
            centerX - (35f * flameScale), flameBaseY - (85f * flameScale),
            centerX, flameBaseY - (115f * flameScale)
        )
        close()
    }
    drawPath(
        path = outerFlamePath,
        brush = Brush.verticalGradient(
            colors = listOf(FlameRed, FlameOrange),
            startY = flameBaseY - (115f * flameScale),
            endY = flameBaseY
        )
    )

    // Middle Orange Flame
    val midFlamePath = Path().apply {
        moveTo(centerX, flameBaseY - (100f * flameScale))
        cubicTo(
            centerX + (25f * flameScale), flameBaseY - (70f * flameScale),
            centerX + (38f * flameScale), flameBaseY - (30f * flameScale),
            centerX + (30f * flameScale), flameBaseY - (5f * flameScale)
        )
        cubicTo(
            centerX + (20f * flameScale), flameBaseY + (15f * flameScale),
            centerX - (20f * flameScale), flameBaseY + (15f * flameScale),
            centerX - (30f * flameScale), flameBaseY - (5f * flameScale)
        )
        cubicTo(
            centerX - (38f * flameScale), flameBaseY - (30f * flameScale),
            centerX - (25f * flameScale), flameBaseY - (70f * flameScale),
            centerX, flameBaseY - (100f * flameScale)
        )
        close()
    }
    drawPath(
        path = midFlamePath,
        brush = Brush.verticalGradient(
            colors = listOf(FlameOrange, GoldenYellow),
            startY = flameBaseY - (100f * flameScale),
            endY = flameBaseY
        )
    )

    // Inner Gold Flame Core
    val innerFlamePath = Path().apply {
        moveTo(centerX, flameBaseY - (80f * flameScale))
        cubicTo(
            centerX + (15f * flameScale), flameBaseY - (55f * flameScale),
            centerX + (22f * flameScale), flameBaseY - (25f * flameScale),
            centerX + (15f * flameScale), flameBaseY - (10f * flameScale)
        )
        cubicTo(
            centerX + (8f * flameScale), flameBaseY + (5f * flameScale),
            centerX - (8f * flameScale), flameBaseY + (5f * flameScale),
            centerX - (15f * flameScale), flameBaseY - (10f * flameScale)
        )
        cubicTo(
            centerX - (22f * flameScale), flameBaseY - (25f * flameScale),
            centerX - (15f * flameScale), flameBaseY - (55f * flameScale),
            centerX, flameBaseY - (80f * flameScale)
        )
        close()
    }
    drawPath(
        path = innerFlamePath,
        brush = Brush.verticalGradient(
            colors = listOf(GoldenYellow, PureWhite),
            startY = flameBaseY - (80f * flameScale),
            endY = flameBaseY
        )
    )

    // Left Wing Flame Tongue
    val leftFlamePath = Path().apply {
        moveTo(centerX - (25f * flameScale), flameBaseY - (40f * flameScale))
        cubicTo(
            centerX - (50f * flameScale), flameBaseY - (65f * flameScale),
            centerX - (70f * flameScale), flameBaseY - (45f * flameScale),
            centerX - (60f * flameScale), flameBaseY - (20f * flameScale)
        )
        cubicTo(
            centerX - (50f * flameScale), flameBaseY - (5f * flameScale),
            centerX - (35f * flameScale), flameBaseY - (20f * flameScale),
            centerX - (25f * flameScale), flameBaseY - (40f * flameScale)
        )
        close()
    }
    drawPath(
        path = leftFlamePath,
        brush = Brush.linearGradient(
            colors = listOf(FlameRed, FlameOrange, GoldenYellow),
            start = Offset(centerX - (60f * flameScale), flameBaseY - (60f * flameScale)),
            end = Offset(centerX - (25f * flameScale), flameBaseY - (20f * flameScale))
        )
    )

    // Right Wing Flame Tongue
    val rightFlamePath = Path().apply {
        moveTo(centerX + (25f * flameScale), flameBaseY - (40f * flameScale))
        cubicTo(
            centerX + (50f * flameScale), flameBaseY - (65f * flameScale),
            centerX + (70f * flameScale), flameBaseY - (45f * flameScale),
            centerX + (60f * flameScale), flameBaseY - (20f * flameScale)
        )
        cubicTo(
            centerX + (50f * flameScale), flameBaseY - (5f * flameScale),
            centerX + (35f * flameScale), flameBaseY - (20f * flameScale),
            centerX + (25f * flameScale), flameBaseY - (40f * flameScale)
        )
        close()
    }
    drawPath(
        path = rightFlamePath,
        brush = Brush.linearGradient(
            colors = listOf(FlameRed, FlameOrange, GoldenYellow),
            start = Offset(centerX + (60f * flameScale), flameBaseY - (60f * flameScale)),
            end = Offset(centerX + (25f * flameScale), flameBaseY - (20f * flameScale))
        )
    )
}

/**
 * Blue Globe with Gold Continents & Lat/Long grid
 */
private fun DrawScope.drawBlueGlobeWithGoldContinents(centerX: Float, centerY: Float, totalWidth: Float) {
    val scale = totalWidth / 300f
    val globeRadius = 65f * scale
    val globeCenterY = centerY + (5f * scale)

    // Globe Base (Royal Blue Gradient)
    drawCircle(
        brush = Brush.radialGradient(
            colors = listOf(BrightCyan, RoyalBlue, DeepBlue),
            center = Offset(centerX - (15f * scale), globeCenterY - (15f * scale)),
            radius = globeRadius * 1.2f
        ),
        radius = globeRadius,
        center = Offset(centerX, globeCenterY)
    )

    // Gold Outer Rim Ring
    drawCircle(
        color = GoldenYellow,
        radius = globeRadius,
        center = Offset(centerX, globeCenterY),
        style = Stroke(width = 3f * scale)
    )

    // Latitude & Longitude Grid Lines (Gold Subtle)
    val gridColor = GoldenYellow.copy(alpha = 0.45f)
    val strokeWidth = 1.2f * scale

    // Equator & Latitude lines
    drawLine(
        color = gridColor,
        start = Offset((centerX - globeRadius) + (4f * scale), globeCenterY),
        end = Offset((centerX + globeRadius) - (4f * scale), globeCenterY),
        strokeWidth = strokeWidth
    )
    drawArc(
        color = gridColor,
        startAngle = 190f,
        sweepAngle = 160f,
        useCenter = false,
        topLeft = Offset((centerX - globeRadius) + (8f * scale), globeCenterY - (35f * scale)),
        size = Size((globeRadius - (8f * scale)) * 2f, 70f * scale),
        style = Stroke(width = strokeWidth)
    )
    drawArc(
        color = gridColor,
        startAngle = 10f,
        sweepAngle = 160f,
        useCenter = false,
        topLeft = Offset((centerX - globeRadius) + (8f * scale), globeCenterY - (35f * scale)),
        size = Size((globeRadius - (8f * scale)) * 2f, 70f * scale),
        style = Stroke(width = strokeWidth)
    )

    // Longitude Meridians
    drawArc(
        color = gridColor,
        startAngle = 100f,
        sweepAngle = 160f,
        useCenter = false,
        topLeft = Offset(centerX - (32f * scale), (globeCenterY - globeRadius) + (4f * scale)),
        size = Size(64f * scale, (globeRadius - (4f * scale)) * 2f),
        style = Stroke(width = strokeWidth)
    )
    drawArc(
        color = gridColor,
        startAngle = -80f,
        sweepAngle = 160f,
        useCenter = false,
        topLeft = Offset(centerX - (32f * scale), (globeCenterY - globeRadius) + (4f * scale)),
        size = Size(64f * scale, (globeRadius - (4f * scale)) * 2f),
        style = Stroke(width = strokeWidth)
    )

    // GOLD CONTINENTS (Stylized Landmass Shapes)
    val continentBrush = Brush.linearGradient(
        colors = listOf(GoldenYellow, Color(0xFFFFD700), Color(0xFFE5A900))
    )

    // Americas (West side)
    val americasPath = Path().apply {
        moveTo(centerX - (42f * scale), globeCenterY - (32f * scale))
        cubicTo(
            centerX - (28f * scale), globeCenterY - (40f * scale),
            centerX - (20f * scale), globeCenterY - (22f * scale),
            centerX - (26f * scale), globeCenterY - (12f * scale)
        )
        cubicTo(
            centerX - (32f * scale), globeCenterY - (5f * scale),
            centerX - (22f * scale), globeCenterY + (18f * scale),
            centerX - (30f * scale), globeCenterY + (38f * scale)
        )
        cubicTo(
            centerX - (40f * scale), globeCenterY + (42f * scale),
            centerX - (52f * scale), globeCenterY + (20f * scale),
            centerX - (48f * scale), globeCenterY - (10f * scale)
        )
        close()
    }
    drawPath(path = americasPath, brush = continentBrush)

    // Eurasia & Africa (East/Center side)
    val eurasiaAfricaPath = Path().apply {
        moveTo(centerX - (5f * scale), globeCenterY - (42f * scale))
        cubicTo(
            centerX + (25f * scale), globeCenterY - (48f * scale),
            centerX + (48f * scale), globeCenterY - (28f * scale),
            centerX + (38f * scale), globeCenterY - (10f * scale)
        )
        cubicTo(
            centerX + (45f * scale), globeCenterY + (5f * scale),
            centerX + (28f * scale), globeCenterY + (25f * scale),
            centerX + (12f * scale), globeCenterY + (35f * scale)
        )
        cubicTo(
            centerX - (2f * scale), globeCenterY + (20f * scale),
            centerX + (8f * scale), globeCenterY + (2f * scale),
            centerX - (2f * scale), globeCenterY - (15f * scale)
        )
        cubicTo(
            centerX - (10f * scale), globeCenterY - (25f * scale),
            centerX - (12f * scale), globeCenterY - (35f * scale),
            centerX - (5f * scale), globeCenterY - (42f * scale)
        )
        close()
    }
    drawPath(path = eurasiaAfricaPath, brush = continentBrush)

    // Australia
    drawCircle(
        brush = continentBrush,
        radius = 7f * scale,
        center = Offset(centerX + (36f * scale), globeCenterY + (24f * scale))
    )
}

/**
 * White Dove with Olive Branch
 */
private fun DrawScope.drawWhiteDoveWithOliveBranch(centerX: Float, centerY: Float, totalWidth: Float) {
    val scale = totalWidth / 300f
    val doveY = centerY - (42f * scale)

    // Soft Shadow under Dove
    val shadowPath = Path().apply {
        addOval(
            Rect(
                centerX - (35f * scale),
                doveY + (12f * scale),
                centerX + (35f * scale),
                doveY + (22f * scale)
            )
        )
    }
    drawPath(
        path = shadowPath,
        color = DeepBlue.copy(alpha = 0.35f)
    )

    // Pure White Dove Body & Wings Path
    val dovePath = Path().apply {
        // Head
        moveTo(centerX - (6f * scale), doveY - (14f * scale))
        // Left Wing spread
        cubicTo(
            centerX - (18f * scale), doveY - (28f * scale),
            centerX - (45f * scale), doveY - (25f * scale),
            centerX - (40f * scale), doveY - (6f * scale)
        )
        cubicTo(
            centerX - (32f * scale), doveY - (2f * scale),
            centerX - (18f * scale), doveY - (4f * scale),
            centerX - (10f * scale), doveY + (2f * scale)
        )
        // Tail feathers
        cubicTo(
            centerX - (14f * scale), doveY + (16f * scale),
            centerX - (8f * scale), doveY + (24f * scale),
            centerX, doveY + (22f * scale)
        )
        cubicTo(
            centerX + (8f * scale), doveY + (24f * scale),
            centerX + (14f * scale), doveY + (16f * scale),
            centerX + (10f * scale), doveY + (2f * scale)
        )
        // Right Wing spread
        cubicTo(
            centerX + (18f * scale), doveY - (4f * scale),
            centerX + (32f * scale), doveY - (2f * scale),
            centerX + (40f * scale), doveY - (6f * scale)
        )
        cubicTo(
            centerX + (45f * scale), doveY - (25f * scale),
            centerX + (18f * scale), doveY - (28f * scale),
            centerX + (6f * scale), doveY - (14f * scale)
        )
        // Head top curve
        cubicTo(
            centerX + (4f * scale), doveY - (20f * scale),
            centerX - (4f * scale), doveY - (20f * scale),
            centerX - (6f * scale), doveY - (14f * scale)
        )
        close()
    }

    // Draw White Dove with gentle gradient
    drawPath(
        path = dovePath,
        brush = Brush.verticalGradient(
            colors = listOf(PureWhite, Color(0xFFF0F4FF), Color(0xFFE2ECFC)),
            startY = doveY - (28f * scale),
            endY = doveY + (24f * scale)
        )
    )

    // Dove Contour / Wing Feather Lines
    val wingLineBrush = Brush.linearGradient(
        colors = listOf(RoyalBlue.copy(alpha = 0.3f), GoldenYellow.copy(alpha = 0.5f))
    )
    drawPath(
        path = dovePath,
        brush = wingLineBrush,
        style = Stroke(width = 1.5f * scale)
    )

    // Beak
    val beakPath = Path().apply {
        moveTo(centerX - (2f * scale), doveY - (16f * scale))
        lineTo(centerX - (9f * scale), doveY - (14f * scale))
        lineTo(centerX - (3f * scale), doveY - (11f * scale))
        close()
    }
    drawPath(path = beakPath, color = GoldenYellow)

    // OLIVE BRANCH (Green stem & leaves held in beak)
    val stemPath = Path().apply {
        moveTo(centerX - (8f * scale), doveY - (14f * scale))
        cubicTo(
            centerX - (16f * scale), doveY - (18f * scale),
            centerX - (22f * scale), doveY - (12f * scale),
            centerX - (28f * scale), doveY - (16f * scale)
        )
    }
    drawPath(
        path = stemPath,
        color = Color(0xFF15803D),
        style = Stroke(width = 2f * scale, cap = StrokeCap.Round)
    )

    // Olive Leaves (Emerald Green & Gold accents)
    val leafColor = Color(0xFF16A34A)
    drawOval(
        color = leafColor,
        topLeft = Offset(centerX - (18f * scale), doveY - (22f * scale)),
        size = Size(7f * scale, 4f * scale)
    )
    drawOval(
        color = GoldenYellow,
        topLeft = Offset(centerX - (22f * scale), doveY - (12f * scale)),
        size = Size(6f * scale, 3.5f * scale)
    )
    drawOval(
        color = leafColor,
        topLeft = Offset(centerX - (28f * scale), doveY - (19f * scale)),
        size = Size(7f * scale, 4f * scale)
    )
}

/**
 * Open Bible with Gold Edges & Ribbon Marker
 */
private fun DrawScope.drawOpenBibleWithGoldEdges(centerX: Float, centerY: Float, totalWidth: Float) {
    val scale = totalWidth / 300f
    val bibleY = centerY + (28f * scale)

    val bibleWidth = 110f * scale
    val bibleHeight = 46f * scale

    // Golden Cover Base/Edges (3D depth layer)
    val goldCoverPath = Path().apply {
        moveTo(centerX - (bibleWidth / 2f) - (3f * scale), bibleY + (3f * scale))
        cubicTo(
            centerX - (bibleWidth / 4f), bibleY - (4f * scale),
            centerX, bibleY + (4f * scale),
            centerX, bibleY + (4f * scale)
        )
        cubicTo(
            centerX, bibleY + (4f * scale),
            centerX + (bibleWidth / 4f), bibleY - (4f * scale),
            centerX + (bibleWidth / 2f) + (3f * scale), bibleY + (3f * scale)
        )
        lineTo(centerX + (bibleWidth / 2f) + (3f * scale), bibleY + bibleHeight + (4f * scale))
        cubicTo(
            centerX + (bibleWidth / 4f), bibleY + bibleHeight - (3f * scale),
            centerX, bibleY + bibleHeight + (5f * scale),
            centerX, bibleY + bibleHeight + (5f * scale)
        )
        cubicTo(
            centerX, bibleY + bibleHeight + (5f * scale),
            centerX - (bibleWidth / 4f), bibleY + bibleHeight - (3f * scale),
            centerX - (bibleWidth / 2f) - (3f * scale), bibleY + bibleHeight + (4f * scale)
        )
        close()
    }
    drawPath(
        path = goldCoverPath,
        brush = Brush.linearGradient(
            colors = listOf(GoldenYellow, Color(0xFFFFD700), Color(0xFFD4AF37))
        )
    )

    // Left Page Spread (White with Subtle Gradient)
    val leftPagePath = Path().apply {
        moveTo(centerX, bibleY + (2f * scale))
        cubicTo(
            centerX - (bibleWidth / 4f), bibleY - (6f * scale),
            centerX - (bibleWidth / 2f) + (4f * scale), bibleY - (1f * scale),
            centerX - (bibleWidth / 2f), bibleY
        )
        lineTo(centerX - (bibleWidth / 2f), bibleY + bibleHeight)
        cubicTo(
            centerX - (bibleWidth / 2f) + (4f * scale), bibleY + bibleHeight - (1f * scale),
            centerX - (bibleWidth / 4f), bibleY + bibleHeight - (6f * scale),
            centerX, bibleY + bibleHeight + (2f * scale)
        )
        close()
    }
    drawPath(
        path = leftPagePath,
        brush = Brush.horizontalGradient(
            colors = listOf(Color(0xFFEAF0F8), PureWhite)
        )
    )

    // Right Page Spread (White with Subtle Gradient)
    val rightPagePath = Path().apply {
        moveTo(centerX, bibleY + (2f * scale))
        cubicTo(
            centerX + (bibleWidth / 4f), bibleY - (6f * scale),
            centerX + (bibleWidth / 2f) - (4f * scale), bibleY - (1f * scale),
            centerX + (bibleWidth / 2f), bibleY
        )
        lineTo(centerX + (bibleWidth / 2f), bibleY + bibleHeight)
        cubicTo(
            centerX + (bibleWidth / 2f) - (4f * scale), bibleY + bibleHeight - (1f * scale),
            centerX + (bibleWidth / 4f), bibleY + bibleHeight - (6f * scale),
            centerX, bibleY + bibleHeight + (2f * scale)
        )
        close()
    }
    drawPath(
        path = rightPagePath,
        brush = Brush.horizontalGradient(
            colors = listOf(PureWhite, Color(0xFFEAF0F8))
        )
    )

    // GOLD EDGES TRIMMING (Top & Sides of Pages)
    drawPath(
        path = leftPagePath,
        color = GoldenYellow,
        style = Stroke(width = 2.5f * scale)
    )
    drawPath(
        path = rightPagePath,
        color = GoldenYellow,
        style = Stroke(width = 2.5f * scale)
    )

    // Center Binding Shadow / Fold
    drawLine(
        color = DeepBlue.copy(alpha = 0.5f),
        start = Offset(centerX, bibleY + (2f * scale)),
        end = Offset(centerX, bibleY + bibleHeight + (2f * scale)),
        strokeWidth = 2.5f * scale
    )

    // Scripture Text Lines Simulation (Subtle Royal Blue lines)
    val textLineColor = RoyalBlue.copy(alpha = 0.25f)
    val lineStroke = 1.2f * scale
    for (i in 1..4) {
        val lineY = bibleY + (8f * scale) + (i * 7f * scale)
        // Left page lines
        drawLine(
            color = textLineColor,
            start = Offset(centerX - (42f * scale), lineY),
            end = Offset(centerX - (8f * scale), lineY),
            strokeWidth = lineStroke
        )
        // Right page lines
        drawLine(
            color = textLineColor,
            start = Offset(centerX + (8f * scale), lineY),
            end = Offset(centerX + (42f * scale), lineY),
            strokeWidth = lineStroke
        )
    }

    // GOLD BOOKMARK RIBBON (Dropping from center fold)
    val ribbonPath = Path().apply {
        moveTo(centerX - (3f * scale), bibleY + (2f * scale))
        lineTo(centerX - (3f * scale), bibleY + bibleHeight + (18f * scale))
        lineTo(centerX, bibleY + bibleHeight + (12f * scale))
        lineTo(centerX + (3f * scale), bibleY + bibleHeight + (18f * scale))
        lineTo(centerX + (3f * scale), bibleY + (2f * scale))
        close()
    }
    drawPath(
        path = ribbonPath,
        brush = Brush.verticalGradient(
            colors = listOf(FlameRed, GoldenYellow)
        )
    )
}

/**
 * ISAIAH 45:6 Ribbon / Badge
 */
private fun DrawScope.drawIsaiah456Badge(centerX: Float, centerY: Float, totalWidth: Float) {
    val scale = totalWidth / 300f
    val badgeY = centerY + (82f * scale)
    val badgeWidth = 140f * scale
    val badgeHeight = 24f * scale

    // Ribbon Background Banner (Gold Gradient)
    val badgePath = Path().apply {
        moveTo(centerX - (badgeWidth / 2f), badgeY)
        lineTo(centerX + (badgeWidth / 2f), badgeY)
        lineTo(centerX + (badgeWidth / 2f) + (6f * scale), badgeY + (badgeHeight / 2f))
        lineTo(centerX + (badgeWidth / 2f), badgeY + badgeHeight)
        lineTo(centerX - (badgeWidth / 2f), badgeY + badgeHeight)
        lineTo(centerX - (badgeWidth / 2f) - (6f * scale), badgeY + (badgeHeight / 2f))
        close()
    }

    // Draw Ribbon Body
    drawPath(
        path = badgePath,
        brush = Brush.horizontalGradient(
            colors = listOf(
                GoldenYellow,
                Color(0xFFFFEA79),
                GoldenYellow,
                Color(0xFFD4AF37)
            )
        )
    )

    // Deep Blue Border Around Badge
    drawPath(
        path = badgePath,
        color = DeepBlue,
        style = Stroke(width = 2f * scale)
    )

    // Side Ribbon Tails (Left & Right)
    val leftTail = Path().apply {
        moveTo(centerX - (badgeWidth / 2f) - (5f * scale), badgeY + (4f * scale))
        lineTo(centerX - (badgeWidth / 2f) - (20f * scale), badgeY - (2f * scale))
        lineTo(centerX - (badgeWidth / 2f) - (14f * scale), badgeY + (badgeHeight / 2f) + (2f * scale))
        lineTo(centerX - (badgeWidth / 2f) - (20f * scale), badgeY + badgeHeight + (4f * scale))
        lineTo(centerX - (badgeWidth / 2f) - (5f * scale), badgeY + badgeHeight - (2f * scale))
        close()
    }
    drawPath(path = leftTail, color = GoldenYellow)
    drawPath(path = leftTail, color = DeepBlue, style = Stroke(width = 1.5f * scale))

    val rightTail = Path().apply {
        moveTo(centerX + (badgeWidth / 2f) + (5f * scale), badgeY + (4f * scale))
        lineTo(centerX + (badgeWidth / 2f) + (20f * scale), badgeY - (2f * scale))
        lineTo(centerX + (badgeWidth / 2f) + (14f * scale), badgeY + (badgeHeight / 2f) + (2f * scale))
        lineTo(centerX + (badgeWidth / 2f) + (20f * scale), badgeY + badgeHeight + (4f * scale))
        lineTo(centerX + (badgeWidth / 2f) + (5f * scale), badgeY + badgeHeight - (2f * scale))
        close()
    }
    drawPath(path = rightTail, color = GoldenYellow)
    drawPath(path = rightTail, color = DeepBlue, style = Stroke(width = 1.5f * scale))

    // ISAIAH 45:6 Crisp Text rendered on ribbon
    val textPaint = Paint().apply {
        color = DeepBlue.toArgb()
        textSize = 12.5f * scale
        isAntiAlias = true
        typeface = Typeface.create(Typeface.DEFAULT, Typeface.BOLD)
        textAlign = Paint.Align.CENTER
    }
    drawContext.canvas.nativeCanvas.drawText(
        "ISAIAH 45:6",
        centerX,
        badgeY + (16.5f * scale),
        textPaint
    )
}

/**
 * Complete Official PMCC 4th Watch Header Badge with Royal Blue Gradient PMCC Lettering,
 * ISAIAH 45:6 Badge, Dove, Globe, Bible, and Holy Spirit Flames.
 */
@Composable
fun PmccOfficialChurchHeader(
    modifier: Modifier = Modifier
) {
    Card(
        modifier = modifier.fillMaxWidth(),
        shape = RoundedCornerShape(24.dp),
        colors = CardDefaults.cardColors(
            containerColor = DeepBlue
        ),
        elevation = CardDefaults.cardElevation(defaultElevation = 8.dp)
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .padding(20.dp),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.Center
            ) {
                // Official Vector Logo Icon
                PmccOfficialLogo(
                    modifier = Modifier.size(110.dp),
                    showBackgroundAura = true
                )

                Spacer(modifier = Modifier.width(16.dp))

                Column(
                    modifier = Modifier.weight(1f)
                ) {
                    // ROYAL BLUE GRADIENT PMCC LETTERING
                    Text(
                        text = "PMCC",
                        style = TextStyle(
                            fontFamily = FontFamily.Serif,
                            fontWeight = FontWeight.ExtraBold,
                            fontSize = 32.sp,
                            letterSpacing = 2.sp,
                            brush = Brush.linearGradient(
                                colors = listOf(PureWhite, GoldenYellow, BrightCyan)
                            )
                        )
                    )

                    Text(
                        text = "4th WATCH",
                        style = TextStyle(
                            fontFamily = FontFamily.SansSerif,
                            fontWeight = FontWeight.Bold,
                            fontSize = 18.sp,
                            color = GoldenYellow,
                            letterSpacing = 1.5.sp
                        )
                    )

                    Spacer(modifier = Modifier.height(4.dp))

                    Text(
                        text = "Pentecostal Missionary Church of Christ",
                        style = MaterialTheme.typography.bodySmall.copy(
                            color = PureWhite.copy(alpha = 0.9f),
                            fontWeight = FontWeight.Medium
                        )
                    )

                    Spacer(modifier = Modifier.height(8.dp))

                    // ISAIAH 45:6 Sub-badge
                    Surface(
                        shape = RoundedCornerShape(12.dp),
                        color = GoldenYellow
                    ) {
                        Text(
                            text = "ISAIAH 45:6",
                            modifier = Modifier.padding(horizontal = 10.dp, vertical = 3.dp),
                            style = TextStyle(
                                fontWeight = FontWeight.Bold,
                                fontSize = 11.sp,
                                color = MidnightNavy,
                                letterSpacing = 1.sp
                            )
                        )
                    }
                }
            }
        }
    }
}

/**
 * Preview Composables for PMCC Official Logo
 */
@Preview(showBackground = true, backgroundColor = 0xFF042A85)
@Composable
fun PmccOfficialLogoDarkPreview() {
    PmccTheme {
        Box(
            modifier = Modifier
                .size(280.dp)
                .padding(16.dp),
            contentAlignment = Alignment.Center
        ) {
            PmccOfficialLogo(modifier = Modifier.fillMaxSize())
        }
    }
}

@Preview(showBackground = true, backgroundColor = 0xFF042A85)
@Composable
fun PmccOfficialLogoWithTextPreview() {
    PmccTheme {
        Box(
            modifier = Modifier
                .size(280.dp)
                .padding(16.dp),
            contentAlignment = Alignment.Center
        ) {
            PmccOfficialLogo(
                modifier = Modifier.fillMaxSize(),
                showIntegratedText = true
            )
        }
    }
}

@Preview(showBackground = true, backgroundColor = 0xFFFFFFFF)
@Composable
fun PmccOfficialLogoHeaderPreview() {
    PmccTheme {
        Box(modifier = Modifier.padding(16.dp)) {
            PmccOfficialChurchHeader()
        }
    }
}
