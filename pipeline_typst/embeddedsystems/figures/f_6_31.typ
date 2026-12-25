// 图 6.31 任务到处理器 π1、π2、π3 的映射
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 10cm, height: 10cm * 408 / 299, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(299, 408, wcm: 10)
  bg()
  // 处理器列标签
  txt(50, 30, $pi_1$, px: 20, style: "italic")
  txt(150, 30, $pi_2$, px: 20, style: "italic")
  txt(250, 30, $pi_3$, px: 20, style: "italic")
  // 纵向时间刻度 0..90
  for i in range(10) {
    let y = 60 + i * 35
    ln(10, y, 20, y, lw: 0.7)
    txt(0, y, str(i * 10), px: 14)
  }
  // 任务块（编号 + 位置）
  let blocks = (
    (110, 68, "1"), (160, 95, "2"), (110, 118, "5"), (220, 132, "4"),
    (160, 150, "3"), (110, 168, "7"), (220, 188, "6"), (220, 218, "8"),
    (165, 250, "9"), (165, 295, "10"),
  )
  for b in blocks {
    rect(b.at(0) - 18, b.at(1) - 14, b.at(0) + 18, b.at(1) + 14, fill: white, stroke: ink, lw: 0.8)
    txt(b.at(0), b.at(1), b.at(2), px: 16)
  }
  // 连接线
  pl(((110, 82), (160, 81)), lw: 0.7)
  pl(((160, 109), (110, 104)), lw: 0.7)
  pl(((160, 164), (220, 146)), lw: 0.7)
  pl(((220, 202), (165, 236)), lw: 0.7)
  pl(((165, 264), (165, 281)), lw: 0.7)
})
