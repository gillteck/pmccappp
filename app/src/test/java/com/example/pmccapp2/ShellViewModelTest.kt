package com.example.pmccapp2

import com.example.pmccapp2.ui.navigation.NavTab
import com.example.pmccapp2.ui.navigation.ShellViewModel
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class ShellViewModelTest {

    @Test
    fun `initial tab is HOME and live status is true`() {
        val viewModel = ShellViewModel()
        assertEquals(NavTab.HOME, viewModel.selectedTab.value)
        assertTrue(viewModel.isLiveNow.value)
    }

    @Test
    fun `selectTab updates selectedTab flow`() {
        val viewModel = ShellViewModel()
        viewModel.selectTab(NavTab.WATCH)
        assertEquals(NavTab.WATCH, viewModel.selectedTab.value)

        viewModel.selectTab(NavTab.BIBLE)
        assertEquals(NavTab.BIBLE, viewModel.selectedTab.value)
    }

    @Test
    fun `setLiveStatus updates live state flow`() {
        val viewModel = ShellViewModel()
        viewModel.setLiveStatus(false)
        assertEquals(false, viewModel.isLiveNow.value)
    }
}
