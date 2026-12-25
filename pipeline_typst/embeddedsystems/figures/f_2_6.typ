// 图 2.6 电话答录机用例图（Owner 与各用例）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 421 / 748, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(748, 421, wcm: 14)
  bg()
  // 左侧小人（Owner）
  circ(42, 100, 16, fill: white, lw: 0.8)
  ln(42, 116, 42, 160, lw: 0.8)
  ln(42, 127, 16, 148, lw: 0.8)
  ln(42, 127, 68, 148, lw: 0.8)
  ln(42, 160, 22, 192, lw: 0.8)
  ln(42, 160, 62, 192, lw: 0.8)
  txt(42, 215, [Owner], px: 17)

  // 右侧六个用例椭圆
  let cases = (
    (360, 55, 125, 30, "Play next message"),
    (360, 125, 125, 30, "Erase last message"),
    (360, 195, 125, 30, "Erase all messages"),
    (360, 265, 135, 30, "Turn answering machine on"),
    (360, 335, 135, 30, "Turn answering machine off"),
    (360, 400, 150, 28, "Welcome+beep+voice mail"),
  )
  for c in cases {
    ell(c.at(0), c.at(1), c.at(2), c.at(3), fill: white, lw: 0.7)
    txt(c.at(0), c.at(1), c.at(4), px: 14)
  }
  // 从 Owner 指向各用例的箭头
  arr(70, 100, 232, 55, lw: 0.8, scale: 0.4)
  arr(70, 118, 234, 125, lw: 0.8, scale: 0.4)
  arr(70, 136, 234, 195, lw: 0.8, scale: 0.4)
  arr(70, 154, 224, 262, lw: 0.8, scale: 0.4)
  arr(70, 170, 224, 335, lw: 0.8, scale: 0.4)
  // 最后一个用例由语义连线（从下方引出）
  pl(((45, 195), (50, 400), (208, 400)), lw: 0.8)
  arr(204, 400, 210, 400, lw: 0.8, scale: 0.4)
})
