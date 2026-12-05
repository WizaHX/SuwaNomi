import java.io.BufferedReader

/*
 * Copyright (C) Contributors to the Suwayomi project
 * 
 * This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at https://mozilla.org/MPL/2.0/. */

const val MainClass = "suwayomi.tachidesk.MainKt"

// Upstream stable baseline. Update when rebasing the server onto a new stable release.
val getTachideskVersion = { "v2.4.2373" }

val webUIRevisionTag = "r3518"

val webviewJbrRelease = "jbr-release-25.0.4b508.27"

private val getCommit = {
    runCatching {
        ProcessBuilder()
            .command("git", "rev-parse", "--short=12", "HEAD")
            .start()
            .let { process ->
                process.waitFor()
                val output = process.inputStream.use {
                    it.bufferedReader().use(BufferedReader::readText)
                }
                process.destroy()
                output.trim().ifBlank { "unknown" }
            }
    }.getOrDefault("unknown")
}

// Identify the custom build independently of the upstream release number.
val getSuwaNomiRevision = { getCommit() }
val getTachideskRevision = { "r2373" }

