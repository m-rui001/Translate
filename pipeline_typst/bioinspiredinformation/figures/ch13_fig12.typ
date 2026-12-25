// =====================================================================
//  图 ch13_fig12 —— 多通道 HRD 振荡器输出时域波形
//  (a) 6 路通道（O11…O33）电压在 0–6 s 内稳定振荡的包络带；
//  (b) 另一组 6 路通道波形；(c) 3×4 单元阵列拓扑示意
//  原图：figures/ch13_fig12.png（685×1069）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 1069, wcm: 12.0)
#let (P, rect, circle, txt, ln, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.u)
#set page(width: 12.0cm, height: 1069 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let colors = (rgb("#1f8aa0"), rgb("#2040a0"), rgb("#40a040"), rgb("#b0b020"), rgb("#c04040"), rgb("#8040a0"))

#let trace-panel(x0, y0, x1, y1, labels, offset) = {
  rect(x0, y0, x1, y1, fill: white, stroke: st(rgb("#aaaaaa"), 0.8pt))
  for (i, lab) in labels.enumerate() {
    let lx = x0 + 8 + i * 42
    rect(lx, y0 - 12, lx + 8, y0 - 5, fill: colors.at(calc.rem(i, 6)), stroke: none)
    txt(lx + 12, y0 - 9, lab, size: 6pt, anchor: "west")
  }
  for i in range(6) {
    let yy = y0 + (i + 0.5) * (y1 - y0) / 6
    let h = 4.5
    let col = colors.at(calc.rem(i + offset, 6))
    draw.rect(P(x0 + 2, yy - h), P(x1 - 2, yy + h), fill: col.lighten(20%), stroke: none)
    draw.line(P(x0 + 2, yy), P(x1 - 2, yy), stroke: st(col, 0.8pt))
  }
  for i in range(7) {
    let x = x0 + i / 6 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: st(ink, 0.6pt))
    txt(x, y1 + 12, [#i], size: 7pt)
  }
  txt((x0 + x1) / 2, y1 + 24, [时间（s）], size: 8pt)
  txt(x0 - 26, (y0 + y1) / 2, [电压（任意单位）], size: 8pt, angle: 90deg)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 1069), fill: white, stroke: none)

  // ================= (a) =================
  txt(60, 18, [(a)], size: 10pt)
  trace-panel(90, 46, 668, 176, ([O₁₃], [O₁₂], [O₁₁], [O₂₁], [O₂₂], [O₂₃]), 0)

  // ================= (b) =================
  txt(60, 258, [(b)], size: 10pt)
  trace-panel(90, 286, 668, 416, ([O₃₃], [O₃₂], [O₃₁], [O₁₁], [O₁₂], [O₁₃]), 2)

  // ================= (c) 第三组通道波形 =================
  txt(60, 520, [(c)], size: 10pt)
  trace-panel(90, 560, 668, 760, ([O₁₁], [O₁₂], [O₁₃], [O₂₁], [O₂₂], [O₂₃]), 4)
})
