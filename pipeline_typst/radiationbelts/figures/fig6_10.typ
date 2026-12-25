// =====================================================================
// 图 6.10 —— 利用相空间密度随时间演化区分径向扩散加速与内部机制加速
// 原图：pipeline_typst/radiationbelts/figures/fig6_10.png（1161×692 px）
// 上排 Acceleration Processes：(1) Inward Diffusion、(2) Local Acceleration (+ Diffusion)、
// (3) Inward Diffusion + Shadowing；
// 下排 Loss Processes：(1) Gradual loss at all shells、(2) Outward Diffusion、(3) Fast Local Loss。
// 每个面板：纵轴 PSD，横轴 L*；曲线颜色：time 0 品红、time 1 蓝、time 2 绿。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1161
#let H = 692
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#let c0 = rgb("#e03565")
#let c1 = rgb("#3f3fb5")
#let c2 = rgb("#3fb54f")

// 单个面板：绘制坐标轴、标题与若干曲线
#let miniplot(x0, y0, x1, y1, title, curves) = {
  draw.content(P((x0 + x1) / 2, y0 - 32, u), anchor: "center", text(font: pfont, size: 10pt)[#title])
  // 带箭头的坐标轴
  arrow((x0, y1), (x1, y1), u, color: ink, w: lw(1.4, u), scale: 0.8)
  arrow((x0, y1), (x0, y0), u, color: ink, w: lw(1.4, u), scale: 0.8)
  draw.content(P((x0 + x1) / 2, y1 + 22, u), anchor: "center", text(font: pfont, size: 10pt)[L\*])
  // curves 元素: (color, 采样点列表 (u∈[0,1], v∈[0,1]))
  for (col, pts) in curves {
    let ps = pts.map(p => (x0 + p.at(0) * (x1 - x0), y1 - p.at(1) * (y1 - y0)))
    curve(ps, u, color: col, w: lw(1.7, u), seg: 8)
  }
}

#canvas({
  bg(W, H, u)

  // ============ 上排：Acceleration Processes ============
  draw.content(P(560, 26, u), anchor: "center", text(font: pfont, size: 15pt)[加速过程])
  draw.content(P(33, 185, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 11pt)[PSD]))

  // 面板 1：Inward Diffusion
  miniplot(60, 95, 320, 280, "向内扩散", (
    (c1, ((0.0, 0.0), (0.12, 0.42), (0.28, 0.68), (0.5, 0.82), (0.75, 0.9), (1.0, 0.94))),
    (c0, ((0.0, 0.0), (0.12, 0.22), (0.3, 0.36), (0.55, 0.44), (0.8, 0.47), (1.0, 0.48))),
  ))
  // 面板内箭头：水平向左 + 竖直向上
  arrow((255, 150), (195, 150), u, color: ink, w: lw(1.3, u), scale: 0.7)
  arrow((282, 190), (282, 120), u, color: ink, w: lw(1.3, u), scale: 0.7)

  // 面板 2：Local Acceleration (+ Diffusion)
  miniplot(405, 95, 665, 280, "局地加速（+ 扩散）", (
    (c1, ((0.0, 0.0), (0.10, 0.35), (0.22, 0.68), (0.36, 0.92), (0.48, 1.0), (0.62, 0.88), (0.78, 0.6), (0.92, 0.38), (1.0, 0.35))),
    (c0, ((0.0, 0.0), (0.12, 0.18), (0.30, 0.32), (0.55, 0.40), (0.8, 0.44), (1.0, 0.44))),
  ))
  arrow((620, 165), (575, 165), u, color: ink, w: lw(1.3, u), scale: 0.7)
  arrow((648, 150), (648, 110), u, color: ink, w: lw(1.3, u), scale: 0.7)
  arrow((648, 175), (690, 175), u, color: ink, w: lw(1.3, u), scale: 0.7)

  // 面板 3：Inward Diffusion + Shadowing
  miniplot(755, 95, 1015, 280, "向内扩散 + 阴影效应", (
    (c1, ((0.0, 0.0), (0.10, 0.35), (0.25, 0.6), (0.48, 0.8), (0.72, 0.9), (1.0, 0.94))),
    (c2, ((0.0, 0.0), (0.10, 0.48), (0.25, 0.78), (0.42, 0.88), (0.60, 0.83), (0.80, 0.67), (1.0, 0.5))),
    (c0, ((0.0, 0.0), (0.12, 0.22), (0.30, 0.36), (0.55, 0.44), (0.8, 0.47), (1.0, 0.48))),
  ))

  // 上排图例
  draw.rect(P(1070, 95, u), P(1152, 205, u), fill: white, stroke: (paint: ink, thickness: lw(0.9, u)))
  for (i, (col, lab)) in ((c0, "时刻 0"), (c1, "时刻 1"), (c2, "时刻 2")).enumerate() {
    draw.rect(P(1078, 108 + i * 30, u), P(1094, 122 + i * 30, u), fill: col, stroke: none)
    draw.content(P(1100, 115 + i * 30, u), anchor: "west", text(font: pfont, size: 8pt)[#lab])
  }

  // ============ 下排：Loss Processes ============
  draw.content(P(560, 355, u), anchor: "center", text(font: pfont, size: 15pt)[损失过程])
  draw.content(P(33, 510, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 11pt)[PSD]))

  // 面板 4：Gradual loss at all shells
  miniplot(60, 440, 320, 625, "各壳层逐渐损失", (
    (c0, ((0.0, 0.0), (0.12, 0.45), (0.28, 0.72), (0.5, 0.86), (0.75, 0.93), (1.0, 0.95))),
    (c1, ((0.0, 0.0), (0.12, 0.25), (0.3, 0.42), (0.55, 0.52), (0.8, 0.55), (1.0, 0.56))),
  ))
  // 面板 5：Outward Diffusion
  miniplot(405, 440, 665, 625, "向外扩散", (
    (c0, ((0.0, 0.0), (0.10, 0.42), (0.25, 0.68), (0.45, 0.82), (0.7, 0.9), (1.0, 0.94))),
    (c1, ((0.0, 0.0), (0.10, 0.4), (0.22, 0.66), (0.32, 0.72), (0.45, 0.66), (0.62, 0.54), (0.8, 0.4), (1.0, 0.28))),
  ))
  // 面板 6：Fast Local Loss
  miniplot(755, 440, 1015, 625, "快速局地损失", (
    (c0, ((0.0, 0.0), (0.10, 0.38), (0.25, 0.65), (0.45, 0.82), (0.7, 0.93), (1.0, 1.0))),
    (c1, ((0.0, 0.0), (0.08, 0.34), (0.16, 0.4), (0.26, 0.3), (0.38, 0.18), (0.5, 0.22), (0.65, 0.45), (0.82, 0.78), (1.0, 1.0))),
  ))
  // 下排图例
  draw.rect(P(1070, 470, u), P(1152, 550, u), fill: white, stroke: (paint: ink, thickness: lw(0.9, u)))
  for (i, (col, lab)) in ((c0, "时刻 0"), (c1, "时刻 1")).enumerate() {
    draw.rect(P(1078, 483 + i * 30, u), P(1094, 497 + i * 30, u), fill: col, stroke: none)
    draw.content(P(1100, 490 + i * 30, u), anchor: "west", text(font: pfont, size: 8pt)[#lab])
  }
})
