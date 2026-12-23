package rs.raf.rentaluxury.nivo_baterije

import android.content.Context
import android.os.BatteryManager
import io.flutter.embedding.engine.plugins.FlutterPlugin
import android.content.Intent
import android.content.IntentFilter

class NivoBaterijePlugin : FlutterPlugin, BaterijaApi {
    private lateinit var context: Context

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        BaterijaApi.setUp(binding.binaryMessenger, this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        BaterijaApi.setUp(binding.binaryMessenger, null)
    }

    override fun procitaj(): BaterijaPoruka? {
        val baterija = context.getSystemService(BatteryManager::class.java) ?: return null

        val procenat = baterija.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)
        if (procenat !in 0..100) return null

        val stanje = context.registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        val prikljucen = (stanje?.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0) ?: 0) != 0

        return BaterijaPoruka(procenat = procenat.toLong(), puniSe = prikljucen || baterija.isCharging)
    }
}