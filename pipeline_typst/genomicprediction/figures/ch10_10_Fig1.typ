// 图 10.1：生物神经元示意图
#import "../fig_common.typ": *
#let W = 1379
#let H = 529
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 细胞体（紫色不规则椭圆）
  draw.circle(P(500, 290), radius: (135 * u, 85 * u), fill: rgb("#8d6ba8"), stroke: rgb("#5a3d72"), w: 2pt)
  draw.circle(P(470, 260), radius: 40 * u, fill: rgb("#a98bc2"), stroke: rgb("#5a3d72"), w: 1pt)
  draw.circle(P(520, 320), radius: 22 * u, fill: rgb("#6d4d88"), stroke: rgb("#4a2f60"), w: 1pt)
  // 树突（左侧分支）
  let dend(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#7a5a94"), thickness: 7pt))
  dend(430, 250, 300, 100)
  dend(300, 100, 240, 40)
  dend(300, 100, 200, 120)
  dend(420, 230, 280, 200)
  dend(280, 200, 180, 160)
  dend(280, 200, 250, 280)
  dend(460, 350, 350, 460)
  dend(350, 460, 260, 470)
  dend(350, 460, 330, 390)
  dend(400, 300, 270, 340)
  dend(270, 340, 170, 390)
  dend(270, 340, 210, 280)
  // 轴突（向右延伸）
  draw.line(P(630, 290), P(1240, 290), stroke: (paint: rgb("#e0a030"), thickness: 10pt))
  draw.line(P(630, 290), P(1240, 290), stroke: (paint: rgb("#f0c050"), thickness: 4pt))
  // 髓鞘节段
  for x in (780, 900, 1020, 1140) {
    draw.line(P(x, 290), P(x + 45, 290), stroke: (paint: rgb("#d8d8d8"), thickness: 16pt))
  }
  // 轴突末梢分支
  draw.line(P(1240, 290), P(1310, 240), stroke: (paint: rgb("#e0a030"), thickness: 6pt))
  draw.line(P(1240, 290), P(1310, 290), stroke: (paint: rgb("#e0a030"), thickness: 6pt))
  draw.line(P(1240, 290), P(1310, 340), stroke: (paint: rgb("#e0a030"), thickness: 6pt))
  draw.circle(P(1318, 238), radius: 10 * u, fill: rgb("#e0a030"), stroke: none)
  draw.circle(P(1318, 290), radius: 10 * u, fill: rgb("#e0a030"), stroke: none)
  draw.circle(P(1318, 342), radius: 10 * u, fill: rgb("#e0a030"), stroke: none)
  // 标注
  draw.content(P(490, 120), text(size: 16pt, "胞体"), anchor: "center", padding: 0pt)
  draw.line(P(490, 140), P(490, 200), stroke: 1pt)
  draw.content(P(150, 60), text(size: 16pt, "树突"), anchor: "center", padding: 0pt)
  draw.content(P(900, 140), text(size: 16pt, "轴突"), anchor: "center", padding: 0pt)
  draw.line(P(900, 155), P(900, 270), stroke: 1pt)
  draw.content(P(870, 430), text(size: 16pt, "髓鞘"), anchor: "center", padding: 0pt)
  draw.line(P(1000, 410), P(1000, 305), stroke: 1pt)
  draw.content(P(1310, 430), text(size: 16pt, "突触"), anchor: "center", padding: 0pt)
  draw.content(P(1310, 470), text(size: 16pt, "末梢"), anchor: "center", padding: 0pt)
  draw.content(P(470, 430), text(size: 16pt, "细胞核"), anchor: "center", padding: 0pt)
})
