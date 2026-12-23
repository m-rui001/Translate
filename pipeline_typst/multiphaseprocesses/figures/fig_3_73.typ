// =====================================================================
// 图 3.73 —— 体积传质系数 k_L a 随搅拌频率 n 的变化及经验关联式对比
//            （CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_73.png（1046×479 px）
// 内容：左侧为实验点（20 °C 灰菱形、90 °C 蓝菱形，带误差棒）与 8 条
//       文献关联式曲线（不同线型/灰度）；右侧圆角框为图例，标题
//       "water, p = 30 bar"，表头 "Exp." 与 "Correlations (T = 90 °C)"。
// 坐标：沿用原图像素坐标（左上原点，y 向下），P(x, y) 换算到画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 18 / 1046
#set page(width: 18cm, height: 479 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板 -------------------------
#let c-bg    = rgb("#FFFFFF")
#let c-ink   = rgb("#221F20")      // 文字、黑色曲线与边框
#let c-grid  = rgb("#D8DADC")      // 浅灰网格
#let c-gray  = rgb("#6D6E70")      // 灰色关联式曲线
#let c-blue  = rgb("#0EAEE5")      // 90 °C 实验点
#let c-darkm = rgb("#6D6E70")      // 20 °C 灰菱形

// ------------------------- 绘图区坐标换算 -------------------------
#let px0 = 93          // n = 400 rpm
#let px1 = 519         // n = 1000 rpm
#let py0 = 58          // k_L a = 0.3 s^-1
#let py1 = 392         // k_L a = 0
#let nx(v) = px0 + (v - 400) / 600 * (px1 - px0)
#let ky(k) = py1 - k / 0.3 * (py1 - py0)

// ------------------------- 曲线数据表 -------------------------
// 每条曲线用 (n, k_L a) 数据点定义，线性分段连线足够贴合原图平滑形态
#let c1 = ((450, 0.046), (500, 0.056), (600, 0.083), (700, 0.112), (800, 0.152), (900, 0.207), (1000, 0.268))
#let c2 = ((450, 0.030), (500, 0.039), (600, 0.053), (700, 0.069), (800, 0.090), (900, 0.105), (1000, 0.120))
#let c3 = ((450, 0.015), (600, 0.033), (700, 0.047), (800, 0.062), (900, 0.082), (1000, 0.103))
#let c4 = ((450, 0.018), (600, 0.025), (700, 0.032), (800, 0.040), (900, 0.050), (1000, 0.062))
#let c5 = ((450, 0.012), (600, 0.020), (700, 0.026), (800, 0.031), (900, 0.037), (1000, 0.043))
#let c6 = ((450, 0.010), (600, 0.014), (700, 0.019), (800, 0.023), (900, 0.028), (1000, 0.036))
#let c7 = ((450, 0.008), (600, 0.011), (700, 0.015), (800, 0.018), (900, 0.021), (1000, 0.025))
#let c8 = ((450, 0.004), (600, 0.005), (700, 0.006), (800, 0.006), (1000, 0.008))

// 关联式曲线样式：颜色、线宽、虚线样式
#let curve-style = (
  (paint: c-ink, thickness: 2.0pt, dash: none),
  (paint: c-ink, thickness: 1.8pt, dash: (7pt, 4pt)),
  (paint: c-gray, thickness: 1.6pt, dash: (1.5pt, 2.5pt)),
  (paint: c-gray, thickness: 1.6pt, dash: (7pt, 3pt, 1.5pt, 3pt)),
  (paint: c-gray, thickness: 1.6pt, dash: (7pt, 3.5pt)),
  (paint: c-gray, thickness: 1.6pt, dash: none),
  (paint: c-gray, thickness: 1.6pt, dash: none),
  (paint: c-gray, thickness: 1.6pt, dash: none),
)

// 绘制一条数据曲线
#let draw-curve(data, st) = {
  for i in range(1, data.len()) {
    let (n0, k0) = data.at(i - 1)
    let (n1, k1) = data.at(i)
    draw.line(P(nx(n0), ky(k0)), P(nx(n1), ky(k1)),
      stroke: (paint: st.paint, thickness: st.thickness, dash: st.dash))
  }
}

// 实验数据点：菱形标记 + 竖直误差棒（带端帽）
#let datum(n, k, err, col, gray-point: false) = {
  let x = nx(n)
  let y = ky(k)
  // 误差棒
  let yt = ky(k + err)
  let yb = ky(k - err)
  draw.line(P(x, yt), P(x, yb), stroke: (paint: c-ink, thickness: 1.4pt))
  draw.line(P(x - 5, yt), P(x + 5, yt), stroke: (paint: c-ink, thickness: 1.4pt))
  draw.line(P(x - 5, yb), P(x + 5, yb), stroke: (paint: c-ink, thickness: 1.4pt))
  // 菱形（旋转 45° 的正方形）
  let r = 7
  draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true,
    fill: col, stroke: (paint: c-ink, thickness: 1.3pt))
}

// ------------------------- 坐标轴 -------------------------
#let tick-label(x, y, s) = draw.content(P(x, y), anchor: "center", text(size: 10.5pt, fill: c-ink, s))

