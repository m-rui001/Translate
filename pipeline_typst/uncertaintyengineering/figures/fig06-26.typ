// =====================================================================
// 图 6.26 —— T 形悬臂桁架的三种拓扑/作动器布置 (a)(b)(c)
// 原图：figures/fig06-26.png（1000×330）
// 说明：节点圆、杆件线与底部固定支座；左侧竖杆旁为灰色作动器示意；
//       (a) 相对斜杆成对、(b) 竖向支撑格构、(c) 交叉斜杆布置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 330
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 节点（白色小圆）
#let j(x, y) = draw.circle(P(x, y), radius: 5 * u, fill: white, stroke: st(1pt, black))
// 杆件（黑细/粗线）
#let member(a, b, t: 1.2pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
// 地面支座（小三角 + 斜线阴影）
#let ground(x, y) = {
  draw.line(P(x - 9, y), P(x, y - 14), P(x + 9, y), close: true, fill: rgb("#444444"), stroke: st(0.6pt, black))
  draw.line(P(x - 13, y), P(x + 13, y), stroke: st(1.2pt, black))
  for k in range(4) {
    draw.line(P(x - 12 + k * 7, y), P(x - 16 + k * 7, y + 6), stroke: st(0.6pt, black))
  }
}
// 灰色作动器（细长梭形）
#let actuator(x, y0, y1) = {
  draw.line(P(x, y0), P(x, (y0 + y1) / 2), P(x, y1), stroke: st(4pt, rgb("#777777")))
  draw.line(P(x, y0), P(x, y0 + 18), stroke: st(1.5pt, rgb("#555555")))
  draw.line(P(x, y1 - 18), P(x, y1), stroke: st(1.5pt, rgb("#555555")))
}

// 单幅 T 形桁架：ox 为左边界，sw 为腹板左边界偏移
#let truss(ox, mode) = {
  let yt = 30
  let ym = 98
  let yb = 170
  let ybot = 250
  let xL = ox + 22
  let xA = ox + 126
  let xB = ox + 240
  let xR = ox + 306
  // 顶弦节点
  let top = (xL, xA, xB, xR)
  // 中层节点（横梁下缘）：从 xL 到 xR，4 个点
  let mid = (xL, xA, xB, xR)
  // 羽翼下缘：变窄至腹板宽度（约在 100..220）
  let ws = ox + 112
  let we = ox + 210
  // 腹板层级 y 坐标
  let ys = (yb, yb + 26, yb + 52, yb + 78, ybot)

  // 顶弦
  for i in range(3) { member((top.at(i), yt), (top.at(i + 1), yt)) }
  // 翼缘竖杆 / 斜杆
  for i in range(4) {
    member((top.at(i), yt), (mid.at(i), ym))
  }
  // 翼缘内交叉斜杆
  for i in range(3) {
    if mode == 0 {
      member((top.at(i), yt), (mid.at(i + 1), ym))
      member((mid.at(i), ym), (top.at(i + 1), yt))
    } else {
      member((top.at(i), yt), (mid.at(i + 1), ym))
      member((mid.at(i), ym), (top.at(i + 1), yt))
    }
  }
  // 横梁下缘
  member((xL, ym), (xA, ym))
  member((xA, ym), (xB, ym))
  member((xB, ym), (xR, ym))
  // 翼缘到腹板顶部的收腰斜杆
  member((xL, ym), (ws, yb))
  member((xA, ym), (ws, yb))
  member((xB, ym), (we, yb))
  member((xR, ym), (we, yb))
  // 腹板竖向格构
  // 左侧竖杆带作动器（灰梭形）
  member((ws, yb), (ws, ybot))
  actuator(ws - 10, yb + 24, yb + 96)
  member((we, yb), (we, ybot))
  // 腹板中间竖线
  // 节点
  let wnodes = ((ws, yb), (we, yb))
  for y in ys {
    let n = if mode == 2 { 4 } else { 3 }
    for i in range(n) {
      let xx = if mode == 2 { ws + (we - ws) * i / 3 } else { ws + (we - ws) * i / 2 }
      // 视模式添加节点
      if i == 0 or i == n - 1 or mode != 2 {
        draw.circle(P(xx, y), radius: 4.5 * u, fill: white, stroke: st(0.9pt, black))
      }
    }
  }
  // 腹板斜杆
  if mode == 2 {
    // 交叉 X 形格构
    for j in range(ys.len() - 1) {
      let ya = ys.at(j)
      let yb2 = ys.at(j + 1)
      for i in range(3) {
        let xa = ws + (we - ws) * i / 3
        let xb = ws + (we - ws) * (i + 1) / 3
        member((xa, ya), (xb, yb2), t: 1.5pt)
        member((xb, ya), (xa, yb2), t: 1.5pt)
      }
    }
  } else {
    for j in range(ys.len() - 1) {
      let ya = ys.at(j)
      let yb2 = ys.at(j + 1)
      // 单斜杆 + 水平/竖杆
      member((ws, ya), (we, yb2))
      member((we, ya), (ws, yb2))
    }
  }
  // 水平腹板横杆
  for j in range(1, ys.len() - 1) {
    member((ws, ys.at(j)), (we, ys.at(j)), t: 0.9pt)
  }
  // 底部固定支座（3 个）
  for xx in (ws, (ws + we) / 2, we) {
    ground(xx, ybot + 4)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  truss(0, 0)
  truss(320, 1)
  truss(640, 2)
  txt(166, 300, [(a)], size: 15pt)
  txt(486, 300, [(b)], size: 15pt)
  txt(806, 300, [(c)], size: 15pt)

  // 各图左上/右上飘浮小圆（原图保留的示意节点）
  let dots(xoff) = {
    for yy in (12, 36, 88) {
      draw.circle(P(xoff - 10, yy), radius: 4 * u, fill: white, stroke: st(0.8pt, black))
    }
    for yy in (12, 36, 88) {
      draw.circle(P(xoff + 310, yy), radius: 4 * u, fill: white, stroke: st(0.8pt, black))
    }
  }
  dots(0)
  dots(320)
  dots(640)
})
