//go:build !bootstrap

package demo

import (
	"github.com/stergiotis/imzero_imgui/dto"
	"github.com/stergiotis/imzero_imgui/imgui"
)

func MakeParagraphDemo() func() {
	return func() {
		imgui.PushIsParagraphText(dto.IsParagraphTextAlways)
		imgui.TextUnformatted("this is a paragraph text")
		imgui.PopIsParagraphText()
	}
}
