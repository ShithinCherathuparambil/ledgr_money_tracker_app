package com.ledgr.app.ledgr_money_tracker_app

import android.content.Intent
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import android.util.Log

class NotificationReceiver : NotificationListenerService() {

    override fun onNotificationPosted(sbn: StatusBarNotification) {
        val packageName = sbn.packageName
        val extras = sbn.notification.extras
        val title = extras.getString("android.title") ?: ""
        val text = extras.getCharSequence("android.text")?.toString() ?: ""

        Log.d("NotificationReceiver", "Notification from $packageName: $title - $text")

        // Filter for common payment apps in India (can be expanded)
        val paymentApps =
                listOf(
                        "com.google.android.apps.nbu.paisa.user", // GPay
                        "com.phonepe.app", // PhonePe
                        "net.one97.paytm", // Paytm
                        "in.org.npci.upiapp" // BHIM
                )

        if (paymentApps.contains(packageName)) {
            val intent = Intent("com.ledgr.app.NOTIFICATION_RECEIVED")
            intent.putExtra("packageName", packageName)
            intent.putExtra("title", title)
            intent.putExtra("text", text)
            sendBroadcast(intent)
        }
    }

    override fun onNotificationRemoved(sbn: StatusBarNotification) {
        // Not needed for now
    }
}
