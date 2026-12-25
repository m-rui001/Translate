// =====================================================================
// 图 11.1  每个节点有四个邻居的分布式图拓扑示意
// 原图：pipeline_typst/parallelprogramming/figures/graphcollective.png（924×613 px）
// 5×3 网格上的分布式图，彩色方格表示需要参与集合通信的节点；
// 黑、蓝、橙三条闭合曲线表示三个不同的邻域/集合通信模式。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 924
#let H = 613 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(924, 613), fill: white, stroke: none)

  // 5×3 网格（每格 160×155）
  let xb = (0, 161, 322, 483, 644, 805)
  let yb = (0, 155, 310, 465)
  for x in xb {
    ln(P(x, 0), P(x, 465), thick: 0.8pt, fill: rgb("#444444"))
  }
  for y in yb {
    ln(P(0, y), P(805, y), thick: 0.8pt, fill: rgb("#444444"))
  }

  // 方格颜色：橙色（参与集合）、蓝色（当前节点）、紫色（另一子集）、其余白色
  let orange = rgb("#fec767")
  let blue = rgb("#4f1dff")
  let purple = rgb("#a28afc")
  let fills = (
    (none, orange, none, none, none),
    (orange, blue, orange, none, purple),
    (none, orange, none, purple, none),
  )
  for row in range(3) {
    for col in range(5) {
      let x0 = 54 + col * 160
      let y0 = 45 + row * 155
      rc(P(x0, y0), P(x0 + 56, y0 + 56), fill: if fills.at(row).at(col) == none { white } else { fills.at(row).at(col) }, stroke: 2pt + ink)
    }
  }

  // 三个邻域轮廓（使用光滑闭合样条近似原图的团块边界）
  let black-pts = ((150, 45), (260, 18), (318, 78), (300, 140), (445, 168), (470, 290), (350, 300), (318, 448), (210, 452), (182, 340), (35, 322), (22, 190), (145, 162), (168, 90))
  blob((black-pts.map(p => P(p.at(0), p.at(1)))), thick: 1.8pt, stroke-col: ink)

  let blue-pts = ((540, 55), (640, 25), (712, 65), (740, 145), (848, 205), (815, 295), (780, 420), (690, 415), (648, 310), (555, 280), (528, 185), (552, 110))
  blob((blue-pts.map(p => P(p.at(0), p.at(1)))), thick: 1.8pt, stroke-col: rgb("#4a72b8"))

  let orange-pts = ((610, 178), (750, 225), (790, 320), (760, 420), (685, 485), (610, 465), (578, 555), (540, 618), (470, 632), (432, 575), (452, 480), (392, 425), (355, 330), (425, 302), (530, 300), (545, 222))
  blob((orange-pts.map(p => P(p.at(0), p.at(1)))), thick: 1.8pt, stroke-col: rgb("#e8a060"))
})
