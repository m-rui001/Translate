// 图 2.67 VHDL 实体声明与多个体系结构
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 239 / 1027, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1027, 239, wcm: 14)
  bg()
  rect(255, 18, 745, 70, fill: white, stroke: ink, lw: 0.9)
  txt(500, 44, [entity declaration], px: 22)
  let boxes = (
    (38, 150, 205, 208, "architecture 1"),
    (240, 150, 408, 208, "architecture 2"),
    (445, 150, 612, 208, "architecture 3"),
    (650, 150, 720, 208, "..."),
  )
  for b in boxes {
    rect(b.at(0), b.at(1), b.at(2), b.at(3), fill: white, stroke: ink, lw: 0.9)
    txt((b.at(0) + b.at(2)) / 2, (b.at(1) + b.at(3)) / 2, b.at(4), px: 21)
    // 顶部实体声明到底部体系结构的斜箭头（先竖后斜）
    let cx = (b.at(0) + b.at(2)) / 2
    pl(((cx, 70), (cx, 110), (cx, 126)), lw: 0.9)
    arr(cx, 112, cx, 148, lw: 0.9, scale: 0.4)
  }
  // 实体声明底部向左右分叉的横线
  ln(255, 110, 745, 110, lw: 0.9)
})
