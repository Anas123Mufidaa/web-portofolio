#!/bin/sh
set -eu
if [ -x .fvm/flutter_sdk/bin/dart ]; then
  export PATH="$PWD/.fvm/flutter_sdk/bin:$PATH"
fi
dart pub global run jaspr_cli:jaspr "$@"
if [ "$1" = build ]; then dart run tool/finalize.dart; fi
