package com.example.trade_zentrum

import android.os.Bundle
import androidx.annotation.NonNull
import com.google.android.gms.tasks.Task
import com.google.android.play.core.integrity.IntegrityManagerFactory
import com.google.android.play.core.integrity.IntegrityTokenRequest
import com.google.android.play.core.integrity.IntegrityTokenResponse
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.tradezentrum.playintegrity"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "requestIntegrityToken" -> {
                    val nonce = call.argument<String>("nonce")
                    if (nonce != null) {
                        requestIntegrityToken(nonce, result)
                    } else {
                        result.error("INVALID_ARGUMENT", "Nonce is required", null)
                    }
                }
                "isIntegrityApiAvailable" -> {
                    // Basic check - in practice, you might check Google Play Services availability
                    result.success(true)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    private fun requestIntegrityToken(nonce: String, result: MethodChannel.Result) {
        val integrityManager = IntegrityManagerFactory.create(applicationContext)

        // Create the request
        val integrityTokenRequest = IntegrityTokenRequest.builder()
            .setNonce(nonce)
            .build()

        // Request the integrity token
        integrityManager.requestIntegrityToken(integrityTokenRequest)
            .addOnSuccessListener { integrityTokenResponse: IntegrityTokenResponse ->
                val token = integrityTokenResponse.token()
                result.success(token)
            }
            .addOnFailureListener { e: Exception ->
                result.error("INTEGRITY_CHECK_FAILED", e.localizedMessage, null)
            }
    }
}
