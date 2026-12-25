// =====================================================================
// p16_f1 —— 2019/2020/2021 意大利豪华酒店照片前 30 个 AI 标签（CeTZ 重绘）
// 原图：pipeline_typst/tourismict/figures/p16_f1.png（1089×399 px）
// 分组柱状图：30 个标签 × 3 个年份，纵轴 0–250（刻度 50），
// 柱高由原图像素逐条量取；三组配色取自原图；底部标签旋转约 50°。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1089×399，宽 15 cm
#let u = 15 / 1089
#set page(width: 15cm, height: 399 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 数据：标签 → (2019, 2020, 2021)，按原图像素量取的柱高
#let data = (
  ("building", 250, 216, 200),
  ("interior design", 241, 192, 194),
  ("table", 230, 178, 188),
  ("plant", 220, 173, 170),
  ("furniture", 217, 157, 162),
  ("wood", 184, 149, 153),
  ("tableware", 182, 147, 143),
  ("property", 178, 146, 136),
  ("food", 162, 129, 125),
  ("sky", 162, 119, 97),
  ("lighting", 117, 110, 93),
  ("water", 114, 89, 91),
  ("window", 114, 87, 88),
  ("ingredient", 107, 80, 86),
  ("comfort", 103, 75, 79),
  ("chair", 94, 73, 73),
  ("drinkware", 93, 72, 73),
  ("picture frame", 91, 70, 67),
  ("architecture", 89, 67, 64),
  ("flooring", 82, 66, 59),
  ("dishware", 82, 64, 59),
  ("decoration", 80, 62, 55),
  ("azure", 76, 58, 55),
  ("recipe", 76, 58, 52),
  ("textile", 76, 55, 50),
  ("art", 73, 54, 50),
  ("tree", 72, 54, 50),
  ("cuisine", 70, 53, 48),
  ("floor", 70, 51, 45),
  ("plate", 65, 50, 45),
)

// 坐标映射（像素）
#let x0 = 54.0      // 第一组柱左缘
#let gpitch = 33.76 // 组间距
#let bpitch = 11.2  // 组内柱间距
#let bw = 5.0       // 柱宽
#let ybase = 320.0  // 0 刻度线
#let ytop = 72.0    // 250 刻度线
#let vscale = (ybase - ytop) / 250.0

#let cols = (rgb("#4865a3"), rgb("#5278bb"), rgb("#bec8e5"))

#context canvas({
  draw.rect(P(0, 0), P(1089, 399), fill: white, stroke: none)

  // 坐标轴与刻度
  let axis = 0.8pt + rgb("#333333")
  draw.line(P(42, 62), P(42, 326), stroke: axis)
  draw.line(P(42, 320), P(1072, 320), stroke: axis)
  for v in (0, 50, 100, 150, 200, 250) {
    let yy = ybase - v * vscale
    draw.line(P(42, yy), P(37, yy), stroke: axis)
    draw.content(P(34, yy), anchor: "east", text(size: 5pt, fill: rgb("#404040"), str(v)))
  }

  // 三组柱与底部标签
  for (g, item) in data.enumerate() {
    let (name, v19, v20, v21) = item
    let vals = (v19, v20, v21)
    for k in range(3) {
      let x1 = x0 + g * gpitch + k * bpitch
      let y1 = ybase - vals.at(k) * vscale
      draw.rect(P(x1, y1), P(x1 + bw, ybase), fill: cols.at(k), stroke: none)
    }
    let cx = x0 + g * gpitch + 13.5
    draw.content(P(cx + 4, 330), anchor: "north-east",
      text(size: 5.2pt, fill: rgb("#404040"), rotate(-50deg, reflow: true)[#name]))
  }

  // 顶部图例（三个色块 + 年份）
  let ly = 78
  let legend = ((494, "2019"), (540, "2020"), (586, "2021"))
  for (lx, lab) in legend {
    draw.rect(P(lx, ly), P(lx + 8, ly + 8), fill: cols.at(if lab == "2019" { 0 } else if lab == "2020" { 1 } else { 2 }), stroke: none)
    draw.content(P(lx + 11, ly + 4), anchor: "west", text(size: 5.2pt, fill: rgb("#404040"), lab))
  }
})
