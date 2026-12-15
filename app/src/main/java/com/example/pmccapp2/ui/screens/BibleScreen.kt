package com.example.pmccapp2.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Bookmark
import androidx.compose.material.icons.rounded.Search
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import com.example.pmccapp2.ui.theme.GoldenYellow
import com.example.pmccapp2.ui.theme.PmccTheme
import com.example.pmccapp2.ui.theme.PureWhite
import com.example.pmccapp2.ui.theme.RoyalBlue
import com.example.pmccapp2.ui.theme.ScriptureTextStyle

@Composable
fun BibleScreen() {
    val scrollState = rememberScrollState()

    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(MaterialTheme.colorScheme.background)
            .verticalScroll(scrollState)
            .padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) {
        // Top Scripture Bar
        Card(
            modifier = Modifier.fillMaxWidth(),
            shape = RoundedCornerShape(20.dp),
            colors = CardDefaults.cardColors(containerColor = RoyalBlue),
            elevation = CardDefaults.cardElevation(defaultElevation = 4.dp)
        ) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(20.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Column {
                    Text(
                        text = "HOLY BIBLE",
                        style = MaterialTheme.typography.labelSmall.copy(
                            color = GoldenYellow,
                            fontWeight = FontWeight.Bold
                        )
                    )
                    Text(
                        text = "Psalms 23:1-6 (KJV)",
                        style = MaterialTheme.typography.titleLarge.copy(
                            color = PureWhite,
                            fontWeight = FontWeight.Bold
                        )
                    )
                }

                Row {
                    IconButton(onClick = { }) {
                        Icon(
                            imageVector = Icons.Rounded.Search,
                            contentDescription = "Search Scripture",
                            tint = PureWhite
                        )
                    }
                    IconButton(onClick = { }) {
                        Icon(
                            imageVector = Icons.Rounded.Bookmark,
                            contentDescription = "Bookmarks",
                            tint = PureWhite
                        )
                    }
                }
            }
        }

        // Scripture Content in Lora Font
        Card(
            modifier = Modifier.fillMaxWidth(),
            shape = RoundedCornerShape(20.dp),
            colors = CardDefaults.cardColors(containerColor = PureWhite),
            elevation = CardDefaults.cardElevation(defaultElevation = 2.dp)
        ) {
            Column(
                modifier = Modifier.padding(20.dp),
                verticalArrangement = Arrangement.spacedBy(12.dp)
            ) {
                Text(
                    text = "1  The LORD is my shepherd; I shall not want.",
                    style = ScriptureTextStyle
                )
                Text(
                    text = "2  He maketh me to lie down in green pastures: he leadeth me beside the still waters.",
                    style = ScriptureTextStyle
                )
                Text(
                    text = "3  He restoreth my soul: he leadeth me in the paths of righteousness for his name's sake.",
                    style = ScriptureTextStyle
                )
                Text(
                    text = "4  Yea, though I walk through the valley of the shadow of death, I will fear no evil: for thou art with me; thy rod and thy staff they comfort me.",
                    style = ScriptureTextStyle
                )
                Text(
                    text = "5  Thou preparest a table before me in the presence of mine enemies: thou anointest my head with oil; my cup runneth over.",
                    style = ScriptureTextStyle
                )
                Text(
                    text = "6  Surely goodness and mercy shall follow me all the days of my life: and I will dwell in the house of the LORD forever.",
                    style = ScriptureTextStyle
                )
            }
        }
    }
}

@Preview(showBackground = true)
@Composable
fun BibleScreenPreview() {
    PmccTheme {
        BibleScreen()
    }
}
