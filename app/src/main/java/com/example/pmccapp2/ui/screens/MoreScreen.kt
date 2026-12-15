package com.example.pmccapp2.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.ArrowForwardIos
import androidx.compose.material.icons.rounded.CalendarMonth
import androidx.compose.material.icons.rounded.CardGiftcard
import androidx.compose.material.icons.rounded.Info
import androidx.compose.material.icons.rounded.LocationOn
import androidx.compose.material.icons.rounded.Notifications
import androidx.compose.material.icons.rounded.Settings
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import com.example.pmccapp2.ui.theme.BrightCyan
import com.example.pmccapp2.ui.theme.DeepBlue
import com.example.pmccapp2.ui.theme.FlameOrange
import com.example.pmccapp2.ui.theme.GoldenYellow
import com.example.pmccapp2.ui.theme.PmccTheme
import com.example.pmccapp2.ui.theme.PureWhite
import com.example.pmccapp2.ui.theme.RoyalBlue

@Composable
fun MoreScreen() {
    val scrollState = rememberScrollState()

    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(MaterialTheme.colorScheme.background)
            .verticalScroll(scrollState)
            .padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) {
        // App Identity Header
        Card(
            modifier = Modifier.fillMaxWidth(),
            shape = RoundedCornerShape(20.dp),
            colors = CardDefaults.cardColors(containerColor = DeepBlue),
            elevation = CardDefaults.cardElevation(defaultElevation = 4.dp)
        ) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(20.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Box(
                    modifier = Modifier
                        .size(56.dp)
                        .clip(CircleShape)
                        .background(GoldenYellow),
                    contentAlignment = Alignment.Center
                ) {
                    Text(
                        text = "PMCC",
                        style = MaterialTheme.typography.titleMedium.copy(
                            color = DeepBlue,
                            fontWeight = FontWeight.Bold
                        )
                    )
                }

                Spacer(modifier = Modifier.width(16.dp))

                Column {
                    Text(
                        text = "PMCC 4th Watch Mobile",
                        style = MaterialTheme.typography.titleLarge.copy(
                            color = PureWhite,
                            fontWeight = FontWeight.Bold
                        )
                    )
                    Spacer(modifier = Modifier.height(2.dp))
                    Text(
                        text = "Version 1.0.0 • Connected",
                        style = MaterialTheme.typography.bodySmall.copy(
                            color = GoldenYellow
                        )
                    )
                }
            }
        }

        // Section: Church Life
        Text(
            text = "Church Life & Services",
            style = MaterialTheme.typography.titleLarge.copy(
                fontWeight = FontWeight.Bold,
                color = MaterialTheme.colorScheme.onBackground
            )
        )

        MoreMenuItem(
            title = "Find a PMCC Church / Branch",
            subtitle = "Locate nearby worship places and services",
            icon = Icons.Rounded.LocationOn,
            iconTint = RoyalBlue,
            onClick = { }
        )

        MoreMenuItem(
            title = "Events & Calendar",
            subtitle = "Conferences, camps, and special services",
            icon = Icons.Rounded.CalendarMonth,
            iconTint = FlameOrange,
            onClick = { }
        )

        MoreMenuItem(
            title = "Tithes & Offerings",
            subtitle = "Support the ministry and missions",
            icon = Icons.Rounded.CardGiftcard,
            iconTint = GoldenYellow,
            onClick = { }
        )

        // Section: Settings & Info
        Text(
            text = "Preferences & About",
            style = MaterialTheme.typography.titleLarge.copy(
                fontWeight = FontWeight.Bold,
                color = MaterialTheme.colorScheme.onBackground
            )
        )

        MoreMenuItem(
            title = "Notification Settings",
            subtitle = "Live stream alerts and daily verse reminders",
            icon = Icons.Rounded.Notifications,
            iconTint = BrightCyan,
            onClick = { }
        )

        MoreMenuItem(
            title = "About PMCC 4th Watch",
            subtitle = "Our faith, mission, and leadership",
            icon = Icons.Rounded.Info,
            iconTint = RoyalBlue,
            onClick = { }
        )

        MoreMenuItem(
            title = "App Settings",
            subtitle = "Language, theme, and storage",
            icon = Icons.Rounded.Settings,
            iconTint = DeepBlue,
            onClick = { }
        )
    }
}

@Composable
private fun MoreMenuItem(
    title: String,
    subtitle: String,
    icon: ImageVector,
    iconTint: Color,
    onClick: () -> Unit
) {
    Card(
        modifier = Modifier
            .fillMaxWidth()
            .clickable { onClick() },
        shape = RoundedCornerShape(16.dp),
        colors = CardDefaults.cardColors(containerColor = PureWhite),
        elevation = CardDefaults.cardElevation(defaultElevation = 2.dp)
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(16.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Box(
                modifier = Modifier
                    .size(44.dp)
                    .clip(RoundedCornerShape(12.dp))
                    .background(iconTint.copy(alpha = 0.15f)),
                contentAlignment = Alignment.Center
            ) {
                Icon(
                    imageVector = icon,
                    contentDescription = title,
                    tint = iconTint,
                    modifier = Modifier.size(24.dp)
                )
            }

            Spacer(modifier = Modifier.width(16.dp))

            Column(modifier = Modifier.weight(1f)) {
                Text(
                    text = title,
                    style = MaterialTheme.typography.titleSmall.copy(
                        fontWeight = FontWeight.Bold,
                        color = MaterialTheme.colorScheme.onSurface
                    )
                )
                Spacer(modifier = Modifier.height(2.dp))
                Text(
                    text = subtitle,
                    style = MaterialTheme.typography.bodySmall.copy(
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                )
            }

            Icon(
                imageVector = Icons.AutoMirrored.Rounded.ArrowForwardIos,
                contentDescription = null,
                tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f),
                modifier = Modifier.size(16.dp)
            )
        }
    }
}

@Preview(showBackground = true)
@Composable
fun MoreScreenPreview() {
    PmccTheme {
        MoreScreen()
    }
}
