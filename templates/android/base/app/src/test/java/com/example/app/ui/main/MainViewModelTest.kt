package com.example.app.ui.main

import org.junit.Assert.assertEquals
import org.junit.Test

class MainViewModelTest {
    @Test fun countsTaps() {
        val model = MainViewModel()
        model.tap()
        model.tap()
        assertEquals(2, model.state.value.taps)
    }
}
