// 图 2.7 呼叫答录机的消息时序图
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 602 / 752, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(752, 602, wcm: 14)
  bg()
  let sc = rgb("#444444")

  // 三条生命线
  for (x, lab) in ((95, "Caller"), (340, "Phone"), (600, "Answering\nmachine")) {
    rect(x - 55, 8, x + 55, 52, fill: white, stroke: sc, lw: 0.6)
    txt(x, 30, lab, px: 15)
    ln(x, 52, x, 560, stroke: rgb("#888888"), lw: 0.6, dash: (4pt, 3pt))
  }
  // 底部绿色运行区间
  rect(265, 532, 675, 562, fill: rgb("#e8f6e8"), stroke: rgb("#2ca02c"), lw: 0.6)
  txt(470, 547, [Calling an answering machine], px: 15)

  // Caller -> Phone: 拨号与通话
  arr(140, 92, 290, 92, lw: 0.8, scale: 0.4)
  txt(215, 80, [type numbers], px: 14)
  arr(140, 420, 290, 420, lw: 0.8, scale: 0.4)
  txt(215, 408, [return hand-set], px: 14)

  // Phone -> Answering machine: 呼叫建立
  arr(395, 135, 550, 135, lw: 0.8, scale: 0.4)
  txt(472, 122, [signal call], px: 14)
  arr(550, 175, 395, 175, lw: 0.8, scale: 0.4)
  txt(472, 162, [signal pick-up], px: 14)

  // 应答机内部流程：欢迎语、哔声、录音、结束
  let am(y, lab, dir: "right") = {
    if dir == "right" { arr(395, y, 550, y, lw: 0.8, scale: 0.4) } else { arr(550, y, 395, y, lw: 0.8, scale: 0.4) }
    txt(472, y - 12, lab, px: 14)
  }
  am(235, [welcome], dir: "right")
  am(285, [beep], dir: "left")
  am(335, [transmit beep], dir: "right")
  am(375, [transmit voice mail], dir: "right")
  am(465, [signal end of call], dir: "right")
  txt(260, 280, [wait], px: 14)
})
