package main

import dbus "../.."
import "core:fmt"

main :: proc() {
	err: dbus.Error
	dbus.error_init(&err)

	conn := dbus.bus_get(.SESSION, &err)
	if dbus.error_is_set(&err) {
		fmt.eprintfln("Connection Error (%s)", err.message)
		dbus.error_free(&err)
	}
	if conn == nil {
		return
	}

	ret := dbus.bus_request_name(conn, "test.method.server", {.REPLACE_EXISTING}, &err)
	if dbus.error_is_set(&err) {
		fmt.eprintfln("Connection Error (%s)", err.message)
		dbus.error_free(&err)
	}
	if ret != .REPLY_PRIMARY_OWNER {
		return
	}
	dbus.connection_unref(conn)
	fmt.printfln("Successfully connected + disconnected from bus")
}