#canvas({
  // 固定画布边界
  draw.rect(P(0, 0), P(1046, 479), fill: c-bg, stroke: none)

  // 绘图区底色与网格
  draw.rect(P(px0, py0), P(px1, py1), fill: c-bg, stroke: none)
  // 纵向网格（n = 500, 600, 700, 800, 900）与横向网格（k = 0.1, 0.2, 0.3）
  for n in (500, 600, 700, 800, 900) {
    draw.line(P(nx(n), py0), P(nx(n), py1), stroke: (paint: c-grid, thickness: 0.9pt))
  }
  for k in (0.1, 0.2, 0.3) {
    draw.line(P(px0, ky(k)), P(px1, ky(k)), stroke: (paint: c-grid, thickness: 0.9pt))
  }
  // 轴框
  draw.rect(P(px0, py0), P(px1, py1), fill: none, stroke: (paint: c-ink, thickness: 1.4pt))
  // 刻度（朝外）
  for n in (400, 600, 800, 1000) {
    draw.line(P(nx(n), py1), P(nx(n), py1 + 9), stroke: (paint: c-ink, thickness: 1.2pt))
    tick-label(nx(n), py1 + 30, str(n))
  }
  for (k, s) in ((0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3")) {
    draw.line(P(px0, ky(k)), P(px0 - 9, ky(k)), stroke: (paint: c-ink, thickness: 1.2pt))
    draw.content(P(px0 - 16, ky(k)), anchor: "east", text(size: 10.5pt, fill: c-ink, s))
  }
  // 轴标题
  draw.content(P((px0 + px1) / 2, 446), anchor: "center",
    text(size: 12pt, weight: "bold", fill: c-ink)[Stirring frequency n [rpm]])
  draw.content(P(30, (py0 + py1) / 2), anchor: "center", {
    set text(size: 12pt, weight: "bold", fill: c-ink)
    rotate(-90deg, reflow: true)[Vol. mass transfer coefficient k#sub[L] a [s#super[-1]]]
  })

  // 8 条关联式曲线（自下而上依次绘制，互相不遮挡）
  let all = (c8, c7, c6, c5, c4, c3, c2, c1)
  for (i, data) in all.enumerate() {
    // all 的顺序为 c8..c1，对应样式 curve-style 的 7..0
    draw-curve(data, curve-style.at(7 - i))
  }

  // 实验点：20 °C（灰菱形）与 90 °C（蓝菱形），带误差棒
  // 20 °C 数据
  for (n, k, e) in ((600, 0.043, 0.010), (700, 0.086, 0.008), (800, 0.114, 0.008), (900, 0.143, 0.010), (1000, 0.109, 0.010)) {
    datum(n, k, e, c-darkm)
  }
  // 90 °C 数据
  for (n, k, e) in ((600, 0.057, 0.008), (700, 0.097, 0.008), (800, 0.118, 0.009), (900, 0.158, 0.012), (1000, 0.201, 0.012)) {
    datum(n, k, e, c-blue)
  }

  // ===================================================================
  // 右侧圆角图例框
  // ===================================================================
  let lx0 = 531
  let lx1 = 1032
  let ly0 = 58
  let ly1 = 392
  draw.rect(P(lx0, ly0), P(lx1, ly1), radius: 13 * u, fill: c-bg,
    stroke: (paint: c-ink, thickness: 1.6pt))
  // 标题行：water, p = 30 bar
  draw.content(P(553, 95), anchor: "west", text(size: 10.5pt, fill: c-ink)[water, p = 30 bar])
  // 分隔横线（标题下、表头下）与列分隔竖线
  draw.line(P(lx0, 130), P(lx1, 130), stroke: (paint: rgb("#9A9C9E"), thickness: 1.0pt))
  draw.line(P(lx0, 167), P(lx1, 167), stroke: (paint: rgb("#9A9C9E"), thickness: 1.0pt))
  draw.line(P(653, 130), P(653, ly1), stroke: (paint: rgb("#9A9C9E"), thickness: 1.0pt))
  // 表头
  draw.content(P(592, 148), anchor: "center", text(size: 10.5pt, fill: c-ink)[Exp.])
  draw.content(P(863, 148), anchor: "center", text(size: 10.5pt, fill: c-ink)[Correlations (T = 90 °C)])

  // 左侧 Exp. 列：两个菱形图例
  let diamond(cx, cy, col) = {
    let r = 7
    draw.line(P(cx, cy - r), P(cx + r, cy), P(cx, cy + r), P(cx - r, cy), close: true,
      fill: col, stroke: (paint: c-ink, thickness: 1.3pt))
  }
  diamond(552, 190, c-darkm)
  draw.content(P(575, 190), anchor: "west", text(size: 10.5pt, fill: c-ink)[20°C])
  diamond(552, 220, c-blue)
  draw.content(P(575, 220), anchor: "west", text(size: 10.5pt, fill: c-ink)[90°C])

  // 右侧 Correlations 列：8 行（线型示例 + 文献名）
  let legend-rows = (
    (190, 0, [van't Riet, 1979 (water + ions)]),
    (216, 1, [Smith et al., 1977 (non-coalescing)]),
    (242, 2, [Linek et al., 1991]),
    (268, 3, [Bakker et al., 1994]),
    (294, 4, [Smith, 1977 (coalescing)]),
    (320, 5, [Van't Riet et al., 1979 (water)]),
    (346, 6, [Joshi and Sharma, 1977]),
    (372, 7, [Gagnon et al., 1998]),
  )
  for row in legend-rows {
    let (yc, si, lab) = row
    let st = curve-style.at(si)
    draw.line(P(662, yc), P(730, yc), stroke: (paint: st.paint, thickness: st.thickness, dash: st.dash))
    draw.content(P(742, yc), anchor: "west", text(size: 8.2pt, fill: c-ink, lab))
  }
})
