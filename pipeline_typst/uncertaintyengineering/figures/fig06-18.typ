// =====================================================================
// 图 6.18 —— 性能—生产率空间中“2 自由度压力机”与“3 自由度（3D 伺服压力机/铣床）”分布
// 原图：figures/fig06-18.png（658×520）
// 说明：灰色 L 形区域与深灰右下区域表示不同设备/工艺覆盖范围；
//       两白色圆内为示意图标（灰度近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 658
#let H = 520
#let wcm = 12.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.83 * 1cm, height: H * u * 1cm + 0.83 * 1cm, margin: 0.42cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
// 倾斜块 + 双向箭头 + 弧形旋转（示意图标）
#let tilted-block(cx, cy) = {
  draw.line(P(cx - 26, cy - 28), P(cx + 16, cy - 14), P(cx + 6, cy + 16), P(cx - 36, cy + 2), close: true, fill: rgb("#8a8a8a"), stroke: st(0.6pt, black))
  draw.line(P(cx - 28, cy + 20), P(cx + 22, cy + 20), stroke: st(1pt, black))
  draw.line(P(cx - 28, cy + 20), P(cx - 22, cy + 34), P(cx + 16, cy + 34), P(cx + 22, cy + 20), stroke: st(0.8pt, black))
  // 旋转弧
  let pts = ()
  for i in range(9) {
    let a = -70deg + i * 140deg / 8
    pts.push(P(cx - 4 + 15 * calc.cos(a), cy - 6 + 15 * calc.sin(a)))
  }
  draw.line(..pts, stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.4))
  // 上下双向箭头
  draw.line(P(cx, cy - 34), P(cx, cy + 8), stroke: st(1pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.4))
}
// 多叶对称圆（3D 能力示意）
#let rosette(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: st(0.8pt, rgb("#999999")))
  for k in range(8) {
    let a = k * 45deg
    draw.line(P(cx, cy), P(cx + r * 0.9 * calc.cos(a), cy + r * 0.9 * calc.sin(a)), stroke: st(0.6pt, rgb("#bbbbbb")))
  }
  draw.circle(P(cx, cy), radius: r * 0.55 * u, fill: white, stroke: st(0.5pt, rgb("#bbbbbb")))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 灰色区域 ----------
  // 浅灰 L 形（上方整条 + 左侧整条）
  draw.rect(P(34, 0), P(658, 200), fill: rgb("#ededed"), stroke: none)
  draw.rect(P(34, 0), P(322, 470), fill: rgb("#ededed"), stroke: none)
  // 深灰右下块
  draw.rect(P(322, 200), P(658, 470), fill: rgb("#c8c8c8"), stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(34, 470), P(652, 470), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(34, 470), P(34, 10), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  txt(18, 220, [性能], size: 14pt, rot: 90deg)
  txt(520, 508, [生产率], size: 14pt)

  // ---------- 圆 2：2 自由度（右下） ----------
  draw.circle(P(476, 340), radius: 128 * u, fill: white, stroke: st(0.8pt, rgb("#888888")))
  tilted-block(430, 300)
  rosette(548, 392, 44)
  txt(486, 494, [2 自由度], size: 15pt)

  // ---------- 圆 1：3 自由度（左上，更大） ----------
  draw.circle(P(170, 138), radius: 154 * u, fill: white, stroke: st(0.7pt, rgb("#aaaaaa")))
  // 内部图标：冲压小图（左上）
  draw.rect(P(68, 84), P(82, 140), fill: rgb("#555555"), stroke: none)
  draw.line(P(96, 70), P(96, 116), stroke: st(2.2pt, black))
  draw.line(P(96, 118), P(96, 134), stroke: st(2.2pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(60, 132), P(84, 142), P(110, 142), P(134, 132), stroke: st(1.2pt, black))
  draw.line(P(60, 140), P(84, 150), P(110, 150), P(134, 140), stroke: st(1.2pt, black))
  tilted-block(178, 96)
  rosette(190, 176, 46)
  txt(166, 320, [3 自由度], size: 15pt)

  // ---------- 粗黑箭头：2 自由度 → 3 自由度 ----------
  draw.line(P(384, 262), P(292, 190), stroke: st(10pt, black), mark: (end: "triangle", fill: black, scale: 0.9))

  // ---------- 文字 ----------
  txt(566, 58, [3D 伺服压力机], size: 15pt)
  txt(534, 96, [或], size: 15pt)
  txt(566, 130, [铣床], size: 15pt)
  txt(596, 234, [压力机], size: 15pt)
})
