// =====================================================================
// 图 4.2 —— 伊朗各遗址出土的旧石器时代早期石器
// 原图：figures/fig_4.2.jpg（796×743）
// 说明：12 组石器线图，每组以 1–3 个视图（正面 / 侧面 / 背面）用短横线
//       相连；采用手绘不规则轮廓 + 剥片疤线 + 点状石皮表现。
//       保留原图编号 1–12 与比例尺 0–10 cm。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 796
#let H = 743
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let stone = rgb("#ecebe6")
#let stone-d = rgb("#cfcdc5")

// 单个石器：不规则多边形轮廓 + 内部剥片线 + 点状石皮
#let flake(cx, cy, rx, ry, seed: 1, dark: false, dots: 0.5, scar: 6) = {
  let n = 16
  let pts = ()
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    let k = 0.90 + 0.08 * calc.sin(i * 2.1 + seed * 2.3) + 0.05 * calc.cos(i * 3.7 + seed)
    pts.push(P(cx + rx * k * calc.cos(a), cy + ry * k * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: if dark { stone-d } else { stone }, stroke: (paint: ink, thickness: 0.55pt))
  // 剥片疤线（从中心附近向边缘的弧折线）
  for j in range(scar) {
    let a1 = 2 * calc.pi * (j + 0.4) / scar + 0.3 * seed
    let r0 = 0.25 + 0.12 * calc.sin(j * 2.1 + seed)
    let x1 = cx + rx * r0 * calc.cos(a1)
    let y1 = cy + ry * r0 * calc.sin(a1)
    let x2 = cx + rx * 0.62 * calc.cos(a1 + 0.22)
    let y2 = cy + ry * 0.62 * calc.sin(a1 + 0.22)
    let xm = cx + rx * 0.48 * calc.cos(a1 - 0.1)
    let ym = cy + ry * 0.48 * calc.sin(a1 - 0.1)
    draw.line(P(x1, y1), P(xm, ym), P(x2, y2), stroke: (paint: ink, thickness: 0.32pt))
  }
  // 点状石皮
  let cnt = int(28 * dots)
  for j in range(cnt) {
    let a = j * 2.399 + seed
    let r = 0.15 + 0.55 * ((j * 0.37) - calc.floor(j * 0.37))
    draw.circle(P(cx + rx * r * calc.cos(a), cy + ry * r * calc.sin(a)), radius: 0.7 * u, fill: ink, stroke: none)
  }
}

// 视图之间的连接短横线（水平）
#let dash-link(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: 0.6pt))
}

// 一个石器组：views 为 (dx, dy, rx, ry, seed, dark) 列表，先画后加编号
#let group(cx, cy, views, label, label-dy: 0) = {
  for (i, v) in views.enumerate() {
    flake(cx + v.at(0), cy + v.at(1), v.at(2), v.at(3), seed: v.at(4), dark: v.at(5) == 1, dots: 0.4 + 0.2 * (calc.rem(i, 2)), scar: 5 + (calc.rem(i, 3)))
  }
  // 视图间的短横线（按视图水平排布自动连接）
  if views.len() >= 2 {
    for i in range(views.len() - 1) {
      let a = views.at(i)
      let b = views.at(i + 1)
      let x0 = cx + a.at(0) + a.at(2) + 4
      let x1 = cx + b.at(0) - b.at(2) - 4
      if x1 - x0 > 6 {
        let yy = cy + (a.at(1) + b.at(1)) / 2
        draw.line(P(x0, yy), P(x1, yy), stroke: (paint: ink, thickness: 0.55pt))
      }
    }
  }
  draw.content(P(cx + 10, cy + label-dy), text(size: 8.2pt)[#label], anchor: "north")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 第 1 组（左上，3 个视图） ----------
  group(95, 80, ((-48, 0, 40, 52, 1, 0), (0, 0, 16, 46, 2, 1), (52, 0, 42, 48, 3, 0)), 1, label-dy: 72)

  // ---------- 第 2 组（上中，2 个视图） ----------
  group(370, 85, ((-20, 0, 26, 46, 5, 0), (38, 0, 16, 44, 6, 1)), 2, label-dy: 72)

  // ---------- 第 3 组（右上，3 个视图） ----------
  group(620, 85, ((-52, 0, 34, 44, 7, 0), (0, 0, 20, 42, 8, 0), (52, 0, 36, 44, 9, 0)), 3, label-dy: 72)

  // ---------- 第 4 组（左侧第二行，2 个小石核） ----------
  group(100, 235, ((-26, 0, 20, 18, 11, 0), (24, 0, 20, 18, 12, 0)), 4, label-dy: 26)

  // ---------- 第 5 组（中左，3 个视图） ----------
  group(310, 300, ((-48, 0, 30, 44, 13, 0), (0, 0, 24, 44, 14, 0), (50, 0, 30, 42, 15, 0)), 5, label-dy: 64)

  // ---------- 第 6 组（右侧，3 个视图） ----------
  group(620, 330, ((-40, -38, 26, 20, 17, 0), (-42, 24, 30, 28, 18, 0), (10, 30, 32, 28, 19, 0)), 6, label-dy: 60)

  // ---------- 第 7 组（左下，2 个视图） ----------
  group(100, 455, ((-42, 0, 34, 36, 21, 0), (34, 0, 34, 36, 22, 0)), 7, label-dy: 58)
  // 上方与 4 组之间的竖连接线
  draw.line(P(100, 355), P(100, 415), stroke: (paint: ink, thickness: 0.5pt))

  // ---------- 第 8 组（中部第二行，3 个视图） ----------
  group(335, 480, ((-48, 0, 26, 30, 23, 0), (0, 0, 16, 28, 24, 0), (48, 0, 28, 30, 25, 0)), 8, label-dy: 52)

  // ---------- 第 9 组（中右，2 个小件） ----------
  group(520, 480, ((-14, -10, 18, 20, 27, 0), (34, 20, 16, 12, 28, 0)), 9, label-dy: 44)

  // ---------- 第 10 组（右侧第二行，3 个视图） ----------
  group(680, 480, ((-12, -12, 42, 20, 29, 0), (-8, 24, 42, 22, 31, 0), (64, 12, 18, 26, 33, 0)), 10, label-dy: 64)

  // ---------- 第 11 组（左下角，3 个视图） ----------
  group(230, 655, ((-42, 0, 28, 28, 35, 0), (0, 0, 16, 28, 36, 0), (42, 0, 28, 28, 37, 0)), 11, label-dy: 48)

  // ---------- 第 12 组（右下角，3 个视图） ----------
  group(560, 655, ((-48, 0, 36, 40, 39, 0), (0, 0, 18, 38, 41, 0), (48, 0, 36, 40, 43, 0)), 12, label-dy: 62)

  // ---------- 比例尺（中部） ----------
  let sx = 300
  let sy = 400
  draw.content(P(sx + 56, sy - 8), text(size: 6.0pt)[0   2   4   6   8   10 cm], anchor: "center")
  // 黑白相间的比例尺条（0–10cm）
  let seg = 16
  for i in range(5) {
    draw.rect(P(sx + i * seg, sy), P(sx + (i + 1) * seg, sy + 4), fill: if calc.rem(i, 2) == 0 { ink } else { white }, stroke: (paint: ink, thickness: 0.4pt))
  }
})
