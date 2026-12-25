// 图 5.31 正五边形的热流图：(a) 顶右一边等温 (b) 顶部两边等温
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16.02cm, height: 7.44cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1876
#let ph = 857
#let u = 16.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
// 五边形网格绘制：底边到顶部折线的同伦网格
#let pentagon(bl, br, left, top, right, iso-left: false, iso-right: true, rows: 16, cols: 15) = {
  // 上边界折线：left → top → right
  // 对参数 t∈[0,1]，沿底边与上边界分别插值
  let bottom(s) = (bl.at(0) + (br.at(0) - bl.at(0)) * s, bl.at(1))
  let topedge(s) = {
    if s < 0.5 {
      let q = s * 2
      (left.at(0) + (top.at(0) - left.at(0)) * q, left.at(1) + (top.at(1) - left.at(1)) * q)
    } else {
      let q = (s - 0.5) * 2
      (top.at(0) + (right.at(0) - top.at(0)) * q, top.at(1) + (right.at(1) - top.at(1)) * q)
    }
  }
  // 曲线族 1（红色，沿"竖向"连接底边与上边界）
  for j in range(0, cols + 1) {
    let s = j / cols
    let b = bottom(s)
    let tp = topedge(s)
    // 贝塞尔近似：控制点在中部略弯
    let pts = ()
    for i in range(0, 21) {
      let t = i / 20.0
      let x = b.at(0) + (tp.at(0) - b.at(0)) * t
      let y = b.at(1) + (tp.at(1) - b.at(1)) * t
      pts = pts + (P(x, y),)
    }
    draw.line(..pts, stroke: rgb("#c0262d") + 1.0pt)
  }
  // 曲线族 2（黑色，沿"横向"等温线）
  for i in range(1, rows) {
    let t = i / rows
    let pts = ()
    for j in range(0, 41) {
      let s = j / 40.0
      let b = bottom(s)
      let tp = topedge(s)
      let x = b.at(0) + (tp.at(0) - b.at(0)) * t
      let y = b.at(1) + (tp.at(1) - b.at(1)) * t
      // 等温线略微上凸
      let y2 = y - 10 * calc.sin(calc.pi * s) * (1 - t * 0.5)
      pts = pts + (P(x, y2),)
    }
    draw.line(..pts, stroke: 1.0pt)
  }
  // 外轮廓
  draw.line(P(bl.at(0), bl.at(1)), P(left.at(0), left.at(1)), P(top.at(0), top.at(1)), P(right.at(0), right.at(1)), P(br.at(0), br.at(1)), P(bl.at(0), bl.at(1)), stroke: 1.2pt)
  // 等温边（粗黑）
  draw.line(P(top.at(0), top.at(1)), P(right.at(0), right.at(1)), P(br.at(0), br.at(1)), P(bl.at(0), bl.at(1)), stroke: 4.2pt)
  if iso-left {
    draw.line(P(left.at(0), left.at(1)), P(top.at(0), top.at(1)), stroke: 4.2pt)
  }
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 左图 (a) 顶右一边等温
  pentagon((365, 795), (810, 795), (250, 460), (590, 105), (905, 420), iso-left: false, iso-right: true)
  L(590, 840, [a. 右上边绝热], size: 13pt)
  // 右图 (b) 顶部两边等温
  pentagon((1425, 795), (1645, 795), (1330, 470), (1500, 120), (1705, 430), iso-left: true, iso-right: true, rows: 14, cols: 12)
  L(1500, 840, [b. 两顶边等温], size: 13pt)
})
