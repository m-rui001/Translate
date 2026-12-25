// ============================================================
// 图 9-5 的英文图注残段（3 行，原图裁切所得）
// 说明 450 nm 入射光下铝的折射率与消光系数，以及 Schlick–Lazányi 参数。
// ============================================================
#set page(width: 1354pt, height: 146pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1354, 146), fill: white, stroke: none)
  let base(body) = text(font: ("Times New Roman", "Noto Serif SC"), size: 27pt, style: "italic", body)
  draw.content(P(8, 24), anchor: "west", base[#text(fill: rgb(0, 120, 190))[cyan]. At a wavelength of 450 nm for incident light, aluminum has refractive index η = 0.61722])
  draw.content(P(8, 66), anchor: "west", base[and extinction coefficient κ = 5.3031. The Schlick–Lazányi approximation was computed using])
  draw.content(P(8, 108), anchor: "west", base[α = 6 and a = 1.136 (as in Hoffman #text(fill: rgb(0, 120, 190))[[2]]). Note that because the graph shows data for a specific])
})
