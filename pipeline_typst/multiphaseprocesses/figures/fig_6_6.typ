// =====================================================================
// 图 6.6 —— 两种加氢甲酰化/还原胺化反应的溶剂筛选柱状图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_6.png（1062×476 px）
//
// 约定：
//   * 左右两个子图 (a) Hydroformylation、(b) Reductive amination；
//   * 每个溶剂对应一对柱子：左侧浅灰柱为分配系数 a_i（左轴，无量纲），
//     右侧深灰柱为溶剂化自由能差 −ΔΔG‡_H-B（右轴，kJ/mol）；
//   * 坐标沿用原图像素值（左上为原点，y 向下），由 P(x,y) 换算到 cm；
//   * 全部图形均为 CeTZ 纯矢量绘制。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：1062 px → 16 cm
#let u = 16 / 1062
#set page(width: 16cm, height: 476 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（自原图取色）
// ---------------------------------------------------------------------
#let c-light = rgb("#BEBFC1") // 浅灰柱：分配系数 a_i
#let c-dark  = rgb("#6D6E70") // 深灰柱：−ΔΔG‡
#let c-ink   = rgb("#1A1A1A") // 坐标轴、刻度与文字

// ---------------------------------------------------------------------
// 几何常量（原图像素）
// ---------------------------------------------------------------------
#let y-top = 96     // 绘图区上边界（对应左轴最大值）
#let y-bot = 353.5  // 绘图区下边界（对应 0）
#let plot-h = y-bot - y-top // 257.5 px
#let bar-w = 9       // 单根柱宽
#let bar-off = 5.5   // 每根柱中心距组中心
#let rot-labels = ("n-decane", "toluene", "n-heptane", "dioxane", "ethyl acetate", "THF", "1-butanol", "2-propanol", "ethanol", "methanol", "NMP", "DMF")

