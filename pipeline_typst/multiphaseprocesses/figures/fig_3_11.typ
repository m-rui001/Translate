// =====================================================================
// 图 3.11 —— 表面活性剂质量分数/组成对体系温度的影响（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_11.png（1058×479 px）
//
// 内容：
//   * 子图 (a)：T / °C 对 W_surfactant 的散点图（实心方块高分枝、空心方块低分枝）；
//   * 子图 (b)：T / °C 对 γ 的曲线图（蓝色三角两条曲线、黑色方块两条曲线，α=0.5）；
//   * 坐标沿用原图像素（左上原点，y 向下），P(x,y) 换算为 cm；
//   * 所有数据点位置均由原图逐点量取。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：1058 px → 16 cm
#let u = 16 / 1058
#set page(width: 16cm, height: 479 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-blue = rgb("#00A2E8") // 蓝色三角曲线
#let c-ink  = rgb("#1A1A1A") // 坐标轴、方块与文字
#let axis-stroke  = stroke(paint: c-ink, thickness: 0.8pt)
#let curve-stroke = stroke(paint: c-ink, thickness: 1.1pt)
#let blue-stroke  = stroke(paint: c-blue, thickness: 1.2pt)

// ---------------------------------------------------------------------
// 坐标映射常量
// ---------------------------------------------------------------------
#let ax-x0 = 91.5   // 子图 a 左轴 x（W=0.00）
#let ax-x1 = 1253   // 子图 a 每单位 W 的像素数
#let ax-y0 = 393    // 子图 a 底轴 y（T=20）
#let ax-yd = 4.85   // 子图 a 每 °C 的像素数

#let bx-x0 = 622.5  // 子图 b 左轴 x（γ=0.00）
#let bx-x1 = 1348.3 // 子图 b 每单位 γ 的像素数
#let by-y0 = 373    // 子图 b 底轴 y（T=60）
#let by-yd = 3.971  // 子图 b 每 °C 的像素数

// 数据坐标（W 或 γ, T）→ 原图像素
#let pxa(W, T) = (ax-x0 + W * ax-x1, ax-y0 - (T - 20) * ax-yd)
#let pxb(g, T) = (bx-x0 + g * bx-x1, by-y0 - (T - 60) * by-yd)

// ---------------------------------------------------------------------
// 图元辅助
// ---------------------------------------------------------------------
// 方形数据点：9×9 px；filled=true 为黑实心，否则白心黑边
#let square(c, filled: true, st: 0.7pt) = {
  let (x, y) = c
  draw.rect(P(x - 4.5, y - 4.5), P(x + 4.5, y + 4.5),
    fill: if filled { c-ink } else { white },
    stroke: stroke(paint: c-ink, thickness: st))
}

// 蓝色三角数据点（顶点向上，约 12×11 px）
#let triangle(c) = {
  let (x, y) = c
  draw.line(P(x, y - 6), P(x + 6, y + 5), P(x - 6, y + 5), close: true,
    fill: c-blue, stroke: none)
}

// 光滑折线：Catmull-Rom 样条转三次贝塞尔
#let smooth-line(pts, st: curve-stroke) = {
  let n = pts.len()
  if n < 2 { return }
  if n == 2 {
    draw.line(P(pts.at(0).at(0), pts.at(0).at(1)), P(pts.at(1).at(0), pts.at(1).at(1)), stroke: st)
    return
  }
  for i in range(n - 1) {
    let p0 = pts.at(calc.max(0, i - 1))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(n - 1, i + 2))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    draw.bezier(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)),
      P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: st)
  }
}

