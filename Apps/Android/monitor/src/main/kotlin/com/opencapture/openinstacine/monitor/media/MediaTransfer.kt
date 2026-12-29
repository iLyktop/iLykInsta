package com.opencapture.openinstacine.monitor.media

import android.content.Context
import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import com.opencapture.opencine.runtime.MonitorMediaReadSource
import com.opencapture.opencine.runtime.MonitorMediaReadStream
import okhttp3.OkHttpClient
import okhttp3.Request
import java.net.Inet4Address
import java.util.concurrent.TimeUnit

/** The app's HTTP client for camera media reads; the shared native pump owns copying, length and limits. */
object MediaTransfer {
    @Volatile
    private var connectivity: ConnectivityManager? = null

    @Volatile
    var lastError: String? = null

    fun init(context: Context) {
        connectivity = context.applicationContext.getSystemService(ConnectivityManager::class.java)
    }

    private val client: OkHttpClient =
        OkHttpClient.Builder()
            .connectTimeout(15, TimeUnit.SECONDS)
            .readTimeout(30, TimeUnit.SECONDS)
            .writeTimeout(15, TimeUnit.SECONDS)
            .callTimeout(0, TimeUnit.SECONDS)
            .followRedirects(true)
            .followSslRedirects(true)
            .retryOnConnectionFailure(true)
            .build()

    @Suppress("DEPRECATION")
    private fun cameraNetwork(url: String): Network? {
        val cm = connectivity ?: return null
        if (!url.contains("192.168.42.")) return cm.boundNetworkForProcess
        val bound = cm.boundNetworkForProcess
        if (bound != null && isCameraWifi(cm, bound)) return bound
        val wifiMatch = cm.allNetworks.firstOrNull { isCameraWifi(cm, it) }
        if (wifiMatch != null) {
            runCatching { cm.bindProcessToNetwork(wifiMatch) }
            return wifiMatch
        }
        return bound
    }

    private fun isCameraWifi(cm: ConnectivityManager, network: Network): Boolean {
        val caps = cm.getNetworkCapabilities(network) ?: return false
        if (!caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI)) return false
        val addrs = cm.getLinkProperties(network)?.linkAddresses.orEmpty()
        return addrs.any { addr ->
            val ip = addr.address as? Inet4Address ?: return@any false
            ip.hostAddress?.startsWith("192.168.42.") == true
        }
    }

    /** Native driver preserves this client's timeout configuration and routes via camera Wi-Fi socketFactory. */
    fun nativeSource(url: String): MonitorMediaReadSource {
        val net = cameraNetwork(url)
        val effectiveClient = if (net != null) {
            client.newBuilder().socketFactory(net.socketFactory).build()
        } else {
            client
        }
        val call = effectiveClient.newCall(Request.Builder().url(url).header("Accept", "*/*").get().build())
        return object : MonitorMediaReadSource {
            override fun cancel() { call.cancel() }
            override fun open(): MonitorMediaReadStream {
                val response = try {
                    call.execute()
                } catch (e: Throwable) {
                    lastError = "${e.javaClass.simpleName}: ${e.message ?: "connect failed"}"
                    throw e
                }
                if (response.code !in 200..299) {
                    lastError = "HTTP ${response.code}"
                } else {
                    lastError = null
                }
                val body = response.body
                return object : MonitorMediaReadStream {
                    override val status = response.code
                    override val contentLength = body.contentLength().takeIf { it > 0 }
                    override val input = body.byteStream()
                    override fun close() { response.close() }
                }
            }
        }
    }
}
