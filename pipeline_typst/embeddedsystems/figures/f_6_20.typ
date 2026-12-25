// 图 6.20 时间线上编号 1–17 的任务/事件序列
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 144 / 726, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(726, 144, wcm: 14)
  bg()
  // 主时间轴
  ln(20, 90, 700, 90, lw: 0.9)
  for i in range(1, 18) {
    let x = 30 + i * 38
    ln(x, 84, x, 96, lw: 0.8)
    txt(x, 108, str(i), px: 14)
  }
  txt(712, 90, $t$, px: 15, style: "italic")
  // 上方短横线与数字
  let segs = (
    (2, 3, 70), (3, 4, 56), (4, 5, 42), (5, 6, 30), (6, 7, 18),
    (7, 8, 52), (8, 9, 40), (9, 10, 64), (10, 11, 52), (11, 12, 40),
    (12, 13, 28), (13, 14, 16), (14, 15, 66), (15, 16, 50), (16, 17, 38),
  )
  for s in segs {
    let x1 = 30 + s.at(0) * 38
    let x2 = 30 + s.at(1) * 38
    pl(((x1, 90 - s.at(2)), (x2, 90 - s.at(2))), lw: 0.6)
    ln(x1 + 4, 90 - s.at(2), x1 + 4, 90 - s.at(2) - 8, lw: 0.5)
    ln(x2 - 4, 90 - s.at(2), x2 - 4, 90 - s.at(2) - 8, lw: 0.5)
  }
})
