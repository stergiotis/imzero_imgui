//go:build !bootstrap

package demo

import "github.com/stergiotis/imzero_imgui/imcolortextedit/demo"

func MakeRenderImColorTextDemo() func() {
	return demo.MakeColorTextEditDemo()
}
