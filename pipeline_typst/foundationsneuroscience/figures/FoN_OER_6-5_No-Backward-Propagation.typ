// ============================================================
//  图：动作电位不能反向传播（FoN_OER_6-5_No-Backward-Propagation，1281x~500）
//  上：静息、下降相、上升相时通道状态（蓝色通道失活门、绿色通道）；
//  下：轴突与髓鞘，动作电位只能向前传播，不能后退。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 通道状态小图：state "rest" / "falling" / "rising"
#let chan-panel(x0, y0, title, state) = {
  T(P(x0 + 90, y0), title, size: 15pt)
  draw.rect(P(x0, y0 + 20), P(x0 + 180, y0 + 140), fill: white, stroke: 1.8pt + black)
  // 脂双层（两层蓝头）
  for i in range(9) {
    let x = x0 + 15 + i * 18
    draw.circle(P(x, y0 + 60), radius: 0.035, fill: rgb("#8a9ae0"), stroke: 0.6pt + black)
    draw.circle(P(x, y0 + 120), radius: 0.035, fill: rgb("#8a9ae0"), stroke: 0.6pt + black)
  }
  // 蓝色通道（左）
  let byl = if state == "rising" { rgb("#3a6ad0") } else { rgb("#4a5ab0") }
  draw.rect(P(x0 + 50, y0 + 45), P(x0 + 80, y0 + 135), radius: 0.06, fill: byl, stroke: 1.6pt + black)
  draw.rect(P(x0 + 58, y0 + 55), P(x0 + 76, y0 + 125), radius: 0.04, fill: white, stroke: 1.4pt + black)
  if state == "rest" {
    // 关闭门（白色小块）
    draw.rect(P(x0 + 60, y0 + 90), P(x0 + 76, y0 + 104), fill: white, stroke: 1.4pt + black)
  } else if state == "falling" {
    // 失活球（粉紫色）
    draw.circle(P(x0 + 68, y0 + 112), radius: 0.05, fill: rgb("#c060a0"), stroke: 1.4pt + black)
    draw.line(P(x0 + 68, y0 + 112), P(x0 + 68, y0 + 70), stroke: 2pt + black)
  } else {
    // 开放（空）
    draw.line(P(x0 + 58, y0 + 85), P(x0 + 76, y0 + 85), stroke: 1.6pt + black)
  }
  // 绿色通道（右，钾）
  draw.rect(P(x0 + 110, y0 + 45), P(x0 + 140, y0 + 135), radius: 0.06, fill: rgb("#3a9a5a"), stroke: 1.6pt + black)
  draw.rect(P(x0 + 118, y0 + 55), P(x0 + 136, y0 + 125), radius: 0.04, fill: white, stroke: 1.4pt + black)
  draw.rect(P(x0 + 120, y0 + 88), P(x0 + 136, y0 + 102), fill: rgb("#3a9a5a"), stroke: 1.4pt + black)
  // 下方引线（放大指示）
  draw.line(P(x0 + 40, y0 + 140), P(x0 + 60, y0 + 185), stroke: 1.6pt + black)
  draw.line(P(x0 + 140, y0 + 140), P(x0 + 120, y0 + 185), stroke: 1.6pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  chan-panel(120, 30, [静息], "rest")
  chan-panel(480, 30, [下降相], "falling")
  chan-panel(840, 30, [上升相], "rising")

  // ---------- 轴突 ----------
  // 绿色轴突
  draw.rect(P(60, 215), P(980, 260), fill: rgb("#3a9a5a"), stroke: 2pt + black)
  T(P(150, 240), [轴突], size: 15pt)
  // 髓鞘（灰色圆角块，两端与中间）
  for (x, w) in ((20, 90), (320, 190), (560, 190)) {
    draw.rect(P(x, 200), P(x + w, 275), radius: 0.2, fill: rgb("#8a8a8a"), stroke: 2pt + black)
  }
  T(P(415, 240), [髓鞘], size: 15pt)
  // 郎飞结小竖线（通道位置）
  for x in (210, 530, 790) {
    draw.line(P(x, 230), P(x, 240), stroke: 3pt + black)
    draw.line(P(x + 10, 230), P(x + 10, 240), stroke: 3pt + black)
  }
  // 动作电位波形（右侧小图）
  draw.bezier(P(980, 280), P(1000, 280), P(985, 285), P(995, 283), stroke: 2pt + black)
  draw.bezier(P(1000, 280), P(1010, 200), P(1003, 240), P(1007, 215), stroke: 2pt + black)
  draw.bezier(P(1010, 200), P(1020, 300), P(1015, 240), P(1018, 280), stroke: 2pt + black)
  draw.bezier(P(1020, 300), P(1030, 280), P(1022, 305), P(1027, 290), stroke: 2pt + black)
  draw.bezier(P(1030, 280), P(1045, 280), P(1035, 285), P(1042, 283), stroke: 2pt + black)

  // 向前传播箭头
  draw.line(P(40, 380), P(900, 380), stroke: 2.4pt + black)
  draw.line(P(900, 380), P(870, 360), stroke: 2.4pt + black)
  draw.line(P(900, 380), P(870, 400), stroke: 2.4pt + black)
  T(P(230, 420), [动作电位传导], size: 15pt)
  // 向后箭头 + 禁止符号
  draw.line(P(660, 350), P(470, 350), stroke: 2.4pt + black)
  draw.line(P(470, 350), P(500, 330), stroke: 2.4pt + black)
  draw.line(P(470, 350), P(500, 370), stroke: 2.4pt + black)
  draw.circle(P(560, 350), radius: 0.16, fill: none, stroke: 3pt + rgb("#c0302a"))
  draw.line(P(535, 365), P(585, 335), stroke: 3pt + rgb("#c0302a"))
  T(P(530, 470), [不能向后传播], size: 16pt)
  // 波形在禁行箭头右
  draw.bezier(P(700, 350), P(715, 350), P(705, 355), P(712, 353), stroke: 2pt + black)
  draw.bezier(P(715, 350), P(722, 300), P(717, 330), P(720, 315), stroke: 2pt + black)
  draw.bezier(P(722, 300), P(730, 360), P(726, 330), P(728, 350), stroke: 2pt + black)
  draw.bezier(P(730, 360), P(745, 350), P(733, 365), P(740, 355), stroke: 2pt + black)
})
