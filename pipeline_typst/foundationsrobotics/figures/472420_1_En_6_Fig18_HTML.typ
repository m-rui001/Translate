// 图 6.18  机器人类型对平均任务难度的主效应
// 原图 886×760
#import "_kit.typ": *
#fig(886, 760, wcm: 11, h => {
  let (P, rect, txt, ln) = (h.P, h.rect, h.txt, h.ln)
  let bgc = rgb("#ebebeb")
  let purple = rgb("#5d3a6e")
  let sans = "Arial"
  let X0 = 90
  let X1 = 750
  let Y0 = 10
  let B = 665
  rect(X0, Y0, X1, B, fill: bgc, stroke: none)
  let Y(v) = B - (v - 1) * (610 / 6)
  for v in range(2, 8) {
    ln((X0, Y(v)), (X1, Y(v)), stroke: st(white, 1.4pt))
  }
  // 两根柱：UAV 4.74（误差 2.9–6.6）、UGV 4.76（误差 3.1–6.4）
  let bars = ((150, 405, 4.74, 2.90, 6.60), (430, 685, 4.76, 3.10, 6.42))
  for (x0, x1, h, lo, hi) in bars {
    rect(x0, Y(h), x1, B, fill: purple, stroke: st(purple, 2.4pt))
    let cx = (x0 + x1) / 2
    ln((cx, Y(lo)), (cx, Y(hi)), stroke: st(ink, 1.8pt))
    ln((cx - 38, Y(lo)), (cx + 38, Y(lo)), stroke: st(ink, 1.8pt))
    ln((cx - 38, Y(hi)), (cx + 38, Y(hi)), stroke: st(ink, 1.8pt))
  }
  // 刻度
  for v in range(1, 8) {
    txt(78, Y(v) + 6, str(v), size: 12pt, anchor: "east", font: sans)
  }
  txt(277, 712, [无人机], size: 14pt, font: sans)
  txt(557, 712, [地面无人车], size: 14pt, font: sans)
  txt(420, 748, [机器人类型], size: 14pt, weight: "bold", font: sans)
  txt(32, 340, [平均任务难度], size: 14pt, angle: -90deg, weight: "bold", font: sans)
})
