#!/usr/bin/env bash
# Called from the project root on a clean Actions checkout.
set -euo pipefail
case "$1" in
  key)
    # Runtime GDScript is scanned afresh. Hash asset blobs, sidecars and
    # paths, plus any editor plugins that could affect generated resources.
    {
      git ls-files --stage -z -- . ':!*.gd' ':!*.md' ':!.github/**' || exit 1
      git ls-files --stage -z -- 'addons/**/*.gd'
    } |
      sha256sum | cut -d' ' -f1
    ;;
  pack)
    # Imported GLBs can reference extracted images outside .godot. Include
    # their generated import settings without overwriting tracked sources.
    git ls-files --others -z -- '*.png' '*.jpg' '*.jpeg' '*.webp' '*.import' > "$RUNNER_TEMP/godot-generated.list"
    tar -cf "$RUNNER_TEMP/godot-import.tar" .godot/imported --null -T "$RUNNER_TEMP/godot-generated.list"
    ;;
  restore)
    tar -xf "$RUNNER_TEMP/godot-import.tar"
    ;;
  *) exit 2 ;;
esac
