// 图 10.3 各会话状态序列及状态占比分布。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 13cm, height: 13cm*920/860, margin: 0pt)
#let W=860.0
#let H=920.0
#let u=13.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(13.0, 13.0*H/W)
  let cols=(rgb(58,108,177),rgb(130,203,130),rgb(247,243,154),rgb(251,192,136),rgb(192,176,215),rgb(247,142,190),rgb(223,126,11))
  // 上半部：每会话水平状态条
  for s in range(0, 10) {
    let y=28.0 + s*32.0
    T(P(78, y + 12), text(size: 7pt)[#(10 - s) th], anchor: "east")
    let st=0.0
    for k in range(0, 7) {
      let w=10.0 + calc.rem(s*7 + k*13, 20)*4.2
      rect(P(95 + st, y), P(95 + st + w, y + 26), fill: cols.at(calc.rem(k + s, 7)), stroke: none)
      st += w
    }
  }
  T(P(30, 20), text(size: 11pt)[students], anchor: "center", rot: 90deg)
  // 下半部：堆叠占比柱
  let bx0=120.0
  let bx1=790.0
  let by0=450.0
  let by1=840.0
  for k in range(1, 8) {
    let x=bx0 + (k - 1)/6.0*(bx1 - bx0)
    T(P(x, by1 + 30), text(size: 10pt)[#k], anchor: "center")
    let ws=(0.08,0.06,0.12,0.10,0.24,0.10,0.30)
    let acc=0.0
    for ci in range(0, 7) {
      let w=ws.at(calc.rem(ci + k, 7))
      rect(P(x - 42, by1 - acc*(by1 - by0)), P(x + 42, by1 - (acc + w)*(by1 - by0)), fill: cols.at(ci), stroke: none)
      acc += w
    }
  }
  T(P(55, (by0 + by1)/2), text(size: 10pt)[Rel. freq. (n=115)], anchor: "center", rot: 90deg)
  // 图例
  let labs=("作业","讲解","说明","讲座","练习","实践","视频")
  for (i, lab) in labs.enumerate() {
    let col=calc.quo(i, 3)
    let row=calc.rem(i, 3)
    rect(P(815 + col*0.1, 640 + row*36.0), P(830, 655 + row*36.0), fill: cols.at(i), stroke: none)
    T(P(836, 650 + row*36.0), text(size: 8pt)[#lab], anchor: "west")
  }
})
