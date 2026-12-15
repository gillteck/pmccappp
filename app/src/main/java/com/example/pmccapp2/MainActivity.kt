package com.example.pmccapp2

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import com.example.pmccapp2.ui.navigation.MainShellScreen
import com.example.pmccapp2.ui.theme.PmccTheme

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            PmccTheme {
                MainShellScreen()
            }
        }
    }
}
