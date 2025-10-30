package com.example.toastapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class ToastActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main) // You can replace this with a simple layout or remove it if just showing toast
        
        // Display a toast message
        Toast.makeText(this, "Hello from Toast Activity!", Toast.LENGTH_SHORT).show()
    }
}