#!/bin/bash
set -e

# ==============================================================================
# Script: generate_missing_dsyms.sh
# Purpose: Automatically generates missing dSYMs for third-party dynamic
#          frameworks (like Agora extensions) using dsymutil to satisfy App
#          Store Connect symbol upload requirements.
# ==============================================================================

# Mode 1: Manual patch of an existing .xcarchive
if [ -n "$1" ] && [ -d "$1" ]; then
  ARCHIVE_PATH="$1"
  echo "[dSYM Generator] Patching archive at: $ARCHIVE_PATH"
  
  FRAMEWORKS_DIR=$(find "$ARCHIVE_PATH/Products" -type d -name "Frameworks" 2>/dev/null | head -n 1)
  DSYMS_DIR="$ARCHIVE_PATH/dSYMs"

  if [ -z "$FRAMEWORKS_DIR" ] || [ ! -d "$FRAMEWORKS_DIR" ]; then
    echo "[dSYM Generator] Error: Could not find Frameworks folder in $ARCHIVE_PATH"
    exit 1
  fi

  mkdir -p "$DSYMS_DIR"
  find "$FRAMEWORKS_DIR" -maxdepth 1 -type d -name "*.framework" | while read -r framework; do
    framework_name=$(basename "$framework" .framework)
    binary_path="$framework/$framework_name"
    dsym_path="$DSYMS_DIR/${framework_name}.framework.dSYM"
    
    if [ -f "$binary_path" ] && [ ! -d "$dsym_path" ]; then
      echo "[dSYM Generator] Generating missing dSYM for: $framework_name"
      /usr/bin/dsymutil "$binary_path" -o "$dsym_path" 2>/dev/null || true
    fi
  done
  echo "[dSYM Generator] Archive dSYM patch complete."
  exit 0
fi

# Mode 2: Executed during Xcode Build Phase
if [ "$CONFIGURATION" = "Release" ] || [ "$ACTION" = "install" ]; then
  FRAMEWORKS_DIR="${TARGET_BUILD_DIR}/${FRAMEWORKS_FOLDER_PATH}"
  
  if [ -d "$FRAMEWORKS_DIR" ]; then
    echo "[dSYM Generator] Checking for missing dSYMs in: $FRAMEWORKS_DIR"
    mkdir -p "${DWARF_DSYM_FOLDER_PATH}"
    
    find "$FRAMEWORKS_DIR" -maxdepth 1 -type d -name "*.framework" | while read -r framework; do
      framework_name=$(basename "$framework" .framework)
      binary_path="$framework/$framework_name"
      dsym_path="${DWARF_DSYM_FOLDER_PATH}/${framework_name}.framework.dSYM"
      
      if [ -f "$binary_path" ] && [ ! -d "$dsym_path" ]; then
        echo "[dSYM Generator] Generating dSYM for: $framework_name"
        /usr/bin/dsymutil "$binary_path" -o "$dsym_path" 2>/dev/null || true
      fi
    done
    echo "[dSYM Generator] Embedded framework dSYM generation finished."
  fi
fi
