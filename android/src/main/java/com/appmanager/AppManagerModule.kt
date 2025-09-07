package com.appmanager

import android.app.Activity
import android.os.Handler
import android.os.Looper
import com.facebook.react.ReactApplication
import com.facebook.react.ReactInstanceManager
import com.facebook.react.bridge.*
import com.facebook.react.module.annotations.ReactModule

@ReactModule(name = AppManagerModule.NAME)
class AppManagerModule(reactContext: ReactApplicationContext) :
    NativeAppManagerSpec(reactContext) {

    private var restartReason: String? = null
    private var lifecycleEventListener: LifecycleEventListener? = null

    override fun getName(): String {
        return NAME
    }

    // Example method
    override fun multiply(a: Double, b: Double): Double {
        return a * b
    }

    // Restart functionality
    override fun restart(reason: String) {
        restartReason = reason
        loadBundle()
    }

    override fun restartWithoutReason() {
        restart("")
    }

    override fun exitApp() {
        exitAppWithCode(0)
    }

    override fun exitAppWithCode(code: Double) {
        val activity = currentActivity
        activity?.finish()
        android.os.Process.killProcess(android.os.Process.myPid())
        System.exit(code.toInt())
    }

     override fun getSystemLocale(promise: Promise) {
        try {
            val locale = Locale.getDefault()
            val result = Arguments.createMap().apply {
                putString("language", locale.language)
                putString("country", locale.country)
                putString("displayName", locale.displayName)
                putString("displayLanguage", locale.displayLanguage)
                putString("displayCountry", locale.displayCountry)
                putString("iso3Language", locale.isO3Language)
                putString("iso3Country", locale.isO3Country)
                putString("variant", locale.variant)
                putString("script", locale.script)
                putString("tag", locale.toLanguageTag())
            }
            promise.resolve(result)
        } catch (e: Exception) {
            promise.reject("GET_SYSTEM_LOCALE_ERROR", e)
        }
    }

    override fun getPlatformVersion(promise: Promise) {
        try {
            val version = android.os.Build.VERSION.RELEASE
            promise.resolve(version)
        } catch (e: Exception) {
            promise.reject("GET_PLATFORM_VERSION_ERROR", e)
        }
    }

    override fun getReason(promise: Promise) {
        promise.resolve(restartReason)
    }

    private fun loadBundle() {
        clearLifecycleEventListener()
        try {
            val instanceManager = resolveInstanceManager()
            if (instanceManager == null) {
                loadBundleLegacy()
                return
            }

            Handler(Looper.getMainLooper()).post {
                try {
                    instanceManager.recreateReactContextInBackground()
                } catch (t: Throwable) {
                    loadBundleLegacy()
                }
            }
        } catch (t: Throwable) {
            loadBundleLegacy()
        }
    }

    private fun loadBundleLegacy() {
        val currentActivity = currentActivity
        currentActivity?.runOnUiThread {
            currentActivity.recreate()
        }
    }

    private fun resolveInstanceManager(): ReactInstanceManager? {
        val currentActivity = currentActivity
        if (currentActivity == null) {
            return null
        }

        val application = currentActivity.application
        if (application is ReactApplication) {
            return application.reactNativeHost.reactInstanceManager
        }

        return null
    }

    private fun clearLifecycleEventListener() {
        lifecycleEventListener?.let {
            reactApplicationContext.removeLifecycleEventListener(it)
            lifecycleEventListener = null
        }
    }

    companion object {
        const val NAME = "AppManager"
    }
}