// 把类别标签渲染为带斜体前缀的 Typst 内容
#let cat-content(name) = {
  if name == "n-decane" { [#emph[n]-decane] }
  else if name == "n-heptane" { [#emph[n]-heptane] }
  else { [#name] }
}

// 单根柱：由数值换算高度后画矩形（黑边、对应填充色）
#let bar(cx, value, vmax, fill-col) = {
  let top = y-bot - value / vmax * plot-h
  draw.rect(P(cx - bar-w / 2, top), P(cx + bar-w / 2, y-bot),
    fill: fill-col, stroke: stroke(paint: c-ink, thickness: 0.55pt))
}

// 刻度线：从轴上一点向外伸出 len px（横向或纵向）
#let tick-h(x, y, len: 3.2) = draw.line(P(x, y), P(x - len, y), stroke: stroke(paint: c-ink, thickness: 0.5pt))
#let tick-v(x, y, len: 3.2, dir: -1) = draw.line(P(x, y), P(x, y + dir * len), stroke: stroke(paint: c-ink, thickness: 0.5pt))

// 子图框架与坐标轴
//   x0, x1：左/右边界；leftMax/leftStep：左轴范围与主刻度；
//   rightMax/rightStep：右轴范围与主刻度；leftSub/rightSub：每主刻度内小刻度数
#let frame(x0, x1, leftMax, leftStep, leftSub, rightMax, rightStep, rightSub,
           leftLabel, rightLabel, title, panelTag) = {
  // 四边边框
  draw.rect(P(x0, y-top), P(x1, y-bot), stroke: stroke(paint: c-ink, thickness: 0.8pt))
  // 左轴主/次刻度（向外）
  for k in range(0, int(leftMax / (leftStep / leftSub)) + 1) {
    let v = k * leftStep / leftSub
    let y = y-bot - v / leftMax * plot-h
    let major = calc.rem(k, leftSub) == 0
    tick-h(x0, y, len: if major { 3.6 } else { 2.2 })
    if major {
      draw.content(P(x0 - 7, y), text(size: 8pt, fill: c-ink)[#calc.round(v, digits: 2)], anchor: "east")
    }
  }
  // 右轴主刻度（向外）
  for k in range(0, int(calc.round(rightMax / rightStep)) + 1) {
    let v = k * rightStep
    let y = y-bot - v / rightMax * plot-h
    tick-h(x1, y, len: 3.6)
    draw.content(P(x1 + 7, y), text(size: 8pt, fill: c-ink)[#v], anchor: "west")
  }
  // 左轴标题（竖排，位于刻度数字外侧；原图中略高于绘图区几何中心）
  draw.content(P(x0 - 58, (y-top + y-bot) / 2 - 9),
    rotate(-90deg, origin: center, reflow: false, text(size: 8.6pt, fill: c-ink)[#leftLabel]), anchor: "center")
  // 右轴标题（竖排）
  draw.content(P(x1 + 30, (y-top + y-bot) / 2),
    rotate(-90deg, origin: center, reflow: false, text(size: 8.6pt, fill: c-ink)[#rightLabel]), anchor: "center")
  // 子图标题（衬线加粗，位于顶部）
  draw.content(P((x0 + x1) / 2, 70), text(size: 8pt, weight: "bold", fill: c-ink)[#title], anchor: "center")
  // 左上角子图编号：(a)/(b) 外加细圆圈，字母为粗斜体
  let cx = x0 - 60
  let cy = 30
  draw.circle(P(cx, cy), radius: 17 * u, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(cx, cy), text(size: 11pt, weight: "bold", style: "italic", fill: c-ink)[#panelTag], anchor: "center")
}

// 一整个子图：画柱对 + 类别标签
//   gc0：第一组中心 x；dx：组间距；data：长度为 12 的 (a_i, ΔΔG) 数组
#let panel(x0, x1, gc0, dx, leftMax, leftStep, leftSub, rightMax, rightStep,
           data, leftLabel, rightLabel, title, panelTag) = {
  frame(x0, x1, leftMax, leftStep, leftSub, rightMax, rightStep, 0, leftLabel, rightLabel, title, panelTag)
  for (i, (a, dg)) in data.enumerate() {
    let gc = gc0 + i * dx
    bar(gc - bar-off, a, leftMax, c-light)
    bar(gc + bar-off, dg, rightMax, c-dark)
    // 竖直旋转的溶剂名（自下而上阅读）
    draw.content(P(gc, 408),
      rotate(-90deg, origin: center, reflow: false, text(size: 8pt, fill: c-ink, cat-content(rot-labels.at(i)))),
      anchor: "center")
  }
}

// =====================================================================
// 数据（由原图柱高反算：左轴/右轴各取 0~max 线性标定）
// =====================================================================
// 子图 a：Hydroformylation，左轴 0~0.6，右轴 0~6
#let data-a = (
  (0.153, 1.13), (0.097, 1.13), (0.099, 1.13), (0.181, 1.13),
  (0.167, 2.99), (0.064, 4.14), (0.271, 4.63), (0.202, 4.88),
  (0.332, 5.07), (0.511, 5.25), (0.451, 5.25), (0.428, 5.35),
)
// 子图 b：Reductive amination，左轴 0~0.25，右轴 0~14
#let data-b = (
  (0.036, 5.19), (0.016, 5.19), (0.023, 5.19), (0.056, 5.19),
  (0.051, 9.11), (0.010, 11.17), (0.051, 11.88), (0.038, 12.10),
  (0.064, 12.31), (0.116, 12.48), (0.192, 12.48), (0.214, 12.59),
)

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图全幅 1062×476
  draw.rect(P(0, 0), P(1062, 476), fill: white, stroke: none)

  panel(
    91.5, 479, 108, 32.25,
    0.6, 0.1, 2, 6, 1,
    data-a,
    [$a_"i-decane"$ [-]],
    [$-Delta Delta G^‡_"H-B"$ [kJ/mol]],
    [Hydroformylation], "a",
  )

  panel(
    610.5, 998, 627, 32.2,
    0.25, 0.05, 5, 14, 2,
    data-b,
    [$a_"enamine"$ [-]],
    [$-Delta Delta G^‡_"H-B"$ [kJ/mol]],
    [Reductive amination], "b",
  )
})
