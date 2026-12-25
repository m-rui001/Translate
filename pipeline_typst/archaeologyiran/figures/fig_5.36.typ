// =====================================================================
// 图 5.36 —— 动物群 NISP 百分比：横向条形图 + 排除山羊类后的饼图
// 原图：figures/fig_5.36.jpg（888×382）
// 说明：左侧为 13 类动物的 NISP 横向条形（山羊类占绝对优势，其余仅小条），
//       右侧为排除山羊类后的饼图，外围配动物剪影（此处以简化色块示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 888
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

// 百分比 → 饼图采样多边形
#let pie(cx, cy, r, start, sweep, fill) = {
  let n = 20
  let pts = (P(cx, cy),)
  for k in range(0, n + 1) {
    let a = start + sweep * k / n
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// 简化动物剪影：小圆身 + 头 + 腿线
#let beast(x, y, col, s: 1) = {
  draw.circle(P(x, y), radius: 4.2 * s * u, fill: col, stroke: none)
  draw.circle(P(x + 3.6 * s, y - 2.4 * s), radius: 2.2 * s * u, fill: col, stroke: none)
  for dx in (-2.4, 0.4, 2.8) {
    draw.line(P(x + dx * s, y + 3 * s), P(x + dx * s, y + 7.5 * s), stroke: (paint: col, thickness: 0.8pt))
  }
}

// 条形数据：(标签, 百分比, 标签颜色)
#let bars = (
  ("陆龟", 0.25, rgb("#3d6b35")),
  ("野兔", 0.15, rgb("#3266b0")),
  ("鼩鼱", 0.10, rgb("#8a6a33")),
  ("食肉动物", 0.18, rgb("#6f6f6f")),
  ("獾", 0.12, rgb("#8c3a2a")),
  ("狐", 0.20, rgb("#3b3b7a")),
  ("犬科动物", 0.15, rgb("#4c8a3c")),
  ("棕熊", 0.10, rgb("#4a7fb5")),
  ("瞪羚", 0.35, rgb("#e0b030")),
  ("鹿科动物", 0.20, rgb("#9a9a9a")),
  ("野猪", 0.75, rgb("#d2691e")),
  ("牛", 0.45, rgb("#2f5fa8")),
  ("山羊类", 97.6, rgb("#666666")),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左侧横向条形图 ----------------
  let x0 = 88
  let x1 = 870
  let ytop = 18
  let dy = 23.6
  // 竖向网格与刻度
  for k in range(0, 101, step: 10) {
    let x = x0 + (x1 - x0) * k / 100
    draw.line(P(x, ytop - 4), P(x, ytop + 13 * dy - 4), stroke: (paint: rgb("#dddddd"), thickness: 0.5pt))
    draw.content(P(x, 312), text(size: 7.4pt, fill: rgb("#555555"))[#k], anchor: "center")
  }
  for (i, b) in bars.enumerate() {
    let (label, v, col) = b
    let y = ytop + i * dy
    draw.content(P(x0 - 4, y), text(size: 7.6pt, fill: col)[#label], anchor: "east")
    let len = (x1 - x0) * calc.min(v, 99) / 100
    draw.rect(P(x0, y - 4.5), P(x0 + len, y + 4.5), fill: col, stroke: none)
  }
  // 图例
  draw.rect(P(438, 357), P(446, 366), fill: rgb("#666666"), stroke: none)
  draw.content(P(450, 361), text(size: 7.6pt, fill: rgb("#444444"))[可鉴定标本数 %], anchor: "west")

  // ---------------- 右侧饼图（排除山羊类） ----------------
  let cx = 764
  let cy = 111
  let r = 83
  let slices = (
    (0.24, rgb("#4472c4")),
    (0.205, rgb("#ed7d31")),
    (0.132, rgb("#a5a5a5")),
    (0.085, rgb("#ffc000")),
    (0.068, rgb("#5b9bd5")),
    (0.048, rgb("#70ad47")),
    (0.040, rgb("#264478")),
    (0.035, rgb("#c00000")),
    (0.075, rgb("#7f7f7f")),
    (0.045, rgb("#4a6b28")),
    (0.003, rgb("#6f8f3a")),
  )
  let acc = -calc.pi / 2
  for s in slices {
    let sweep = 2 * calc.pi * s.at(0)
    pie(cx, cy, r, acc, sweep, s.at(1))
    acc += sweep
  }
  // 饼图外简化动物剪影（依原图方位近似布置）
  let icons = (
    (-58, 72, rgb("#4a8a3a")), (-28, 94, rgb("#4a7fb5")), (38, 93, rgb("#2f5fa8")),
    (82, 32, rgb("#ed7d31")), (69, 0, rgb("#c05020")), (36, -16, rgb("#999999")),
    (-56, -8, rgb("#e0b030")), (-82, 6, rgb("#4a7fb5")), (-86, 32, rgb("#6a8a3a")),
    (-88, 55, rgb("#3b3b7a")), (-74, 64, rgb("#8c3a2a")), (-102, 42, rgb("#6f6f6f")),
    (-98, 18, rgb("#8a6a33")), (-68, 76, rgb("#3d6b35")), (-40, 86, rgb("#8a6a33")),
  )
  for ic in icons {
    let (ox, oy, col) = ic
    beast(cx + ox, cy + oy, col, s: 0.62)
  }
  // 饼图说明文字
  draw.content(P(cx, 230), text(size: 7.2pt, fill: rgb("#555555"))[可鉴定标本数 % excluding 山羊类], anchor: "center")
})