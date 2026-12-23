// =====================================================================
// 图 4.35 —— 水质量分数对产物收率 Y 的影响（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_35.png（1056×656 px）
// 内容：三组柱状图（water = 0 / 5 / 10 %），每组由灰色虚线外框的
//       副产物总收率 Y_byproducts 与五根彩色分项收率柱叠加组成。
// 坐标：沿用原图像素坐标（左上原点，y 向下），P(x, y) 换算到画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 20 / 1056                       // 1 原图像素对应的画布长度（cm）
#set page(width: 20cm, height: 656 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板（PIL 取色） -------------------------
#let c-bg      = rgb("#FFFFFF")
#let c-ink     = rgb("#221F20")        // 坐标轴、刻度与文字
#let c-gray    = rgb("#BBBDC0")        // Y_byproducts 灰色底柱
#let c-yellow  = rgb("#FDBD29")        // Y_iso-1
#let c-red     = rgb("#ED1C24")        // Y_iso-(2+3+4)
#let c-dark    = rgb("#6D6E70")        // Y_5
#let c-green   = rgb("#89C763")        // Y_6
#let c-blue    = rgb("#0EAEE5")        // Y_7

// ------------------------- 坐标系几何（原图像素） -------------------------
#let x0 = 104          // 纵轴
#let x1 = 819          // 绘图区右边界
#let y-top = 27        // Y = 20 % 对应的上边界
#let y-base = 543      // Y = 0 的基线
#let y-max = 20        // 纵轴量程（%）
#let y-of(v) = y-base - v / y-max * (y-base - y-top)   // 数值 → 像素 y

// 三个水质量分数分组：标签、组中心 x、在该组内的柱/框左、右边界
#let groups = (
  (lab: "0",  cx: 218),
  (lab: "5",  cx: 465),
  (lab: "10", cx: 712),
)
// 每组六根柱的 x 区间与数值（按绘制顺序：灰底 → 黄、红、蓝）
// 宽度统一约 36 px，组内相对偏移固定
#let gx = (0, 247, 494)   // 第 1 组黄柱左边界 131，依次 +247
#let bar-data = (
  // (组索引, 颜色, 相对偏移, 收率 %)
  (gray: (88, 183, 313)),  // 灰底柱顶像素（对应 17.6 / 14.0 / 8.9 %），由数据序列出
)

// ------------------------- 绘图辅助 -------------------------
#let boxed-bar(xl, xr, ytop-px, fill, dash: false, fill-opacity: 1) = {
  draw.rect(
    P(xl, ytop-px), P(xr, y-base),
    fill: fill,
    stroke: if dash { (paint: c-ink, thickness: 1.0pt, dash: "dashed") } else { none },
    radius: 0pt,
  )
}

// 组内各柱的固定偏移（相对该组灰框左边界 123 + 247*k）
#let off-gray = 0
#let off-yel  = 8     // 131 - 123
#let off-red  = 46    // 169 - 123
#let off-blue = 166   // 289 - 123
#let gray-w   = 201   // 灰框宽（123 → 324）
#let bar-w    = 36    // 彩色柱宽

// 各分项收率（%），顺序为 water = 0 / 5 / 10 %
#let vals-gray  = (8.9, 14.0, 17.6)
#let vals-yel   = (6.0, 7.2, 7.4)
#let vals-red   = (1.7, 2.3, 2.5)
#let vals-blue  = (1.1, 4.4, 7.7)
// 说明：灰色底柱为副产物总收率，其余为各异构体收率。

#canvas({
  // 固定画布边界，防止坐标漂移
  draw.rect(P(0, 0), P(1056, 656), fill: c-bg, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(x0, y-top), P(x0, y-base), stroke: (paint: c-ink, thickness: 1.2pt))
  draw.line(P(x0, y-base), P(x1, y-base), stroke: (paint: c-ink, thickness: 1.2pt))
  // 上、右边界细线（绘图区边框）
  draw.line(P(x0, y-top), P(x1, y-top), stroke: (paint: c-ink, thickness: 1.0pt))
  draw.line(P(x1, y-top), P(x1, y-base), stroke: (paint: c-ink, thickness: 1.0pt))

  // 纵轴主刻度 0,5,10,15,20 与 1 % 小刻度
  for v in range(0, 21) {
    let y = y-of(v)
    if calc.rem(v, 5) == 0 {
      draw.line(P(x0 - 10, y), P(x0, y), stroke: (paint: c-ink, thickness: 1.1pt))
      draw.content(P(x0 - 18, y), anchor: "east", text(size: 11pt, fill: c-ink)[#v])
    } else {
      draw.line(P(x0 - 5, y), P(x0, y), stroke: (paint: c-ink, thickness: 0.9pt))
    }
  }
  // 纵轴标题（旋转 90°，粗体）
  draw.content(P(28, (y-top + y-base) / 2), {
    set text(weight: "bold", size: 14pt, fill: c-ink)
    rotate(-90deg, reflow: true)[Y [ %]]
  })

  // 横轴分组刻度与标签
  for g in groups {
    draw.line(P(g.cx, y-base), P(g.cx, y-base + 9), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.content(P(g.cx, y-base + 12), anchor: "north", text(size: 11pt, fill: c-ink)[#g.lab])
  }
  // 横轴标题
  draw.content(P((x0 + x1) / 2, y-base + 88), {
    set text(weight: "bold", size: 14pt, fill: c-ink)
    [weight fraction of water [ %]]
  })

  // ---------------- 柱状图主体 ----------------
  for (k, g) in groups.enumerate() {
    let bx = 123 + 247 * k          // 本组灰框左边界
    // 1) 副产物总收率灰柱（虚线外框）
    boxed-bar(bx, bx + gray-w, y-of(vals-gray.at(k)), c-gray, dash: true)
    // 2) 黄色 Y_iso-1
    boxed-bar(bx + off-yel, bx + off-yel + bar-w, y-of(vals-yel.at(k)), c-yellow)
    // 3) 红色 Y_iso-(2+3+4)
    boxed-bar(bx + off-red, bx + off-red + bar-w, y-of(vals-red.at(k)), c-red)
    // 4) 蓝色 Y_7
    boxed-bar(bx + off-blue, bx + off-blue + bar-w, y-of(vals-blue.at(k)), c-blue)
    // 彩色柱底部描一条深色细线（原图柱脚与基线重合）
  }

  // ---------------- 图例 ----------------
  let lx0 = 862
  let lx1 = 935
  let lh = 26
  let ltext-x = 948
  let legend-items = (
    (yt: 77,   col: c-gray,   dash: true,  lab: [Y#sub[byproducts]]),
    (yt: 156,  col: c-yellow, dash: false, lab: [Y#sub[iso-1]]),
    (yt: 234,  col: c-red,    dash: false, lab: [Y#sub[iso-(2+3+4)]]),
    (yt: 313,  col: c-dark,   dash: false, lab: [Y#sub[5]]),
    (yt: 391,  col: c-green,  dash: false, lab: [Y#sub[6]]),
    (yt: 470,  col: c-blue,   dash: false, lab: [Y#sub[7]]),
  )
  for it in legend-items {
    draw.rect(
      P(lx0, it.yt), P(lx1, it.yt + lh),
      fill: it.col,
      stroke: if it.dash { (paint: c-ink, thickness: 1.0pt, dash: "dashed") } else { (paint: c-ink, thickness: 1.0pt) },
    )
    draw.content(P(ltext-x, it.yt + lh / 2), anchor: "west",
      text(size: 12pt, fill: c-ink, it.lab))
  }
})
