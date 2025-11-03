package com.example.randomapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class RandomActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        
        // Display a toast message
        Toast.makeText(this, "Hello from a randomly named activity!", Toast.LENGTH_LONG).show()
    }
}