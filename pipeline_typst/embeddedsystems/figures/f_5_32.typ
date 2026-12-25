// 图 5.32 六种配置的帕累托最优设计点（时间-收益散点）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 218 / 756, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(756, 218, wcm: 14)
  bg()
  // 坐标轴
  arr(90, 170, 700, 170, lw: 0.9, scale: 0.35)
  arr(90, 170, 90, 20, lw: 0.9, scale: 0.3)
  txt(700, 192, [Time [ms]], px: 20)
  // 纵轴刻度 390..430
  for i in range(5) {
    let y = 155 - i * 30
    txt(74, y, str(390 + i * 10), px: 16)
  }
  for i in range(7) {
    let x = 120 + i * 70
    ln(x, 166, x, 174, lw: 0.7)
    txt(x, 192, str(25 + i), px: 16)
  }
  txt(300, 50, [Configuration 3], px: 18)
  // 六个配置点
  let pts = (
    ("6", 140, 70),
    ("5", 250, 80),
    ("4", 320, 96),
    ("3", 380, 112),
    ("2", 440, 128),
    ("1", 520, 112),
  )
  for p in pts {
    circ(p.at(1), p.at(2), 5, fill: blue, stroke: none)
    txt(p.at(1) - 14, p.at(2) - 14, p.at(0), px: 16)
  }
  txt(400, 58, [Pareto-optimal design points], px: 18)
  pl(((140, 70), (250, 80), (320, 96), (380, 112), (440, 128)), stroke: blue, lw: 0.8, dash: (4pt, 3pt))
})
