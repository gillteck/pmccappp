package com.example.pmccapp2.ui.navigation

import androidx.compose.animation.AnimatedContent
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.togetherWith
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Badge
import androidx.compose.material3.BadgedBox
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.NavigationBarItemDefaults
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.viewmodel.compose.viewModel
import com.example.pmccapp2.ui.screens.BibleScreen
import com.example.pmccapp2.ui.screens.HomeScreen
import com.example.pmccapp2.ui.screens.MoreScreen
import com.example.pmccapp2.ui.screens.PrayerScreen
import com.example.pmccapp2.ui.screens.WatchScreen
import com.example.pmccapp2.ui.theme.DeepBlue
import com.example.pmccapp2.ui.theme.FlameRed
import com.example.pmccapp2.ui.theme.MutedBlueText
import com.example.pmccapp2.ui.theme.PmccTheme
import com.example.pmccapp2.ui.theme.PureWhite
import com.example.pmccapp2.ui.theme.RoyalBlue

@Composable
fun MainShellScreen(
    shellViewModel: ShellViewModel = viewModel()
) {
    val currentTab by shellViewModel.selectedTab.collectAsStateWithLifecycle()
    val isLiveNow by shellViewModel.isLiveNow.collectAsStateWithLifecycle()

    Scaffold(
        modifier = Modifier.fillMaxSize(),
        bottomBar = {
            PmccBottomNavigationBar(
                currentTab = currentTab,
                isLiveNow = isLiveNow,
                onTabSelected = { tab -> shellViewModel.selectTab(tab) }
            )
        }
    ) { innerPadding ->
        Box(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
        ) {
            AnimatedContent(
                targetState = currentTab,
                transitionSpec = {
                    fadeIn() togetherWith fadeOut()
                },
                label = "TabTransition"
            ) { targetTab ->
                when (targetTab) {
                    NavTab.HOME -> HomeScreen(
                        isLiveNow = isLiveNow,
                        onWatchLiveClicked = { shellViewModel.selectTab(NavTab.WATCH) },
                        onBibleClicked = { shellViewModel.selectTab(NavTab.BIBLE) },
                        onPrayerClicked = { shellViewModel.selectTab(NavTab.PRAYER) }
                    )
                    NavTab.BIBLE -> BibleScreen()
                    NavTab.WATCH -> WatchScreen(isLiveNow = isLiveNow)
                    NavTab.PRAYER -> PrayerScreen()
                    NavTab.MORE -> MoreScreen()
                }
            }
        }
    }
}

@Composable
fun PmccBottomNavigationBar(
    currentTab: NavTab,
    isLiveNow: Boolean,
    onTabSelected: (NavTab) -> Unit,
    modifier: Modifier = Modifier
) {
    NavigationBar(
        modifier = modifier,
        containerColor = PureWhite,
        contentColor = DeepBlue,
        tonalElevation = 8.dp
    ) {
        NavTab.entries.forEach { tab ->
            val isSelected = currentTab == tab

            NavigationBarItem(
                selected = isSelected,
                onClick = { onTabSelected(tab) },
                icon = {
                    if (tab.hasBadge && isLiveNow) {
                        BadgedBox(
                            badge = {
                                Badge(
                                    containerColor = FlameRed,
                                    contentColor = PureWhite
                                ) {
                                    Text(
                                        text = "LIVE",
                                        style = MaterialTheme.typography.labelSmall.copy(
                                            fontSize = 9.sp,
                                            fontWeight = FontWeight.Bold
                                        )
                                    )
                                }
                            }
                        ) {
                            Icon(
                                imageVector = tab.icon,
                                contentDescription = tab.title
                            )
                        }
                    } else {
                        Icon(
                            imageVector = tab.icon,
                            contentDescription = tab.title
                        )
                    }
                },
                label = {
                    Text(
                        text = tab.title,
                        style = MaterialTheme.typography.labelMedium.copy(
                            fontWeight = if (isSelected) FontWeight.Bold else FontWeight.Medium
                        )
                    )
                },
                colors = NavigationBarItemDefaults.colors(
                    selectedIconColor = PureWhite,
                    selectedTextColor = RoyalBlue,
                    indicatorColor = RoyalBlue,
                    unselectedIconColor = MutedBlueText,
                    unselectedTextColor = MutedBlueText
                )
            )
        }
    }
}

@Preview(showBackground = true)
@Composable
fun MainShellScreenPreview() {
    PmccTheme {
        MainShellScreen()
    }
}
