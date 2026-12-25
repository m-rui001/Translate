// ============================================================
//  图：中枢模式发生器环路（FoN_OER_34-13_Central-Pattern-Generator-Circuit，1281x~500）
//  脊髓横切面：两侧屈肌运动神经元受兴奋性与抑制性中间神经元
//  组成的交互抑制网络控制，产生节律性交替输出。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let cellstar(x, y, kind) = {
  let (col, lab) = {
    if kind == "E" { (rgb("#e8a030"), [E]) }
    else if kind == "F" { (rgb("#e05030"), [F]) }
    else if kind == "I" { (rgb("#222222"), [−]) }
    else { (rgb("#4a9a6a"), [+]) }
  }
  draw.circle(P(x, y), radius: 0.11, fill: col, stroke: 1.4pt + black)
  T(P(x, y), lab, size: 7pt, fill: if kind == "I" { white } else { black })
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  // 脊髓轮廓
  draw.circle(P(220, 250), radius: (170 * u, 150 * u), fill: rgb("#d8d8d8"), stroke: 2.4pt + black)
  draw.circle(P(220, 170), radius: (40 * u, 34 * u), fill: rgb("#a8c0d0"), stroke: none)
  draw.circle(P(220, 330), radius: (45 * u, 40 * u), fill: rgb("#a8c0d0"), stroke: none)
  draw.line(P(220, 110), P(220, 200), stroke: 2pt + black)
  draw.line(P(220, 300), P(220, 390), stroke: 2pt + black)

  // 环路（左右对称）：
  // 左侧兴奋性中间神经元 -> 右侧抑制性；左侧抑制性 -> 左运动神经元
  cellstar(180, 250, "X")
  cellstar(255, 250, "X")
  cellstar(200, 280, "I")
  cellstar(240, 200, "I")
  cellstar(200, 310, "F")
  cellstar(250, 180, "F")
  cellstar(180, 330, "E")
  cellstar(260, 160, "E")
  // 连接
  let red = rgb("#c0302a")
  let grn = rgb("#2a8a4a")
  draw.line(P(194, 248), P(242, 205), stroke: 1.8pt + grn)
  draw.line(P(245, 252), P(200, 275), stroke: 1.8pt + grn)
  draw.line(P(200, 288), P(198, 303), stroke: 1.8pt + red)
  draw.line(P(240, 198), P(246, 185), stroke: 1.8pt + red)
  // 运动神经元轴突向下
  draw.bezier(P(190, 320), P(150, 360), P(175, 345), P(155, 365), stroke: 2pt + black)
  draw.bezier(P(245, 175), P(280, 140), P(260, 165), P(275, 145), stroke: 2pt + black)
  // 输出三角形
  draw.line(..(P(130, 390), P(150, 360), P(150, 400)), close: true, fill: rgb("#e05030"), stroke: 1.4pt + black)
  draw.line(..(P(290, 100), P(280, 140), P(310, 135)), close: true, fill: rgb("#e05030"), stroke: 1.4pt + black)

  // 图例
  cellstar(480, 90, "F")
  T(P(510, 100), [屈肌 α 运动神经元], size: 15pt, anchor: "start")
  cellstar(480, 190, "I")
  T(P(510, 200), [抑制性中间神经元], size: 15pt, anchor: "start")
  cellstar(480, 290, "X")
  T(P(510, 300), [兴奋性中间神经元], size: 15pt, anchor: "start")
})
