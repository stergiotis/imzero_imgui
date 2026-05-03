//go:build !bootstrap

package demo

import (
	"github.com/stergiotis/imzero_imgui/application"
	"github.com/stergiotis/imzero_imgui/nerdfont/widget"
)

func MakeNerdfontDemo(app *application.Application) func() {
	return widget.MakeIconPickRender(app.IconFont)
}
