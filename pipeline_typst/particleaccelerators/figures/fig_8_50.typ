// 图 8.50  平方根相空间尺寸 sqrt(β·ε) 随 s 的变化：漂移段平台与偶极子处色散尖峰
// 原图 1069×742 px，单面板 gnuplot 图（红色偶极子带）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.72cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let W = 1069
#let H = 742
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 105
  let x1 = 950
  let y0 = 45
  let y1 = 640
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(s) = x0 + s / 20 * (x1 - x0)
  let ym(v) = y1 - (v - 0.0445) / 0.0045 * (y1 - y0)
  for i in (0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i), y1 + 20), anchor: "center", text(size: 8pt)[#i])
  }
  for (v, lab) in ((0.0445, "0.0445"), (0.0450, "0.045"), (0.0455, "0.0455"), (0.0460, "0.046"), (0.0465, "0.0465")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 10, ym(v)), anchor: "east", text(size: 8pt)[#lab])
  }
  // 红色偶极子带（4 个偶极子段）
  for k in range(0, 4) {
    let a = 1.6 + k * 5.0
    let b = a + 2.2
    draw.rect(P(xm(a), y0), P(xm(b), y1), fill: rgb("#fbe4e4"), stroke: none)
  }
  // 曲线（上支）：偶极子内回到 ~0.0455，边缘尖峰上冲超出画框
  let upper = range(0, 500).map(i => {
    let s = i / 499 * 20
    let inDip = calc.rem(s - 1.6, 5.0) < 2.2 or calc.rem(s - 1.6, 5.0) < 0
    let edgeDist = calc.min(calc.abs(calc.rem(s - 1.6, 5.0)), calc.abs(calc.rem(s - 1.6, 5.0) - 2.2))
    let v = if inDip { 0.0451 + 0.00025 * calc.sin(s * 3) } else { 0.04505 + 0.0002 * calc.cos(s * 1.4) }
    if edgeDist < 0.06 { v = v + 0.0018 * (1 - edgeDist / 0.06) }
    P(xm(s), ym(calc.min(0.0469, v)))
  })
  draw.line(..upper, stroke: (paint: blk, thickness: 0.65pt))
  // 下支（虚线）
  let lower = range(0, 500).map(i => {
    let s = i / 499 * 20
    let m = calc.rem(s - 1.6, 5.0)
    let inDip = m < 2.2
    let edgeDist = calc.min(calc.abs(m), calc.abs(m - 2.2))
    let v = if inDip { 0.0446 + 0.00025 * calc.sin(s * 2.5) } else { 0.04462 + 0.00015 * calc.cos(s * 1.8) }
    if edgeDist < 0.06 { v = v - 0.0016 * (1 - edgeDist / 0.06) }
    P(xm(s), ym(calc.max(0.0440, v)))
  })
  draw.line(..lower, stroke: (paint: blk, thickness: 0.6pt, dash: "dashed"))
  draw.content(P(527, 690), anchor: "center", text(size: 11pt)[$s$ (m)])
  draw.content(P(38, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[$sqrt(beta epsilon)$ (m)]))
  draw.content(P(520, 24), anchor: "center", text(size: 9pt)[Zgoubi: Spop  13-10-2023])
})
