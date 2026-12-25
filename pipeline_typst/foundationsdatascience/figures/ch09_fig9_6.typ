// 图 9.6：(a) 带单个环的图（三个变量 A、B、C 与三个因子方框）；
//         (b) 展开后的链段（三个重叠椭圆囊括重复单元）
#set page(width: 16cm, height: 10.28cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 16pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 2086.0
#let PH = 1340.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#let box(x, y, s: 110) = draw.rect(P(x - s / 2, y - s / 2), P(x + s / 2, y + s / 2), stroke: 1.2pt, fill: white)
#let cnode(x, y, lab) = {
  draw.circle(P(x, y), radius: 88 * u, fill: white, stroke: 1.2pt)
  draw.content(P(x, y), anchor: "center", text(size: 16pt)[$#lab$])
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- (a) 单个环 ----------
  let A = (1085, 310)
  let B = (895, 465)
  let C = (1255, 465)
  // 三个因子方框
  box(1085, 55)
  box(630, 465)
  box(1525, 465)
  // 连线
  draw.line(P(1085, 110), P(A.at(0), A.at(1) - 88), stroke: 1.4pt)
  draw.line(P(A.at(0) - 60, A.at(1) + 70), P(B.at(0) + 60, B.at(1) - 70), stroke: 1.4pt)
  draw.line(P(A.at(0) + 60, A.at(1) + 70), P(C.at(0) - 60, C.at(1) - 70), stroke: 1.4pt)
  draw.line(P(B.at(0) + 88, B.at(1)), P(C.at(0) - 88, C.at(1)), stroke: 1.4pt)
  draw.line(P(685, 465), P(B.at(0) - 88, B.at(1)), stroke: 1.4pt)
  draw.line(P(C.at(0) + 88, C.at(1)), P(1470, 465), stroke: 1.4pt)
  // 变量圆
  cnode(..A, "A")
  cnode(..B, "B")
  cnode(..C, "C")

  draw.content(P(30, 640), anchor: "north-west", text(size: 14pt)[(a) 含单个环的图])

  // ---------- (b) 展开后的链段 ----------
  // 三个椭圆
  let centers = (370, 1043, 1716)
  for cx in centers {
    let pts = range(0, 65).map(i => {
      let t = i / 64 * 2 * calc.pi
      P(cx + 378 * calc.cos(t), 930 + 255 * calc.sin(t))
    })
    draw.line(..pts, close: true, stroke: 1.2pt, fill: none)
  }
  // 重复单元 A、B、C 与三个方框
  for cx in centers {
    box(cx - 210, 775)
    box(cx, 775)
    box(cx + 210, 775)
    draw.line(P(cx - 210, 830), P(cx - 210, 930 - 100), stroke: 1.4pt)
    draw.line(P(cx, 830), P(cx, 930 - 100), stroke: 1.4pt)
    draw.line(P(cx + 210, 830), P(cx + 210, 930 - 100), stroke: 1.4pt)
    cnode(cx - 210, 930, "A")
    cnode(cx, 930, "B")
    cnode(cx + 210, 930, "C")
  }
  // 单元之间的水平连线
  draw.line(P(centers.at(0) + 298, 930), P(centers.at(1) - 298, 930), stroke: 1.4pt)
  draw.line(P(centers.at(1) + 298, 930), P(centers.at(2) - 298, 930), stroke: 1.4pt)

  draw.content(P(30, 1240), anchor: "north-west", text(size: 14pt)[(b) 展开图的一段])
})
