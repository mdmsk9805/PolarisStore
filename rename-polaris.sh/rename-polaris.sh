#!/bin/bash
# Renames the Orion Store fork to "Polaris Store". Run from the repo root. Safe to run twice.
set -e
sed -i 's/applicationId = "com.orion.store"/applicationId = "com.mdmsk.polaris"/' app/build.gradle.kts
sed -i 's/const val SELF_PACKAGE = "com.orion.store"/const val SELF_PACKAGE = "com.mdmsk.polaris"/; s#repos/RookieEnough/Orion-Store/releases#repos/mdmsk9805/PolarisStore/releases#' app/src/main/java/com/orion/store/data/Models.kt
grep -rl '<string name="app_name">Orion Store</string>' app/src/main/res | xargs -r sed -i 's#<string name="app_name">Orion Store</string>#<string name="app_name">Polaris Store</string>#'
