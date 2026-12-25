// 图 2.10 定向基质/抛物面反射器录音：人持抛物面反射器对准树上鸣禽，反映视差定位（视差/定向拾音）示意
#set page(width: 14cm, height: 5.36cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1140
#let H = 436
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grey = luma(60)

// 人剪影（侧视，面向右）
#let person(cx, cy, s: 1.0) = {
  // 头
  draw.circle(P(cx, cy - 120 * s), radius: 26 * s * u, fill: grey, stroke: none)
  // 身体
  draw.line(..(P(cx - 24 * s, cy - 90 * s), P(cx + 20 * s, cy - 90 * s), P(cx + 26 * s, cy + 10 * s), P(cx - 14 * s, cy + 10 * s)), close: true, fill: grey, stroke: none)
  // 腿
  draw.line(..(P(cx - 14 * s, cy + 10 * s), P(cx - 6 * s, cy + 120 * s), P(cx + 8 * s, cy + 120 * s), P(cx + 14 * s, cy + 90 * s), P(cx + 6 * s, cy + 10 * s)), close: true, fill: grey, stroke: none)
  // 手臂前伸
  draw.line(P(cx + 18 * s, cy - 76 * s), P(cx + 52 * s, cy - 56 * s), stroke: 14pt + grey)
  draw.line(P(cx + 52 * s, cy - 56 * s), P(cx + 76 * s, cy - 72 * s), stroke: 10pt + grey)
  // 背包
  draw.rect(P(cx - 46 * s, cy - 74 * s), P(cx - 20 * s, cy - 20 * s), fill: luma(30), stroke: none)
  // 电缆
  draw.line(..(P(cx + 30 * s, cy - 10 * s), P(cx + 100 * s, cy + 30 * s), P(cx + 140 * s, cy - 40 * s), P(cx + 150 * s, cy - 90 * s)), stroke: 1.6pt + grey)
}

// 树与枝叶
#let tree(cx, cy, s: 1.0) = {
  // 树干
  draw.line(P(cx, cy + 150 * s), P(cx - 6 * s, cy - 20 * s), stroke: 12 * s * 1pt + grey)
  // 树枝
  for (xa, ya, xb, yb) in ((-4, 20, -70, -30), (-2, 60, 66, 6), (-2, 0, 54, -62), (-4, 90, -60, 60), (0, 110, 40, 70)) {
    draw.line(P(cx + xa * s, cy + ya * s), P(cx + xb * s, cy + yb * s), stroke: 4 * s * 1pt + grey)
    // 叶簇
    for k in range(0, 9) {
      let lx = cx + (xb + (k - 4) * 9) * s
      let ly = cy + (yb - (calc.rem(k, 3)) * 14 - 4) * s
      draw.line(..(P(lx, ly), P(lx + 8 * s, ly - 12 * s), P(lx + 16 * s, ly - 2 * s)), stroke: 3 * s * 1pt + grey)
    }
  }
  // 顶部叶冠
  for k in range(0, 16) {
    let a = k * 22.5deg
    let lx = cx + calc.cos(a) * (86 + (calc.rem(k, 3)) * 12) * s
    let ly = cy - 60 * s + calc.sin(a) * 70 * s
    draw.line(..(P(lx, ly), P(lx + calc.cos(a) * 22 * s, ly + calc.sin(a) * 18 * s - 8 * s), P(lx + calc.cos(a) * 36 * s, ly + calc.sin(a) * 14 * s)), stroke: 6 * s * 1pt + grey)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 地面线
  draw.line(P(0, 372), P(W, 372), stroke: 12pt + grey)
  // 人
  person(150, 280, s: 1.0)
  // 抛物面反射器（盘面朝右，开口向右）
  let px = 340
  let py = 210
  let dish = ()
  for i in range(0, 41) {
    let t = i / 40
    let y = py - 74 + t * 148
    let x = px - 22 * calc.cos((t - 0.5) * 3.1416)
    dish.push(P(x, y))
  }
  draw.line(..dish, stroke: 1.4pt + ink)
  // 盘面网格线
  for k in range(0, 7) {
    let yy = py - 70 + k * 22
    draw.line(P(px - 8, yy), P(px + 26, py - 2 + (yy - py) * 0.25), stroke: 0.5pt + ink)
  }
  // 焦点处传声器
  draw.line(P(px + 42, py), P(px + 78, py), stroke: 3pt + ink)
  // 支架线
  draw.line(P(px + 30, py - 30), P(px + 30, py + 40), stroke: 1.6pt + ink)
  draw.line(P(px + 60, py + 40), P(px + 76, py), stroke: 1.2pt + ink)
  // 声线（从树上鸟到抛物面）
  for k in range(0, 5) {
    let y0 = 140 + k * 12
    draw.line(..(P(835, 130 + k * 8), P(px + 90, py - 46 + k * 14), P(px + 46, py - 20 + k * 6)), stroke: (paint: luma(120), thickness: 0.9pt, dash: (6pt, 4pt)))
  }
  // 树
  tree(1010, 240, s: 1.0)
  // 鸟（树顶，面向左鸣唱）
  draw.circle(P(960, 96), radius: 13 * u, fill: ink, stroke: none)
  draw.line(..(P(972, 92), P(990, 88), P(972, 102)), close: true, fill: ink, stroke: none)
  draw.line(..(P(950, 92), P(938, 110), P(962, 106)), close: true, fill: ink, stroke: none)
  // 鸣唱声波（径向短线）
  for k in range(0, 7) {
    let a = (-60 + k * 20) * 1deg
    let r1 = 44
    let r2 = 68
    draw.line(P(960 + calc.sin(a) * r1, 90 - calc.cos(a) * r1), P(960 + calc.sin(a) * r2, 90 - calc.cos(a) * r2), stroke: 1.2pt + ink)
  }
})
