# imzero_imgui [![Go Reference](https://pkg.go.dev/badge/github.com/stergiotis/imzero_imgui.svg)](https://pkg.go.dev/github.com/stergiotis/imzero_imgui) [![Go Report Card](https://goreportcard.com/badge/github.com/stergiotis/imzero_imgui)](https://goreportcard.com/report/github.com/stergiotis/imzero_imgui)

**ImZero1** — the imgui-based generation of the ImZero family. ImZero2 (egui-based, fffi2) will live in a separate repo.

CGO-free immediate-mode GUI for Go: bindings for [DearImGui](https://github.com/ocornut/imgui), [ImPlot](https://github.com/epezent/implot) and [ImColorTextEdit](https://github.com/BalazsJako/ImGuiColorTextEdit), transported to a native rendering backend through the **Frame-oriented Foreign Function Framework Interface** (FFFI).

## Installation
```
go get github.com/stergiotis/imzero_imgui
```

## Modules
<dl>
<dt>imgui</dt><dd>Go binding for DearImGui (core widgets, drawlist, knobs, coolbar, flamegraph, hexeditor, piemenu, spinner).</dd>
<dt>implot</dt><dd>Go binding for ImPlot, plus ports of the upstream demos.</dd>
<dt>imcolortextedit</dt><dd>Go binding for ImColorTextEdit.</dd>
<dt>nerdfont</dt><dd>Static and dynamic Nerd Font glyph tables and a generator command.</dd>
<dt>dto</dt><dd>Flatbuffer DTOs for graphics commands and input events crossing the FFFI boundary.</dd>
<dt>application</dt><dd>Skeleton for a CGO-free GUI client application.</dd>
<dt>demo</dt><dd>Demo programs exercising the bindings.</dd>
<dt>text, widgets, utils, wasm</dt><dd>Supporting helpers.</dd>
<dt>fffi</dt><dd>Runtime + compile-time machinery for the Frame-oriented Foreign Function Framework Interface. See <a href="fffi/EXPLANATION.md">fffi/EXPLANATION.md</a>.</dd>
<dt>codegen</dt><dd>CLI driving FFFI code generation, the IDL → Go/C++ pipeline, and Doxygen-driven imgui/implot scraping.</dd>
</dl>

## Companion projects
* [imzero_client_cpp](https://github.com/stergiotis/imzero_client_cpp) — C++ rendering backend (Skia) that consumes the GUI commands produced by this module.
* [boxer](https://github.com/stergiotis/boxer) — parent project; still provides the shared infrastructure this module imports (observability, semistructured/cbor, containers, logical, unsafeperf, config).

## Provenance
This repository was extracted from [boxer](https://github.com/stergiotis/boxer) using `git filter-repo`, preserving full per-file history for every file moved out. The corresponding cleanup landed on the boxer side as commit [`5484e08`](https://github.com/stergiotis/boxer/commit/5484e08).

## Build
A boxer-style build-tag file ships at the repo root (`tags`); pass it explicitly to `go build`/`go test`/`go vet`:
```
go build -tags="$(cat tags)" ./...
```

## Maturity
Alpha, incomplete test coverage, unstable, API may still change heavily.

## Contributing
Currently, no third-party contributions are accepted.

## License
The MIT License (MIT) 2023-2026 — [Panos Stergiotis](https://github.com/stergiotis/). See [LICENSE](LICENSE) for the full license text. [NOTICE](NOTICE) carries the project's attribution.
