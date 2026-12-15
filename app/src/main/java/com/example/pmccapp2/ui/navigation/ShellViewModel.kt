package com.example.pmccapp2.ui.navigation

import androidx.lifecycle.ViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

class ShellViewModel : ViewModel() {

    private val _selectedTab = MutableStateFlow(NavTab.HOME)
    val selectedTab: StateFlow<NavTab> = _selectedTab.asStateFlow()

    private val _isLiveNow = MutableStateFlow(true)
    val isLiveNow: StateFlow<Boolean> = _isLiveNow.asStateFlow()

    fun selectTab(tab: NavTab) {
        _selectedTab.value = tab
    }

    fun setLiveStatus(isLive: Boolean) {
        _isLiveNow.value = isLive
    }
}
