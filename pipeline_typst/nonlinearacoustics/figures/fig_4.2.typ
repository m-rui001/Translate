// =====================================================================
// 图 4.2 —— 激波阵面的三维透视示意：波前压力跃变 ΔP
// 原图：figures/fig_4.2.png（1050×591 px）
//   · 斜投影平面：激波后方（behind the shock）压力高、前方（ahead of shock）低
//   · 激波面为弯曲的竖直条带（阴影线填充），高度差标为 ΔP
//   · 坐标：x 向右前、y 向左后、p 竖直向上
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1050
#let H = 591
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 激波面中心曲线（从底部 (335,520) 平滑上升到顶部 (853,136)）
#let shock(t) = {
  // t∈[0,1]：y 线性下降，x 附加 S 形横向偏移
  let y = 520 - 384 * t
  let x = 335 + 515 * t + 55 * calc.sin(2 * calc.pi * t) - 20 * calc.sin(calc.pi * t)
  (x, y)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 平面轮廓 ----------------
  // 后方上表面（激波后）：(290,20) → (850,20) → (850,136) → 激波曲线 → (20,400)
  let backpts = ((290, 20), (850, 20), (850, 136))
  draw.line(..backpts.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt)
  // 左后斜边
  draw.line(P(290, 20), P(20, 400), stroke: 1.2pt)
  // 前左侧面：竖边 + 底边
  draw.line(P(20, 400), P(20, 520), stroke: 1.2pt)
  draw.line(P(20, 520), P(335, 520), stroke: 1.2pt)
  // 前方低平面外边界：(850,136) → (1040,136) → (780,520) → (335,520)
  draw.line(P(850, 136), P(1040, 136), stroke: 1.2pt)
  draw.line(P(1040, 136), P(780, 520), stroke: 1.2pt)
  draw.line(P(780, 520), P(335, 520), stroke: 1.2pt)

  // ---------------- 激波面（竖直弯曲条带） ----------------
  // 两条边界曲线：前缘 shock(t)，后缘向右平移约 26 px
  let top = ()
  let bot = ()
  let n = 41
  for i in range(0, n) {
    let t = i / (n - 1)
    let (x, y) = shock(t)
    top.push((x, y))
    // 条带后缘：沿条带宽度方向略右移（顶部/底部随透视收窄）
    let w = 58 * (0.55 + 0.45 * (1 - t))
    bot.push((x + w, y))
  }
  // 填充白色并描边（先画内部阴影线，再画上下轮廓）
  for i in range(1, n - 1) {
    draw.line(P(top.at(i).at(0), top.at(i).at(1)), P(bot.at(i).at(0), bot.at(i).at(1)), stroke: 0.6pt + luma(110))
  }
  draw.line(..top.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt)
  draw.line(..bot.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt)
  // 条带两端封口：顶部水平短边与底部短边由轮廓线自然连接
  draw.line(P(850, 20), P(850, 136), stroke: 1.2pt)

  // ---------------- 坐标轴 ----------------
  // y 轴（左后向上）
  draw.line(P(290, 20), P(330, 6), stroke: 1.1pt)
  draw.line(P(330, 6), P(316, 12), stroke: 1.1pt)
  draw.line(P(330, 6), P(324, 20), stroke: 1.1pt)
  draw.content(P(330, 20), text(size: 11pt)[y], anchor: "center")
  // p 轴（左侧竖直）
  draw.line(P(18, 398), P(18, 305), stroke: 1.1pt)
  draw.line(P(18, 305), P(13, 318), stroke: 1.1pt)
  draw.line(P(18, 305), P(23, 318), stroke: 1.1pt)
  draw.content(P(14, 290), text(size: 11pt)[p], anchor: "center")
  // x 轴（底边右端延伸）
  draw.line(P(780, 520), P(860, 520), stroke: 1.1pt)
  draw.line(P(860, 520), P(846, 514), stroke: 1.1pt)
  draw.line(P(860, 520), P(846, 526), stroke: 1.1pt)
  draw.content(P(872, 520), text(size: 11pt)[x], anchor: "center")

  // ---------------- ΔP 双箭头 ----------------
  draw.line(P(368, 416), P(368, 516), stroke: 1.0pt)
  // 上箭头
  draw.line(P(368, 416), P(362, 429), stroke: 1.0pt)
  draw.line(P(368, 416), P(374, 429), stroke: 1.0pt)
  // 下箭头
  draw.line(P(368, 516), P(362, 503), stroke: 1.0pt)
  draw.line(P(368, 516), P(374, 503), stroke: 1.0pt)
  draw.content(P(392, 470), text(size: 11pt)[ΔP], anchor: "center")

  // ---------------- 文字标注 ----------------
  draw.content(P(400, 195), text(size: 11pt)[后], anchor: "center")
  draw.content(P(400, 230), text(size: 11pt)[的], anchor: "center")
  draw.content(P(400, 265), text(size: 11pt)[激波], anchor: "center")
  draw.content(P(755, 290), text(size: 11pt)[前], anchor: "center")
  draw.content(P(755, 325), text(size: 11pt)[的], anchor: "center")
  draw.content(P(755, 360), text(size: 11pt)[激波], anchor: "center")
})
