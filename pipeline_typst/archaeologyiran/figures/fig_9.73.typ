// =====================================================================
// 图 9.73 —— Grave 1 / Grave 2（Trench 4）陶器剖面组合
// 原图：figures/fig_9.73.jpg（484×712）
// 上半 Grave 1, Trench 4：a–j 器形剖面（左侧轮廓/右侧黑色实心剖面）；
// 下半 Grave 2, Trench 4：a–o。每件按原图排列，附 0–10 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 484
#let H = 712
#let u = 10.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let fill = rgb("#d9d9d9")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 1.0pt)

// 器形剖面：右半实心黑，左半轮廓；cx 为轴线，y 为口沿
#let vessel(cx, y, w, h, kind: "碗", lab: "", lx: -1, ly: 0) = {
  let hw = w / 2
  let pts = if kind == "碗" { ((0, 0), (hw, 4), (hw * 0.82, h * 0.7), (hw * 0.35, h), (0, h)) }
    else if kind == "罐" { ((0, 0), (hw * 0.5, 2), (hw * 0.55, h * 0.12), (hw, h * 0.35), (hw * 0.9, h * 0.8), (hw * 0.45, h), (0, h)) }
    else if kind == "杯" { ((0, 0), (hw, 2), (hw * 0.9, h * 0.78), (hw * 0.5, h), (0, h)) }
    else { ((0, 0), (hw * 0.7, 2), (hw * 0.6, h * 0.08), (hw, h * 0.3), (hw * 0.95, h * 0.75), (hw * 0.55, h), (0, h)) }
  // 轮廓左半
  let left = pts.map(p => (cx - p.at(0), y + p.at(1)))
  draw.line(..left.map(((x, yy)) => P(x, yy)), stroke: lw)
  // 实心剖面右半（黑色粗线）
  let right = pts.map(p => (cx + p.at(0), y + p.at(1)))
  draw.line(..right.map(((x, yy)) => P(x, yy)), stroke: (paint: ink, thickness: 3.4pt))
  // 口沿横线
  draw.line(P(cx - hw, y + 3), P(cx + hw, y + 3), stroke: thin)
  if lab != "" { draw.content(P(cx + lx * hw - 2, y + h * 0.55 + ly), text(size: 7.0pt)[#lab], anchor: "east") }
}
// 比例尺
#let sb(x, y) = {
  draw.line(P(x, y), P(x + 22, y), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(3) { draw.line(P(x + i * 11, y), P(x + i * 11, y + 5), stroke: thin) }
  draw.content(P(x + 22, y - 4), text(size: 4.8pt)[cm], anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= Grave 1, Trench 4 =================
  draw.content(P(14, 12), text(size: 8.2pt)[墓 1, 探沟 4], anchor: "west")

  // 左列 a,b,c：叠置碗/杯
  vessel(62, 20, 72, 30, kind: "碗", lab: "a")
  vessel(62, 52, 68, 36, kind: "碗", lab: "b")
  vessel(62, 92, 66, 44, kind: "杯", lab: "c")
  // 中列 d,e,f：高杯
  vessel(212, 22, 56, 38, kind: "杯", lab: "d")
  vessel(212, 62, 70, 40, kind: "碗", lab: "e")
  vessel(212, 104, 72, 42, kind: "罐", lab: "f")
  // 右列 g,h,i,j：大罐
  vessel(392, 28, 58, 26, kind: "碗", lab: "g")
  vessel(392, 58, 68, 26, kind: "碗", lab: "h")
  vessel(392, 86, 88, 58, kind: "罐", lab: "i")
  vessel(392, 146, 80, 30, kind: "罐", lab: "j")
  // 比例尺
  sb(10, 168)

  // ================= Grave 2, Trench 4 =================
  draw.content(P(14, 196), text(size: 8.2pt)[墓 2, 探沟 4], anchor: "west")

  // 第一组左：大罐 a + 内罐 b
  vessel(62, 212, 96, 120, kind: "罐", lab: "a", lx: -1, ly: 68)
  vessel(62, 246, 56, 72, kind: "罐", lab: "b", lx: -1, ly: 36)
  // 中：大罐 c
  vessel(236, 212, 92, 138, kind: "罐", lab: "c", lx: -1, ly: 80)
  // 右：d,e,f,g
  vessel(392, 212, 50, 38, kind: "杯", lab: "d")
  vessel(392, 254, 56, 30, kind: "碗", lab: "e")
  vessel(392, 288, 68, 52, kind: "罐", lab: "g")
  vessel(392, 340, 72, 40, kind: "罐", lab: "f")
  // 第二组左：h,i
  vessel(62, 372, 76, 38, kind: "碗", lab: "h")
  vessel(62, 414, 70, 42, kind: "杯", lab: "i")
  // 中：j,k,l,m,n,o
  vessel(236, 366, 78, 36, kind: "碗", lab: "j")
  vessel(236, 406, 72, 44, kind: "杯", lab: "k")
  vessel(236, 452, 78, 40, kind: "碗", lab: "m")
  vessel(236, 496, 74, 46, kind: "杯", lab: "l")
  // 右下
  vessel(392, 392, 58, 44, kind: "罐", lab: "n")
  vessel(392, 442, 68, 34, kind: "碗", lab: "o")
  vessel(392, 480, 70, 40, kind: "杯", lab: "o")
  // 比例尺
  sb(10, 560)
})