// 坐标轴框架：仅左轴与底轴 + 向外刻度
//   x0,y0：原点像素；Wmax/Tmin/Tmax；xstep：主刻度/次刻度间距（数据单位）；
//   ystep：主刻度（°C）与次刻度半格
#let axes(x0, y0, x-max, x-major, x-minor, y-min, y-max, y-dp, x-dp) = {
  let x1 = x0 + x-max * if x-dp == 1 { ax-x1 } else { bx-x1 }
  let yd = if x-dp == 1 { ax-yd } else { by-yd }
  let yt = y0 - (y-max - y-min) * yd
  // 轴两条主线
  draw.line(P(x0, yt), P(x0, y0), stroke: axis-stroke)
  draw.line(P(x0, y0), P(x1, y0), stroke: axis-stroke)
  // 横轴刻度与标签
  let nmaj = int(calc.round(x-max / x-major))
  for k in range(0, nmaj + 1) {
    let v = k * x-major
    let x = x0 + v * if x-dp == 1 { ax-x1 } else { bx-x1 }
    draw.line(P(x, y0), P(x, y0 + 6), stroke: axis-stroke)
    // 次刻度（位于两主刻度中点）
    if k < nmaj {
      let xm = x + x-minor * if x-dp == 1 { ax-x1 } else { bx-x1 }
      draw.line(P(xm, y0), P(xm, y0 + 4), stroke: axis-stroke)
    }
    // 固定两位小数格式（0.00、0.05、0.10 …）
    let n100 = int(calc.round(v * 100))
    let ip = calc.quo(n100, 100)
    let fp = calc.rem(n100, 100)
    draw.content(P(x, y0 + 13), text(size: 8pt, fill: c-ink)[#ip.#(if fp < 10 [0])#fp], anchor: "north")
  }
  // 纵轴刻度与标签
  let nty = int(calc.round((y-max - y-min) / 10))
  for k in range(0, nty + 1) {
    let v = y-min + k * 10
    let y = y0 - (v - y-min) * yd
    draw.line(P(x0, y), P(x0 - 6, y), stroke: axis-stroke)
    // 5 °C 处的次刻度
    if k < nty {
      let ym = y - 5 * yd
      draw.line(P(x0, ym), P(x0 - 4, ym), stroke: axis-stroke)
    }
    draw.content(P(x0 - 10, y), text(size: 8pt, fill: c-ink)[#v], anchor: "east")
  }
}

// 子图编号：(a)/(b) 粗斜体 + 圆圈
#let panel-tag(cx, cy, body) = {
  draw.circle(P(cx, cy), radius: 19 * u, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(cx, cy), text(font: "Times New Roman", size: 13.5pt, weight: "bold", style: "italic", fill: c-ink, body), anchor: "center")
}

// =====================================================================
// 数据（由原图像素点换算：坐标沿用像素，直接给像素点列表）
// =====================================================================
// 子图 a 实心方块
#let a-filled = (
  (99, 102), (104, 112), (105, 131), (115, 131), (127, 145),
  (174, 143), (188, 141), (205, 141), (224, 136), (242, 126),
  (277, 116), (283, 123), (297, 116), (362, 102), (369, 107), (393, 92),
)
// 子图 a 空心方块
#let a-open = (
  (101, 218), (101.5, 233), (122.5, 260), (140.5, 285.5), (163.5, 252.5),
  (172.5, 235), (173, 225), (197, 225.5), (211, 206.5),
  (226.5, 201.5), (229, 191.5), (293, 155.5),
)
// 子图 b：蓝色三角（上、下两条）
#let b-blue-hi = ((665, 133.5), (691, 115), (731.5, 129), (787, 154), (868, 166), (927.5, 193), (963, 213.5), (997, 174))
#let b-blue-lo = ((664, 223), (732, 252), (758, 274), (788, 263), (817, 260), (869, 246), (898, 240), (928, 243), (964, 235.5), (997, 239.5))
// 子图 b：黑色方块两条曲线（上：高分枝；下：低分枝并向右下降）
#let b-black-hi = ((646, 311), (672, 297), (694, 283), (727, 281), (759, 293), (791, 296), (827, 310), (856, 325), (875, 327), (893, 322), (908, 322), (922, 320))
#let b-black-lo = ((648, 339), (664, 340), (679, 343), (695, 347), (710, 336), (724, 336), (744, 334), (756, 338), (768, 334), (782, 334), (800, 332), (817, 332), (833, 330), (856, 325), (877, 328), (902, 365), (912, 368), (924, 372))

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图全幅 1058×479
  draw.rect(P(0, 0), P(1058, 479), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 一、子图 (a)
  // -------------------------------------------------------------------
  axes(ax-x0, ax-y0, 0.30, 0.05, 0.025, 20, 80, 1, 1)
  panel-tag(33, 31, "a")
  // 轴标题
  draw.content(P(20, 239), rotate(-90deg, origin: center, reflow: false, text(size: 11pt, fill: c-ink)[T / °C]), anchor: "center")
  draw.content(P(280, 457), text(size: 9.5pt, fill: c-ink)[W#sub[surfactant]], anchor: "center")
  // 数据点
  for c in a-filled { square(c, filled: true) }
  for c in a-open { square(c, filled: false) }

  // -------------------------------------------------------------------
  // 二、子图 (b)
  // -------------------------------------------------------------------
  axes(bx-x0, by-y0, 0.30, 0.05, 0.025, 60, 130, 2, 2)
  panel-tag(563, 31, "b")
  draw.content(P(551, 239), rotate(-90deg, origin: center, reflow: false, text(size: 11pt, fill: c-ink)[T / °C]), anchor: "center")
  draw.content(P(811, 455), text(size: 9.5pt, fill: c-ink)[γ], anchor: "center")
  // 蓝色曲线与三角
  smooth-line(b-blue-hi, st: blue-stroke)
  smooth-line(b-blue-lo, st: blue-stroke)
  for c in b-blue-hi { triangle(c) }
  for c in b-blue-lo { triangle(c) }
  // 黑色曲线与方块
  smooth-line(b-black-hi, st: curve-stroke)
  smooth-line(b-black-lo, st: curve-stroke)
  for c in b-black-hi { square(c, filled: true) }
  for c in b-black-lo { square(c, filled: true) }
  // 参数标注
  draw.content(P(989, 334), text(size: 10pt, fill: c-ink)[α=0.5], anchor: "center")
})
