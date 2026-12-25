// ============================================================
// 图 42-1：光谱渲染、三刺激反射率与三刺激照度公式 (42.1)
// 1530×213 像素。含下/上花括号标注。
// ============================================================
#set page(width: 1530pt, height: 213pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "en", size: 24pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1530, 213), fill: white, stroke: none)
  draw.content(P(120, 100), anchor: "center", text(size: 24pt)[$
    underbrace(integral_Λ r(λ) L_e(λ) overline(x)(λ) thin thin "d"λ, "spectral rendering") =
    underbrace(overline(r)(λ), "tristimulus reflectance") overbrace(L_e(λ) overline(x)(λ), "tristimulus illuminance")
  $])
  draw.content(P(1500, 110), anchor: "east", text(size: 23pt)[(42.1)])
})
