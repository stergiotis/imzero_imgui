#!/bin/bash
set -e
set -o pipefail
here=$(dirname "$(readlink -f "$BASH_SOURCE")")
cd "$here"

cd ".."
outfile="./imcolortextedit/api.out.go"
rm -f "$outfile"

mkdir -p "$IMZERO_CPP_BINDING_DIR/imcolortextedit"
./build.sh
./main generateFffiCode --idlBuildTag fffi_idl_code \
	                --idlPackagePattern github.com/stergiotis/imzero_imgui/imcolortextedit \
	                --goOutputFile "$outfile" \
	                --interfaceOutputFile "imcolortextedit.interface.out.cbor" \
	                --funcProcIdOffset 3000 \
			            --goCodeProlog $'import "github.com/stergiotis/imzero_imgui/imgui"\n' \
			            --cppOutputFile "$IMZERO_CPP_BINDING_DIR/imcolortextedit/dispatch.h" 2>&1 | ./main cbor diag
cd "$here"
rm -f ../../imcolortextedit/*.out.go
rm -f ../../imcolortextedit/*.out.idl.go
mv -v ./*.out.go ../../imcolortextedit/ || true
mv -v ./*.out.idl.go ../../imcolortextedit/ || true
