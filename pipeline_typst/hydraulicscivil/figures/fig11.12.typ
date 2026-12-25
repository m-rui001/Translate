// =====================================================================
// 图 11.12 —— 泵特性曲线与特性曲线场示例
// 原图：figures/fig11.12.png（1206×414）
// 左：泵曲线与管道特性曲线的交点（工作点）；右：多转速泵曲线族、等效率线
// 与工作范围。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1206
#let H = 414
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dash-pat = (5pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左图 ----------------
  draw.line(P(85, 368), P(85, 45), stroke: st(ink, 1.6pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  draw.line(P(85, 368), P(555, 368), stroke: st(ink, 1.6pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(40, 50, [$H_p$], size: 14pt)
  txt(40, 150, [$H_0$], size: 14pt)
  txt(32, 238, [$H_"geo"$], size: 14pt)
  txt(552, 356, [$Q$], size: 14pt)

  // 泵特性曲线（向右下弯曲）
  curve(((85, 160), (150, 168), (230, 190), (300, 230), (355, 280), (395, 330), (410, 368)),
    stroke: st(ink, 1.6pt))
  // 管道特性曲线（先缓后陡上升）
  curve(((85, 235), (150, 225), (210, 212), (290, 195), (360, 170), (420, 150), (480, 138), (535, 128)),
    stroke: st(ink, 1.6pt))
  // 工作点
  draw.circle(P(290, 208), radius: 17 * u, fill: white, stroke: st(ink, 1.5pt))
  draw.line(P(85, 228), P(420, 228), stroke: st(ink, 1.2pt, dash: dash-pat))
  draw.line(P(290, 225), P(290, 368), stroke: st(ink, 1.2pt, dash: dash-pat))

  txt(425, 100, [管道], size: 14pt)
  txt(425, 132, [特性曲线], size: 14pt)
  txt(215, 268, [工作], size: 14pt)
  txt(215, 300, [点], size: 14pt)
  txt(452, 262, [泵], size: 14pt)
  txt(452, 294, [特性], size: 14pt)
  txt(452, 326, [曲线], size: 14pt)

  // ---------------- 右图 ----------------
  draw.line(P(690, 368), P(690, 40), stroke: st(ink, 1.6pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  draw.line(P(690, 368), P(1150, 368), stroke: st(ink, 1.6pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(640, 45, [$H_p$], size: 14pt)
  txt(655, 108, [$H_0$], size: 14pt)
  txt(640, 222, [$H_"geo"$], size: 14pt)
  txt(1125, 352, [$Q$], size: 14pt)

  // 五条泵特性曲线（不同转速）
  for (y0, x1) in ((120, 880), (150, 915), (175, 950), (198, 975), (220, 1000)) {
    curve(((690, y0), (760, y0 + 8), (820, y0 + 32), (860, y0 + 70),
      (x1 - 28, 330), (x1, 368)), stroke: st(ink, 1.5pt))
  }
  // 等效率椭圆（嵌套）
  for (cx, cy, rx, ry) in ((860, 200, 78, 55), (900, 215, 60, 42), (930, 228, 45, 28)) {
    let pts = ()
    for a in range(0, 360, step: 15) {
      pts.push(P(cx + rx * calc.cos(a * 1deg), cy + ry * calc.sin(a * 1deg)))
    }
    pts.push(P(cx + rx, cy))
    draw.line(..pts, stroke: st(ink, 1.3pt, dash: dash-pat), close: true)
  }
  // η 曲线（点线，自左上向下）
  curve(((800, 122), (840, 160), (900, 195), (960, 220), (1020, 235)),
    stroke: st(ink, 1.3pt, dash: (1pt, 3pt)))
  txt(905, 148, [$η$], size: 15pt)

  // 工作范围椭圆与文字
  let op = ()
  for a in range(0, 360, step: 15) {
    op.push(P(940 + 52 * calc.cos(a * 1deg), 222 + 24 * calc.sin(a * 1deg)))
  }
  op.push(P(992, 222))
  draw.line(..op, stroke: st(ink, 1.5pt), close: true)
  txt(1040, 195, [运行], size: 14pt)
  txt(1040, 230, [范围], size: 14pt)

  // H_NPSH 曲线（虚线）
  curve(((690, 355), (760, 350), (850, 342), (950, 332), (1040, 318), (1090, 300), (1120, 280)),
    stroke: st(ink, 1.3pt, dash: (5pt, 3pt)))
  txt(1105, 305, [$H_"NPSH"$], size: 14pt)
})
