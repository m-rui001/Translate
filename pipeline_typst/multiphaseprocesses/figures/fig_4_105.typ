// =====================================================================
// 图 4.105 —— 1-十二烯/水体系中颗粒质量分数与表面浓度对传质通量的影响（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_105.png（692×557 px）
//
// 画面：双横轴散点图
//   * 下横轴：颗粒质量分数 w（wt%），0.0% – 1.5%；
//   * 上横轴：表面浓度 Γ（g m⁻²），0.00 – 0.25；
//   * 纵轴：质量流率 Ṅ（10⁻⁵ mol s⁻¹），10 – 15；
//   * 四个黑色菱形数据点，圆角文本框给出实验条件：
//       1-dodecene, water / HDK H20 / N_BZCl/N_NaOH ≈ 0.1 /
//       φ = 3.75vol% / n = 700 min⁻¹ / T = 293 K / Conversion= 50%。
// 绘制约定：所有坐标均为原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图比例 692 : 557，宽 13.5 cm
#let u = 13.5 / 692
#set page(width: 13.5cm, height: 557 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.64pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 配色
#let c-ink = rgb("#141414")
#let c-grid = rgb("#BDBDBD") // 网格线灰
#let frame-stroke = stroke(paint: c-ink, thickness: 1.2pt)
#let grid-stroke = stroke(paint: c-grid, thickness: 0.8pt)
#let tick-stroke = stroke(paint: c-ink, thickness: 1pt)

// 绘图区与坐标换算
#let X0 = 102
#let X1 = 645
#let Y0 = 88 // 纵轴 15 对应行
#let Y1 = 460 // 纵轴 10 对应行
// 纵轴数值 v → 像素 y
#let Yv(v) = Y1 - (v - 10) / 5 * (Y1 - Y0)
// 下横轴百分比 p（%）→ 像素 x
#let Xp(p) = X0 + p / 1.5 * (X1 - X0)

// 文字（居中/任意锚点，可旋转）
#let txt(x, y, body, size: 7.05pt, anchor: "center", rot: 0deg) = {
  let t = box(text(size: size, fill: c-ink, body))
  if rot == 0deg {
    draw.content(P(x, y), t, anchor: anchor)
  } else {
    draw.content(P(x, y), rotate(rot, origin: center, reflow: true, t), anchor: "center")
  }
}

// 数据点：黑色实心菱形（半宽 11.5、半高 12.5 px）
#let diamond(x, y, hw: 11.5, hh: 12.5) = draw.line(
  P(x, y - hh),
  P(x + hw, y),
  P(x, y + hh),
  P(x - hw, y),
  close: true,
  fill: c-ink,
  stroke: none,
)

// @@ 主体 @@
#canvas({
  // 白色底，固定画布边界
  draw.rect((0pt, 0pt), (13.5cm, -557 * u * 1cm), fill: white, stroke: none)

  // ===================================================================
  // 一、网格线（灰色）
  // ===================================================================
  // 横向：11、12、13、14
  for v in (11, 12, 13, 14) {
    draw.line(P(X0, Yv(v)), P(X1, Yv(v)), stroke: grid-stroke)
  }
  // 纵向：0.5%、1.0%
  for p in (0.5, 1.0) {
    draw.line(P(Xp(p), Y0), P(Xp(p), Y1), stroke: grid-stroke)
  }

  // ===================================================================
  // 二、边框与刻度
  // ===================================================================
  draw.rect(P(X0, Y0), P(X1, Y1), stroke: frame-stroke, fill: none)

  // 左纵轴：主刻度（10..15）与次刻度（每 0.2 一格），均向内
  for i in range(0, 26) {
    let v = 10 + i * 0.2
    let y = Yv(v)
    let major = calc.rem(i, 5) == 0
    draw.line(P(X0, y), P(X0 + if major { 10 } else { 5 }, y), stroke: tick-stroke)
    if major {
      txt(X0 - 12, y, str(int(v)), size: 7.05pt, anchor: "east")
    }
  }

  // 下横轴：主刻度（0.0%、0.5%、1.0%、1.5%）与次刻度（每 0.1%）
  for i in range(0, 16) {
    let p = i * 0.1
    let x = Xp(p)
    let major = calc.rem(i, 5) == 0
    draw.line(P(x, Y1), P(x, Y1 - if major { 10 } else { 5 }), stroke: tick-stroke)
  }
  txt(112, 496, [0.0%], size: 7.05pt)
  txt(293, 496, [0.5%], size: 7.05pt)
  txt(474, 496, [1.0%], size: 7.05pt)
  txt(654, 496, [1.5%], size: 7.05pt)

  // 上横轴：0.00 – 0.25 的 6 个主刻度（向内）
  let top-ticks = ((102, "0.00", 123), (207, "0.05", 213), (311, "0.10", 316), (416, "0.15", 418), (519, "0.20", 525), (625, "0.25", 630))
  for (x, s, lx) in top-ticks {
    draw.line(P(x, Y0), P(x, Y0 + 10), stroke: tick-stroke)
    txt(lx, 67, text(s), size: 7.05pt)
  }

  // 轴标题
  txt(370, 29, [surface concentration Γ [g m#super[-2]]], size: 7.33pt)
  txt(368, 534, [particle mass fraction w [重量%]], size: 7.33pt)
  txt(39, 278, [mass flow rate N#super[̇] [10#super[-5] mol s#super[-1]]], size: 7.33pt, rot: -90deg)

  // ===================================================================
  // 三、数据点（黑色菱形），坐标由原图量取
  //     (0.0%, 12.00)、(≈0.50%, 13.36)、(≈1.01%, 12.69)、(1.5%, 11.15)
  // ===================================================================
  diamond(102, 315.5)
  diamond(282, 212)
  diamond(465, 260.5)
  diamond(645, 375.5)

  // ===================================================================
  // 四、圆角文本框（实验条件说明）
  // ===================================================================
  {
    draw.rect(
      P(174, 230),
      P(400, 453),
      radius: 10 * u * 1cm,
      fill: white,
      stroke: stroke(paint: c-ink, thickness: 1.3pt),
    )
    // 各行左对齐于 x = 193
    txt(193, 252, [1-十二烯、水], size: 7.33pt, anchor: "west")
    txt(193, 282, [HDK H20], size: 7.33pt, anchor: "west")
    txt(193, 316, [N#sub[BZCl]/N#sub[NaOH] ≈ 0.1], size: 7.33pt, anchor: "west")
    txt(193, 343, [φ= 3.75vol%], size: 7.33pt, anchor: "west")
    txt(193, 374, [n = 700 min#super[-1]], size: 7.33pt, anchor: "west")
    txt(193, 405, [T = 293 K], size: 7.33pt, anchor: "west")
    txt(193, 436, [转化率 = 50%], size: 7.33pt, anchor: "west")
  }
})
