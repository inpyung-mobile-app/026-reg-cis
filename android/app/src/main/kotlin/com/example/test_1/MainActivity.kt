package com.example.test_1

import android.content.Intent
import android.net.Uri
import android.widget.Toast
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// 앱이 켜질 때 제일 먼저 뜨는 안드로이드 화면 (Flutter 화면을 안에 띄워줌)
class MainActivity : FlutterActivity() {
    // Dart에서 show를 부르면 Toast, open을 부르면 웹 브라우저를 띄우는 채널
    // Flutter가 준비되면 자동으로 실행되는 함수
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        // 부모가 원래 하던 기본 준비
        super.configureFlutterEngine(flutterEngine)
        // Dart와 대화하는 통로 만들기 (이름 "toast"는 Dart와 같아야 함), 요청이 오면 아래 실행
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "toast").setMethodCallHandler { call, result ->
            // 요청 이름이 show면 토스트
            if (call.method == "show") {
                // Dart가 보낸 글씨를 짧게 화면에 띄우기
                Toast.makeText(this, call.arguments as String, Toast.LENGTH_SHORT).show()
                // Dart에게 끝났다고 답장
                result.success(null)
            }
            // 요청 이름이 open이면 브라우저
            if (call.method == "open") {
                // Dart가 보낸 주소를 브라우저로 열기
                startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(call.arguments as String)))
                // Dart에게 끝났다고 답장
                result.success(null)
            }
        }
    }
}