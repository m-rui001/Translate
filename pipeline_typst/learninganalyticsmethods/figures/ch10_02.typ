// 图 10.2 一次学习时段内状态序列、活动类型编码与演员表。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 15cm, height: 15cm*760/980, margin: 0pt)
#let W=980.0
#let H=760.0
#let u=15.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(15.0, 15.0*H/W)
  let cols=(rgb(58,108,177),rgb(130,203,130),rgb(247,243,154),rgb(251,192,136),rgb(192,176,215),rgb(223,126,11),rgb(116,129,11))
  // 顶部两行状态条
  let bars=((y:30.0, segs:((0,2.3,0),(2.3,2.8,3),(2.8,3.8,1),(3.8,5.8,2),(5.8,7.6,0),(7.6,8.1,4))),
            (y:100.0, segs:((0,2.3,0),(2.3,3.2,2),(3.2,5.2,4),(5.2,5.3,5),(5.3,6.6,0),(6.6,7.5,6),(7.5,8.0,1))))
  for b in bars {
    for (a, z, ci) in b.segs {
      rect(P(40 + a*80.0, b.y), P(40 + z*80.0, b.y + 55.0), fill: cols.at(ci), stroke: 1pt + black)
    }
    T(P(25, b.y + 28.0), text(size: 12pt)[State], anchor: "east")
  }
  for k in range(1, 8) {
    T(P(40 + k*80.0, 175.0), text(size: 12pt)[#k], anchor: "center")
  }
  // 弯曲箭头
  line(P(45, 140), P(45, 250), P(85, 280), stroke: 1.2pt + black)
  T(P(70, 225), text(size: 11pt)[Layla session 1:], anchor: "east")
  // 下方活动条
  let segs=((0,1.1,cols.at(0),"日历"),(1.1,2.1,cols.at(4),"讲座"),(2.1,4.4,cols.at(3),"作业"),(4.4,5.7,cols.at(1),"作业"),(5.7,7.1,cols.at(0),"讲座"),(7.1,8.0,cols.at(0),"视频"))
  for (a, z, c, lab) in segs {
    rect(P(40 + a*80.0, 255.0), P(40 + z*80.0, 295.0), fill: c, stroke: 0.8pt + white)
    T(P(40 + (a + z)/2*80.0, 330.0), text(size: 9pt)[#lab], anchor: "center")
  }
  // 演员表
  let rows=(("Layla session 1",("日历","讲座","作业","作业","作业","视频")),
    ("Sophie session1",("日历","讲座","作业","作业","作业","作业")),
    ("Carmen session1",("讲座","视频","作业")),
    ("Layla session2",("讲座","视频","讲座","作业")))
  T(P(40, 400), text(size: 12pt, weight: "bold")[Actor], anchor: "west")
  T(P(240, 400), text(size: 12pt, weight: "bold")[Scheduled], anchor: "west")
  T(P(560, 400), text(size: 12pt, weight: "bold")[积极型], anchor: "west")
  for (ri, r) in rows.enumerate() {
    let y=440.0 + ri*62.0
    line(P(30, y + 46.0), P(960, y + 46.0), stroke: 0.4pt + luma(120))
    T(P(40, y + 15.0), text(size: 10pt)[#r.at(0)], anchor: "west")
    for (ci, lab) in r.at(1).enumerate() {
      T(P(240 + ci*70.0, y + 15.0), text(size: 8.5pt)[#lab], anchor: "center")
    }
    for ci in range(0, 3) {
      T(P(620 + ci*80.0, y + 15.0), text(size: 8.5pt)[#r.at(1).at(calc.min(ci, r.at(1).len() - 1))], anchor: "center")
    }
  }
})
