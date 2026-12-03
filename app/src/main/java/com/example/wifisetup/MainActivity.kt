package com.example.wifisetup

import android.content.Context
import android.content.Intent
import android.net.wifi.WifiManager
import android.os.Bundle
import android.provider.Settings
import android.widget.Button
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity

class MainActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        val tvStatus = findViewById<TextView>(R.id.tvStatus)
        val btnOpenWifi = findViewById<Button>(R.id.btnOpenWifi)

        val wifiManager = applicationContext.getSystemService(Context.WIFI_SERVICE) as WifiManager
        tvStatus.text = if (wifiManager.isWifiEnabled) {
            "Wi-Fi is ON"
        } else {
            "Wi-Fi is OFF"
        }

        btnOpenWifi.setOnClickListener {
            startActivity(Intent(Settings.ACTION_WIFI_SETTINGS))
        }
    }
}
