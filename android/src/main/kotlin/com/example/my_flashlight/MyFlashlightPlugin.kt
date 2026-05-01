package com.example.my_flashlight

import android.content.Context
import android.hardware.camera2.CameraManager
import androidx.annotation.NonNull

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

class MyFlashlightPlugin: FlutterPlugin, MethodCallHandler {
  private lateinit var channel : MethodChannel
  private lateinit var context: Context
  private var isTorchOn: Boolean = false

  override fun onAttachedToEngine(@NonNull flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
    channel = MethodChannel(flutterPluginBinding.binaryMessenger, "my_flashlight")
    channel.setMethodCallHandler(this)
    context = flutterPluginBinding.applicationContext
  }

  override fun onMethodCall(@NonNull call: MethodCall, @NonNull result: Result) {
    if (call.method == "onLight") {
      try {
        // Отримуємо доступ до сервісу камери
        val cameraManager = context.getSystemService(Context.CAMERA_SERVICE) as CameraManager
        // Беремо першу камеру (зазвичай це основна задня камера з ліхтариком)
        val cameraId = cameraManager.cameraIdList[0]
        
        // Перемикаємо стан
        isTorchOn = !isTorchOn
        cameraManager.setTorchMode(cameraId, isTorchOn)
        
        result.success(isTorchOn)
      } catch (e: Exception) {
        result.error("CAMERA_ERROR", "Не вдалося перемкнути ліхтарик", e.message)
      }
    } else {
      result.notImplemented()
    }
  }

  override fun onDetachedFromEngine(@NonNull binding: FlutterPlugin.FlutterPluginBinding) {
    channel.setMethodCallHandler(null)
  }
}
