// =====================================================================
// 图 13.5  VIPER 安全屏蔽结构：有用性网络 + 风险网络 → 动作 → 环境
// 原图：fig_13_5.png（998×356 px）。左 Agent 浅蓝框内两组全连接网络
// （绿=useful，红=risky）求和后输出 Action a；右 Environment 框内
// 俯视自车与道路，返回 Observation s / Reward r / Constraints c。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 998
#let H = 356
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let agent-bg = rgb("#d8eef5")
#let env-bg = rgb("#d8eef5")
#let green-n = rgb("#6fc3a8")
#let red-n = rgb("#e8a8a8")
#let navy = rgb("#1f3f6e")

// 全连接网络（4 层，每层 5/5/5 节点）
#let nn(cx, cy, col) = {
  let layers = (cx - 40, cx - 14, cx + 14, cx + 40)
  let counts = (5, 5, 5, 5)
  for li in range(4) {
    for j in range(counts.at(li)) {
      let yy = cy - 34 + j * 17
      if li < 3 {
        for k in range(counts.at(li + 1)) {
          let y2 = cy - 34 + k * 17
          draw.line(P(layers.at(li), yy), P(layers.at(li + 1), y2), stroke: 0.35pt + luma(120))
        }
      }
    }
  }
  draw.rect(P(cx - 52, cy - 50), P(cx + 52, cy + 50), fill: col, stroke: 0.6pt + luma(150), radius: 4pt)
  for li in range(4) {
    for j in range(counts.at(li)) {
      let yy = cy - 34 + j * 17
      draw.circle(P(layers.at(li), yy), radius: 3.4 * u, fill: white, stroke: 0.7pt + luma(60))
    }
  }
}

// 俯视小汽车
#let car(cx, cy, w, h, fill, rot: 0deg) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: fill, stroke: 1pt + black, radius: 5pt)
  draw.rect(P(cx - w * 0.18, cy - h * 0.36), P(cx + w * 0.18, cy - h * 0.06), fill: rgb("#c8d0d8"), stroke: 0.4pt + luma(80), radius: 2pt)
  draw.rect(P(cx - w * 0.18, cy + h * 0.1), P(cx + w * 0.18, cy + h * 0.38), fill: rgb("#c8d0d8"), stroke: 0.4pt + luma(80), radius: 2pt)
}

#canvas({
  draw.rect(P(0, 0), P(998, 356), fill: white, stroke: none)
  // Agent 框与 Environment 框
  draw.rect(P(6, 8), P(542, 348), fill: agent-bg, stroke: 1.2pt + luma(150), radius: 12pt)
  draw.rect(P(688, 8), P(992, 348), fill: env-bg, stroke: 1.2pt + luma(150), radius: 12pt)
  // 网络
  nn(214, 160, green-n)
  nn(358, 160, red-n)
  // 求和节点
  draw.rect(P(330, 32), P(370, 72), fill: rgb("#d6e9c6"), stroke: 1pt + luma(120), radius: 3pt)
  draw.content(P(350, 52), text(size: 15pt)[+], anchor: "center")
  // 网络输出到求和
  draw.line(P(214, 56), P(350, 56), stroke: 1.2pt + black)
  draw.line(P(214, 56), P(214, 110), stroke: 1.2pt + black)
  draw.line(P(358, 56), P(358, 110), stroke: 1.2pt + black)
  // 底部反馈回路
  draw.line(P(548, 300), P(214, 300), P(214, 212), stroke: 1.4pt + black)
  draw.line(P(214, 300), P(214, 212), stroke: 1.4pt + black, mark: (end: ">", fill: black, scale: 0.5))
  draw.line(P(358, 300), P(358, 212), stroke: 1.4pt + black, mark: (end: ">", fill: black, scale: 0.5))
  // 示意车辆（Agent 内）
  car(112, 132, 66, 42, rgb("#6b7280"))
  car(400, 140, 58, 38, rgb("#6b7280"))
  car(446, 116, 52, 34, rgb("#6b7280"))
  // 文字
  draw.content(P(98, 196), text(size: 10pt)[这个动作], anchor: "west")
  draw.content(P(98, 216), text(size: 10pt, weight: "bold")[有用吗？], anchor: "west")
  draw.content(P(406, 190), text(size: 10pt)[这个动作], anchor: "west")
  draw.content(P(406, 210), text(size: 10pt, weight: "bold")[有风险吗？], anchor: "west")
  draw.content(P(36, 330), text(size: 11pt, weight: "bold")[智能体], anchor: "west")
  draw.content(P(744, 330), text(size: 11pt, weight: "bold")[环境], anchor: "west")
  // Action a 大箭头
  draw.line(P(546, 56), P(682, 56), stroke: 3.4pt + navy, mark: (end: ">", fill: navy, scale: 1.5))
  draw.content(P(614, 36), text(size: 11pt, fill: navy, weight: "bold")[动作 $a$], anchor: "center")
  // 返回箭头
  draw.line(P(684, 300), P(548, 300), stroke: 3.4pt + navy, mark: (end: ">", fill: navy, scale: 1.5))
  draw.content(P(614, 246), text(size: 9.5pt, fill: navy)[观测 $s$], anchor: "center")
  draw.content(P(614, 266), text(size: 9.5pt, fill: navy)[奖励 $r$], anchor: "center")
  draw.content(P(614, 286), text(size: 9.5pt, fill: navy)[约束 $c$], anchor: "center")
  // 环境内：道路 + 自车
  draw.rect(P(720, 84), P(966, 250), fill: rgb("#e9e9e9"), stroke: none)
  for k in range(20) {
    draw.line(P(730 + k * 12, 168), P(738 + k * 12, 168), stroke: 1.6pt + white)
  }
  car(840, 140, 112, 52, rgb("#8a7f74"))
  draw.rect(P(792, 112), P(888, 168), fill: rgb("#c9c2b8"), stroke: 1pt + luma(120), radius: 10pt)
  draw.rect(P(806, 124), P(874, 156), fill: rgb("#e6e6e6"), stroke: 0.5pt + luma(120), radius: 4pt)
})
