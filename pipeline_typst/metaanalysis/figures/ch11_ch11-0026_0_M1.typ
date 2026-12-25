// ============================================================
// 图 11.2 结构方程模型路径图 M1 示例（矩阵形式）
// 原图：ch11_ch11-0026_0_M1.png（327×225，透明底）
// 行/列标为 x、y，矩阵元素为 i̇ 的双下标记法。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 327
#let H = 225
#let k = kit(W, H, wcm: 5.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 5.0cm, height: 5.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列标签与行标签
  txt(112, 34, [$x$], size: 13pt)
  txt(238, 34, [$y$], size: 13pt)
  txt(38, 112, [$x$], size: 13pt)
  txt(38, 180, [$y$], size: 13pt)
  // 矩阵方括号
  let bl = 76
  let br = 302
  ln((bl + 10, 72), (bl, 72), stroke: st(ink, 1.2pt))
  ln((bl, 72), (bl, 202), stroke: st(ink, 1.2pt))
  ln((bl, 202), (bl + 10, 202), stroke: st(ink, 1.2pt))
  ln((br - 10, 72), (br, 72), stroke: st(ink, 1.2pt))
  ln((br, 72), (br, 202), stroke: st(ink, 1.2pt))
  ln((br, 202), (br - 10, 202), stroke: st(ink, 1.2pt))
  // 矩阵元素
  txt(115, 110, [$dot(i)_(x,x)$], size: 13pt)
  txt(238, 110, [$dot(i)_(x,y)$], size: 13pt)
  txt(115, 180, [$dot(i)_(y,x)$], size: 13pt)
  txt(238, 180, [$dot(i)_(y,y)$], size: 13pt)
})
