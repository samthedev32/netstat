import io.ktor.server.application.*
import io.ktor.server.cio.CIO
import io.ktor.server.engine.*
import io.ktor.server.plugins.cors.routing.CORS
import io.ktor.server.routing.routing
import io.ktor.server.routing.*
import io.ktor.http.ContentType.Application.Json
import io.ktor.server.response.respondText

import oshi.SystemInfo

fun main() { embeddedServer(CIO, port = 80) { config() }.start(wait = true) }

fun Application.config() {
	install(CORS) { allowHost("*") }

	routing {
		get("/uptime") {
			val uptime = SystemInfo().operatingSystem.systemUptime
			call.respondText("""{"uptime": $uptime}""", Json)
		}
	}
}