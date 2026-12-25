// =====================================================================
// 图 6.7  Process AI 的四个维度：过程感知学习、连接特征、
//         AI 加速学习、可解释过程 AI（XPAI）
// 原图：fig_6_7.png（932×590 px）。中央彩色圆环与大脑插画用矢量示意
// （大脑用彩色短曲线簇近似，原图为位图插画）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 932
#let H = 590
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let c1 = rgb("#7a3f7a")
#let c2 = rgb("#6e9ad6")
#let c3 = rgb("#4a6fb5")
#let c4 = rgb("#a04a6e")

#canvas({
  draw.rect(P(0, 0), P(932, 590), fill: white, stroke: none)
  // 中央外圈（四色弧段用粗圆环近似）
  let cx = 465; let cy = 295; let R = 175
  draw.circle(P(cx, cy), radius: R * u, fill: none, stroke: 24pt + rgb("#e7d9e8"))
  // 四色段（用粗弧：CeTZ draw.arc 的 position 为起点，这里用两段弧近似）
  // 为避免弧参数复杂，用 4 条沿圆环的粗弧线折线绘制
  let seg(a0, a1, col) = {
    let pts = ()
    for i in range(0, 31) {
      let a = a0 + (a1 - a0) * i / 30
      pts.push(P(cx + R * calc.cos(a), cy + R * calc.sin(a)))
    }
    draw.line(..pts, stroke: 24pt + col)
  }
  // 角度（屏幕坐标：0 右、π/2 下）
  seg(-calc.pi * 0.55, -calc.pi * 0.05, c2) // 右上蓝
  seg(calc.pi * 0.1, calc.pi * 0.45, c3) // 右下蓝紫
  seg(calc.pi * 0.55, calc.pi * 0.95, c1) // 左下紫
  seg(calc.pi * 1.05, calc.pi * 1.45, c1) // 左上紫
  // 内部浅色圆
  draw.circle(P(cx, cy), radius: 150 * u, fill: rgb("#f7f3f8"), stroke: none)
  // 大脑插画示意：左右半球 + 彩色短曲线
  let cols = (rgb("#e04b4b"), rgb("#e39a2d"), rgb("#e8d84a"), rgb("#54b85a"), rgb("#2e9fb5"), rgb("#4a6fd0"), rgb("#9a4fc0"))
  for s in (-1, 1) {
    for i in range(7) {
      let rr = 70 - i * 8
      let a0 = calc.pi * (0.15 + i * 0.08)
      let pts = ()
      for k in range(9) {
        let a = a0 + k * 0.16
        let wob = 6 * calc.sin(k * 1.7 + i)
        pts.push(P(cx + s * (rr + wob) * calc.cos(a), cy - 55 + rr * calc.sin(a) * 0.9))
      }
      draw.line(..pts, stroke: 2.2pt + cols.at((i + (if s > 0 { 3 } else { 0 })) - 7 * calc.floor((i + (if s > 0 { 3 } else { 0 })) / 7)))
    }
  }
  // 中央文字
  draw.content(P(cx, cy + 24), text(size: 22pt, weight: "bold")[Process AI], anchor: "center")
  // 四个圆形图标（渐变简化为双色/单色圆）
  let icon-circle(x, y, c) = draw.circle(P(x, y), radius: 52 * u, fill: c, stroke: none)
  icon-circle(340, 132, rgb("#c04a78"))
  icon-circle(618, 126, rgb("#b04a72"))
  icon-circle(340, 396, rgb("#8a5fa8"))
  icon-circle(620, 400, rgb("#a04a72"))
  // 图标 1：灯泡
  draw.circle(P(340, 120), radius: 15 * u, fill: none, stroke: 1.6pt + white)
  draw.line(P(331, 134), P(349, 134), stroke: 1.6pt + white)
  draw.line(P(340, 140), P(340, 150), stroke: 1.6pt + white)
  // 图标 2：节点连接
  for p in ((598, 112), (638, 112), (618, 142), (648, 142)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 6 * u, fill: none, stroke: 1.5pt + white)
  }
  draw.line(P(598, 112), P(618, 142), P(638, 112), stroke: 1.4pt + white)
  draw.line(P(618, 142), P(648, 142), stroke: 1.4pt + white)
  // 图标 3：播放键方块
  draw.rect(P(322, 376), P(358, 412), fill: none, stroke: 1.6pt + white, radius: 2pt)
  draw.line(P(335, 384), P(349, 394), P(335, 404), close: true, fill: white, stroke: none)
  // 图标 4：纸飞机
  draw.line(P(600, 400), P(646, 382), P(630, 418), P(618, 404), close: true, fill: none, stroke: 1.6pt + white)
  draw.line(P(618, 404), P(646, 382), stroke: 1.4pt + white)
  // 文本块
  draw.content(P(28, 32), text(size: 11pt, weight: "bold")[过程感知学习], anchor: "west")
  draw.content(P(218, 76), text(size: 8pt)[在学习过程中], anchor: "center")
  draw.content(P(218, 94), text(size: 8pt)[融入过程特征], anchor: "center")
  draw.content(P(218, 112), text(size: 8pt)[], anchor: "center")
  draw.content(P(646, 32), text(size: 10pt, weight: "bold")[关联特征], anchor: "west")
  draw.content(P(742, 76), text(size: 7.5pt)[利用事件日志上下文], anchor: "center")
  draw.content(P(742, 94), text(size: 7.5pt)[提升准确率], anchor: "center")
  draw.content(P(24, 404), text(size: 11pt, weight: "bold")[AI 加速学习], anchor: "west")
  draw.content(P(216, 466), text(size: 8pt)[高效且有效的], anchor: "center")
  draw.content(P(216, 484), text(size: 8pt)[学习 AI 技术], anchor: "center")
  draw.content(P(646, 404), text(size: 10pt, weight: "bold")[可解释过程 AI], anchor: "west")
  draw.content(P(646, 426), text(size: 10pt, weight: "bold")[（XPAI）], anchor: "west")
  draw.content(P(650, 470), text(size: 7.5pt)[AI 增强模型用于], anchor: "west")
  draw.content(P(650, 488), text(size: 7.5pt)[改进描述性/], anchor: "west")
  draw.content(P(650, 506), text(size: 7.5pt)[规范性/预测性], anchor: "west")
  draw.content(P(650, 524), text(size: 7.5pt)[分析], anchor: "west")
})
