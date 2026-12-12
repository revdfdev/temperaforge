package com.example.app.ui.main

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.pluralStringResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.tooling.preview.Preview
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.viewmodel.compose.viewModel
import com.example.app.R

@Composable
fun MainRoute(model: MainViewModel = viewModel()) {
    val state by model.state.collectAsStateWithLifecycle()
    MainScreen(state, onTap = model::tap)
}

@Composable
fun MainScreen(state: MainUiState, onTap: () -> Unit) {
    Scaffold { padding ->
        Column(
            Modifier.fillMaxSize().padding(padding),
            verticalArrangement = Arrangement.Center,
            horizontalAlignment = Alignment.CenterHorizontally,
        ) {
            Text(pluralStringResource(R.plurals.taps, state.taps, state.taps))
            Button(onClick = onTap) { Text(stringResource(R.string.tap)) }
        }
    }
}

@Preview
@Composable
private fun MainScreenPreview() = MainScreen(MainUiState(taps = 3), onTap = {})
