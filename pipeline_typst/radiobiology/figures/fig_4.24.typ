// =====================================================================
// 图 4.24 —— 分次照射间隔时间与温度对细胞存活的影响（修复/再分布/再增殖）
// 原图：pipeline_typst/radiobiology/figures/fig_4.24.png（611×679 px）
// 24 °C 与 37 °C 下，两次剂量间隔 0–14 h 的存活分数变化；
// 37 °C 时出现“最大修复”峰与随后因细胞周期继续（再分布）的起伏。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 611
#set page(width: W * 1cm, height: 679 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(120, 60, 140)

// 坐标：x 0..14 h → 70..560；y log 0.001..0.2 → 560..70
#let gx(h) = 70 + h / 14 * 490
#let gy(s) = 560 - 490 * calc.log(s, base: 10) / calc.log(0.2 / 0.001, base: 10)

// 曲线绘制
#let curve(pts, col: black, w: 1.8pt) = {
  let ps = ()
  for (h, s) in pts { ps.push(P(gx(h), gy(s))) }
  draw.line(..ps, stroke: w + col)
}

#context canvas({
  draw.rect(P(0, 0), P(611, 679), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(70, 590), P(70, 40), P(565, 40), stroke: 1.6pt + black)
  // y 对数刻度
  for (t, s) in (("0.2", 0.2), ("0.1", 0.1), ("0.01", 0.01), ("0.001", 0.001)) {
    let y = gy(s)
    draw.line(P(63, y), P(70, y), stroke: 0.8pt + black)
    draw.content(P(58, y), text(size: 8.5pt)[#t], anchor: "mid-east")
  }
  for k in range(8) {
    let h = k * 2
    draw.line(P(gx(h), 590), P(gx(h), 583), stroke: 0.8pt + black)
    draw.content(P(gx(h), 605), text(size: 8.5pt)[#h], anchor: "center")
  }
  draw.content(P(300, 640), text(size: 10pt)[两次照射间隔（h）], anchor: "center")
  draw.content(P(24, 320), rotate(-90deg, reflow: true, text(size: 10.5pt)[存活分数]), anchor: "center")

  // ---------- 上组：单次剂量对照 ----------
  // 24°C (747 rad) —— 方块，缓慢下降
  let c24single = ((0.1, 0.16), (1, 0.155), (2, 0.15), (3, 0.145), (5, 0.135), (6, 0.125), (7, 0.115), (8.5, 0.10))
  curve(c24single)
  for (h, s) in c24single { draw.rect(P(gx(h) - 6, gy(s) - 6), P(gx(h) + 6, gy(s) + 6), fill: white, stroke: black + 1.2pt) }
  // ~3°C (747 rad) —— 三角，更快下降
  let c3single = ((0.1, 0.16), (1, 0.15), (2, 0.14), (3, 0.13), (5, 0.115), (6, 0.095), (7, 0.075), (8.5, 0.052))
  curve(c3single)
  for (h, s) in c3single {
    let x = gx(h)
    let y = gy(s)
    draw.line(P(x - 6, y + 6), P(x + 6, y + 6), P(x, y - 7), fill: white, stroke: black + 1.2pt, close: true)
  }

  // ---------- 24°C (763+795 rad) 平台 ----------
  let c24split = ((0.1, 0.025), (1, 0.028), (2, 0.03), (3, 0.0305), (4, 0.031), (5, 0.0315), (6, 0.032), (7, 0.0325), (8.5, 0.033))
  curve(c24split)
  for (h, s) in c24split { draw.rect(P(gx(h) - 6, gy(s) - 6), P(gx(h) + 6, gy(s) + 6), fill: black, stroke: none) }

  // ---------- 37°C (747+804 rad) 开放圆：先峰后谷再上升 ----------
  let c37 = ((0.1, 0.045), (0.5, 0.05), (1, 0.06), (1.5, 0.065), (2, 0.052), (2.5, 0.04),
    (3, 0.03), (4, 0.018), (5, 0.012), (5.5, 0.0095), (6, 0.0085), (6.5, 0.012), (7, 0.026),
    (7.5, 0.042), (8, 0.06), (8.5, 0.085), (9, 0.11), (9.5, 0.15))
  curve(c37, w: 2pt)
  for (h, s) in ((0.1, 0.045), (1, 0.06), (1.5, 0.065), (2, 0.052), (3, 0.03), (4, 0.018),
    (5, 0.012), (5.5, 0.0095), (6, 0.0085), (7, 0.026), (8, 0.06), (9, 0.11)) {
    draw.circle(P(gx(h), gy(s)), radius: 6 * u, fill: white, stroke: black + 1.4pt)
  }

  // ---------- ~3°C (759+797 rad) 实心三角：持续下降 ----------
  let c3split = ((0.1, 0.022), (1, 0.02), (2, 0.014), (3, 0.0095), (4, 0.006), (5, 0.0035), (6, 0.002), (7, 0.0012), (8, 0.0007), (9.5, 0.00035))
  curve(c3split)
  for (h, s) in c3split {
    let x = gx(h)
    let y = gy(s)
    draw.line(P(x - 6, y + 6), P(x + 6, y + 6), P(x, y - 7), fill: black, stroke: none, close: true)
  }

  // ---------- 紫色虚线：最大修复标注 ----------
  // 37°C 峰 (1.5 h)
  draw.line(P(gx(1.5), gy(0.065)), P(gx(1.5), gy(0.020)), stroke: (paint: c-purp, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(gx(0), gy(0.020)), P(gx(1.5), gy(0.020)), stroke: (paint: c-purp, thickness: 1.2pt, dash: "dashed"))
  // 24°C 峰 (1.0 h)
  draw.line(P(gx(1.0), gy(0.03)), P(gx(1.0), gy(0.009)), stroke: (paint: c-purp, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(gx(0), gy(0.009)), P(gx(1.0), gy(0.009)), stroke: (paint: c-purp, thickness: 1.2pt, dash: "dashed"))

  // ---------- 文字与引线 ----------
  draw.content(P(300, 125), text(size: 11pt, fill: c-purp)[细胞周期继续], anchor: "center")
  draw.line(P(360, 138), P(450, 195), stroke: 1.4pt + c-purp)
  draw.line(P(450, 195), P(440, 188), stroke: 1.4pt + c-purp)
  draw.line(P(450, 195), P(438, 197), stroke: 1.4pt + c-purp)
  draw.content(P(215, 206), text(size: 11pt, fill: c-purp)[37°C 最大修复], anchor: "center")
  draw.line(P(285, 220), P(175, 305), stroke: 1.4pt + c-purp)
  draw.line(P(175, 305), P(187, 298), stroke: 1.4pt + c-purp)
  draw.line(P(175, 305), P(185, 309), stroke: 1.4pt + c-purp)
  draw.content(P(470, 385), text(size: 11pt, fill: c-purp)[细胞周期停止], anchor: "center")
  draw.line(P(450, 370), P(420, 325), stroke: 1.4pt + c-purp)
  draw.line(P(420, 325), P(430, 332), stroke: 1.4pt + c-purp)
  draw.line(P(420, 325), P(430, 322), stroke: 1.4pt + c-purp)
  draw.content(P(160, 505), text(size: 11pt, fill: c-purp)[24°C 最大修复], anchor: "center")
  draw.line(P(230, 490), P(175, 420), stroke: 1.4pt + c-purp)
  draw.line(P(175, 420), P(185, 428), stroke: 1.4pt + c-purp)
  draw.line(P(175, 420), P(186, 417), stroke: 1.4pt + c-purp)

  // 右侧各曲线标签
  draw.content(P(508, 86), text(size: 9pt)[24°C], anchor: "center")
  draw.content(P(508, 102), text(size: 9pt)[(747 rad)], anchor: "center")
  draw.content(P(508, 138), text(size: 9pt)[~3°C], anchor: "center")
  draw.content(P(508, 154), text(size: 9pt)[(747 rad)], anchor: "center")
  draw.content(P(500, 190), text(size: 9pt)[37°C], anchor: "center")
  draw.content(P(500, 206), text(size: 9pt)[(747+804 rad)], anchor: "center")
  draw.content(P(500, 330), text(size: 9pt)[24°C], anchor: "center")
  draw.content(P(500, 346), text(size: 9pt)[(763+795 rad)], anchor: "center")
  draw.content(P(450, 550), text(size: 9pt)[~3°C], anchor: "center")
  draw.content(P(450, 566), text(size: 9pt)[(759+797 rad)], anchor: "center")
})
