package com.example.newstd

import android.os.Build
import android.os.Bundle
import android.view.Display
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.example.newstd/display_config"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "setRefreshRate" -> {
                    val refreshRate = call.argument<Double>("refreshRate")
                    if (refreshRate != null) {
                        val success = setRefreshRate(refreshRate.toFloat())
                        result.success(success)
                    } else {
                        result.error("INVALID_ARGUMENT", "Refresh rate is required", null)
                    }
                }
                "forceHighRefreshRate" -> {
                    forceHighRefreshRate()
                    result.success(true)
                }
                "getMaxRefreshRate" -> {
                    val maxRate = getMaxRefreshRate()
                    result.success(maxRate.toDouble())
                }
                "getSupportedRefreshRates" -> {
                    val rates = getSupportedRefreshRates()
                    result.success(rates.map { it.toDouble() })
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Force high refresh rate immediately and aggressively
        forceHighRefreshRate()
    }
    
    override fun onPostCreate(savedInstanceState: Bundle?) {
        super.onPostCreate(savedInstanceState)
        // Try again after the activity is fully created
        forceHighRefreshRate()
    }
    
    override fun onResume() {
        super.onResume()
        // Ensure high refresh rate is maintained when app resumes
        forceHighRefreshRate()
    }
    
    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus) {
            // Force refresh rate when window gains focus
            forceHighRefreshRate()
        }
    }
    
    private fun forceHighRefreshRate() {
        try {
            val windowManager = getSystemService(WINDOW_SERVICE) as WindowManager
            val display = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                display
            } else {
                windowManager.defaultDisplay
            }
            
            val supportedModes = display?.supportedModes ?: return
            
            // Log all supported modes for debugging
            android.util.Log.d("RefreshRate", "=== Available Display Modes ===")
            supportedModes.forEachIndexed { index, mode ->
                android.util.Log.d("RefreshRate", "Mode $index: ${mode.refreshRate}Hz (ID: ${mode.modeId}, ${mode.physicalWidth}x${mode.physicalHeight})")
            }
            
            // Find the best high refresh rate mode
            val targetMode = supportedModes
                .filter { it.refreshRate >= 120f } // Prefer 120Hz or higher
                .maxByOrNull { it.refreshRate } // Get the highest
                ?: supportedModes.maxByOrNull { it.refreshRate } // Fallback to highest available
            
            if (targetMode != null && targetMode.refreshRate > 60f) {
                android.util.Log.d("RefreshRate", "Target mode: ${targetMode.refreshRate}Hz (ID: ${targetMode.modeId})")
                
                // Method 1: Set preferred display mode (most important)
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                    val layoutParams = window.attributes
                    layoutParams.preferredDisplayModeId = targetMode.modeId
                    window.attributes = layoutParams
                    android.util.Log.d("RefreshRate", "✅ Set preferredDisplayModeId to: ${targetMode.modeId}")
                    
                    // Force apply the changes
                    window.setAttributes(layoutParams)
                }
                
                // Method 2: For Android 11+ (API 30+), use the newer API
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                    try {
                        val newLayoutParams = window.attributes.apply {
                            preferredDisplayModeId = targetMode.modeId
                        }
                        window.attributes = newLayoutParams
                        android.util.Log.d("RefreshRate", "✅ Applied display mode using Android 11+ API")
                    } catch (e: Exception) {
                        android.util.Log.w("RefreshRate", "Failed to use Android 11+ API: $e")
                    }
                }
                
                // Method 3: Force window flags for high refresh rate
                try {
                    window.addFlags(WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED)
                    window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                    android.util.Log.d("RefreshRate", "✅ Added hardware acceleration and keep screen on flags")
                } catch (e: Exception) {
                    android.util.Log.w("RefreshRate", "Failed to add window flags: $e")
                }
                
                // Method 4: Try to force the surface view to use high refresh rate
                try {
                    // Post a runnable to ensure this runs after the view is created
                    window.decorView.post {
                        val layoutParams = window.attributes
                        layoutParams.preferredDisplayModeId = targetMode.modeId
                        window.attributes = layoutParams
                        android.util.Log.d("RefreshRate", "✅ Re-applied display mode in post runnable")
                    }
                } catch (e: Exception) {
                    android.util.Log.w("RefreshRate", "Failed to set in post runnable: $e")
                }
                
                android.util.Log.d("RefreshRate", "🎯 Successfully configured ${targetMode.refreshRate}Hz refresh rate")
                
                // Wait a moment for the change to take effect
                android.os.Handler(android.os.Looper.getMainLooper()).postDelayed({
                    verifyRefreshRate()
                }, 500)
                
                // Also verify immediately
                verifyRefreshRate()
            } else {
                android.util.Log.w("RefreshRate", "❌ No high refresh rate modes available")
                supportedModes.forEach { mode ->
                    android.util.Log.w("RefreshRate", "Available: ${mode.refreshRate}Hz")
                }
            }
        } catch (e: Exception) {
            android.util.Log.e("RefreshRate", "💥 Failed to set high refresh rate: $e", e)
        }
    }
    
    private fun verifyRefreshRate() {
        try {
            val currentMode = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                window.windowManager.defaultDisplay.mode
            } else {
                null
            }
            
            if (currentMode != null) {
                android.util.Log.d("RefreshRate", "🔍 Current display mode: ${currentMode.refreshRate}Hz (ID: ${currentMode.modeId})")
                if (currentMode.refreshRate >= 120f) {
                    android.util.Log.d("RefreshRate", "✅ HIGH REFRESH RATE ACTIVE: ${currentMode.refreshRate}Hz")
                } else {
                    android.util.Log.w("RefreshRate", "⚠️ Still at ${currentMode.refreshRate}Hz - high refresh rate not active")
                    
                    // Check if there are any restrictions
                    checkRefreshRateRestrictions()
                }
            } else {
                android.util.Log.w("RefreshRate", "❓ Cannot verify current refresh rate (API < 23)")
            }
        } catch (e: Exception) {
            android.util.Log.e("RefreshRate", "Failed to verify refresh rate: $e")
        }
    }
    
    private fun checkRefreshRateRestrictions() {
        try {
            // Check if the app is in power saving mode or has restrictions
            val powerManager = getSystemService(android.content.Context.POWER_SERVICE) as android.os.PowerManager
            val isPowerSaveMode = powerManager.isPowerSaveMode
            android.util.Log.d("RefreshRate", "Power save mode: $isPowerSaveMode")
            
            // Check window attributes
            val attrs = window.attributes
            android.util.Log.d("RefreshRate", "Window preferredDisplayModeId: ${attrs.preferredDisplayModeId}")
            
            // SystemProperties is not accessible in user apps
            android.util.Log.d("RefreshRate", "SystemProperties not accessible in user apps")
            
        } catch (e: Exception) {
            android.util.Log.e("RefreshRate", "Failed to check restrictions: $e")
        }
    }

    private fun setRefreshRate(refreshRate: Float): Boolean {
        return try {
            val supportedModes = window.windowManager.defaultDisplay.supportedModes
            val targetMode = supportedModes.find { it.refreshRate == refreshRate }
            
            if (targetMode != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                val layoutParams = window.attributes
                layoutParams.preferredDisplayModeId = targetMode.modeId
                window.attributes = layoutParams
                true
            } else {
                false
            }
        } catch (e: Exception) {
            false
        }
    }

    private fun getMaxRefreshRate(): Float {
        return try {
            val supportedModes = window.windowManager.defaultDisplay.supportedModes
            supportedModes.map { it.refreshRate }.maxOrNull() ?: 60f
        } catch (e: Exception) {
            60f
        }
    }

    private fun getSupportedRefreshRates(): List<Float> {
        return try {
            val supportedModes = window.windowManager.defaultDisplay.supportedModes
            supportedModes.map { it.refreshRate }.distinct().sorted()
        } catch (e: Exception) {
            listOf(60f)
        }
    }
}
