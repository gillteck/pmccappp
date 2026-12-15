package com.example.pmccapp2.ui.navigation

import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.MenuBook
import androidx.compose.material.icons.rounded.Favorite
import androidx.compose.material.icons.rounded.Home
import androidx.compose.material.icons.rounded.MoreHoriz
import androidx.compose.material.icons.rounded.OndemandVideo
import androidx.compose.ui.graphics.vector.ImageVector

enum class NavTab(
    val title: String,
    val icon: ImageVector,
    val hasBadge: Boolean = false
) {
    HOME(
        title = "Home",
        icon = Icons.Rounded.Home
    ),
    BIBLE(
        title = "Bible",
        icon = Icons.AutoMirrored.Rounded.MenuBook
    ),
    WATCH(
        title = "Watch",
        icon = Icons.Rounded.OndemandVideo,
        hasBadge = true // Capable of displaying LIVE indicator
    ),
    PRAYER(
        title = "Prayer",
        icon = Icons.Rounded.Favorite
    ),
    MORE(
        title = "More",
        icon = Icons.Rounded.MoreHoriz
    )
}
