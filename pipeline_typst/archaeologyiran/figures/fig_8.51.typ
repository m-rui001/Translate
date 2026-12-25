// =====================================================================
// 图 8.51 —— 印章印痕十二件（Sor 1495 等，灰阶照片矢量示意）
// 原图：figures/fig_8.51.jpg（1041×697）
// 说明：横长条为滚印印痕，下方注藏品号；各场景要点：
//   Sor 1495 仪式行列（人物与高台构件）；Sor 1528 两格宴饮/人物与兽；
//   Sor 1317 长列宴饮场景；Sor 644 坐像与供台；
//   Sor 1428 大型场景：两只大罐/面包、立像、供桌、梯状高台与格架；
//   Sor 1085 三匹马与骑者、供台；Sor 622 几何纹带（山形/棕榈/兽）；
//   Sor 195 坐像行列与树；Sor 528 持矛人物、星辰、兽与兽；
//   Sor 1427 上饰带、中排人物与高台栅栏、下三角纹带；
//   Sor 1025 群鸟与鱼/水禽。右下为 0–3 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 697
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let gbg = rgb("#c6c6c2")
#let gd = rgb("#5e5e5a")
#let gm = rgb("#8e8e8a")
#let glo = rgb("#e2e2de")

// 印痕底板
#let band(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: gbg, stroke: (paint: gd, thickness: 0.5pt), radius: 2 * u)
  draw.line(P(x0, y0 + 1), P(x1, y0 + 1), stroke: (paint: gd, thickness: 1.1pt))
  draw.line(P(x0, y1 - 1), P(x1, y1 - 1), stroke: (paint: gd, thickness: 1.1pt))
  body(x0, y0, x1, y1)
}
#let cap(x, y, s) = draw.content(P(x, y), text(size: 10pt)[#s], anchor: "west")

// —— 人物与器物元件 ——
#let person(x, y, s: 1, dark: false, arm: 0) = {
  // x 为脚底中心，y 为脚底
  let c = if dark { rgb("#4a4a46") } else { rgb("#74746f") }
  // 长袍
  draw.line(P(x - 5 * s, y - 12 * s), P(x + 5 * s, y - 12 * s), P(x + 4 * s, y), P(x - 4 * s, y), close: true,
    fill: c, stroke: none)
  // 上身
  draw.line(P(x - 4 * s, y - 12 * s), P(x - 3 * s, y - 22 * s), P(x + 3 * s, y - 22 * s), P(x + 4 * s, y - 12 * s), close: true,
    fill: if dark { rgb("#3a3a36") } else { rgb("#666662") }, stroke: none)
  // 头 + 帽
  draw.circle(P(x, y - 27 * s), radius: 3.4 * s * u, fill: if dark { rgb("#3a3a36") } else { rgb("#6a6a66") }, stroke: none)
  // 手臂（抬起/持物）
  if arm == 1 {
    draw.line(P(x + 2 * s, y - 20 * s), P(x + 10 * s, y - 28 * s), P(x + 14 * s, y - 24 * s), stroke: (paint: c, thickness: 1.6 * s))
  } else if arm == 2 {
    draw.line(P(x - 2 * s, y - 20 * s), P(x - 12 * s, y - 26 * s), stroke: (paint: c, thickness: 1.6 * s))
    draw.line(P(x + 2 * s, y - 20 * s), P(x + 12 * s, y - 26 * s), stroke: (paint: c, thickness: 1.6 * s))
  }
}
// 坐像（侧坐，脚前伸）
#let seated(x, y, s: 1, dark: false) = {
  let c = if dark { rgb("#42423e") } else { rgb("#6c6c68") }
  draw.line(P(x - 6 * s, y - 14 * s), P(x + 6 * s, y - 14 * s), P(x + 10 * s, y - 2 * s), P(x + 2 * s, y), P(x - 10 * s, y - 2 * s), close: true,
    fill: c, stroke: none)
  draw.circle(P(x, y - 20 * s), radius: 3.2 * s * u, fill: c, stroke: none)
  draw.line(P(x + 4 * s, y - 12 * s), P(x + 14 * s, y - 14 * s), stroke: (paint: c, thickness: 1.8 * s))
}
// 大罐/面包（圆鼓形，带座）
#let bigjar(x, y, r) = {
  draw.circle(P(x, y), radius: r * u, fill: rgb("#9a9a96"), stroke: (paint: gd, thickness: 0.8pt))
  draw.line(P(x - r * 0.5, y - r * 0.6), P(x + r * 0.2, y - r * 0.8), stroke: (paint: glo, thickness: 1.8pt))
  draw.line(P(x, y + r * 0.9), P(x, y + r * 1.2), stroke: (paint: gd, thickness: 2pt))
  draw.line(P(x - r * 0.6, y + r * 1.2), P(x + r * 0.6, y + r * 1.2), stroke: (paint: gd, thickness: 1.6pt))
  draw.line(P(x - r * 0.9, y), P(x + r * 0.9, y), stroke: (paint: gd, thickness: 0.8pt))
}
// 小罐
#let pot(x, y, s: 1) = {
  draw.line(P(x - 4 * s, y - 14 * s), P(x + 4 * s, y - 14 * s), P(x + 6 * s, y - 8 * s), P(x + 5 * s, y), P(x - 5 * s, y),
    P(x - 6 * s, y - 8 * s), close: true, fill: rgb("#8a8a86"), stroke: (paint: gd, thickness: 0.6pt))
}
// 供桌/高台（台面 + 两腿 + 上置物）
#let table(x, y, w, h, items: 1) = {
  draw.line(P(x, y - 4), P(x + w, y - 4), stroke: (paint: gd, thickness: 2pt))
  draw.line(P(x + 4, y - 4), P(x + 4, y + h), stroke: (paint: gd, thickness: 1.6pt))
  draw.line(P(x + w - 4, y - 4), P(x + w - 4, y + h), stroke: (paint: gd, thickness: 1.6pt))
  for k in range(items) { pot(x + w * (k + 0.5) / items, y - 6, s: 0.8) }
}
// 梯状高台/格架
#let ladder(x, y, w, h, rungs: 5) = {
  draw.rect(P(x, y - h), P(x + w, y), fill: rgb("#b2b2ae"), stroke: (paint: gd, thickness: 0.8pt))
  for k in range(rungs + 1) { draw.line(P(x, y - h + k * h / rungs), P(x + w, y - h + k * h / rungs), stroke: (paint: gd, thickness: 0.7pt)) }
  draw.line(P(x + w / 2, y - h), P(x + w / 2, y), stroke: (paint: gd, thickness: 0.7pt))
}
// 马 + 骑者
#let horse(x, y, s: 1, rider: true) = {
  let c = rgb("#5a5a56")
  // 躯干
  draw.line(P(x - 22 * s, y - 16 * s), P(x - 8 * s, y - 24 * s), P(x + 16 * s, y - 22 * s), P(x + 26 * s, y - 14 * s),
    P(x + 22 * s, y - 4 * s), P(x - 6 * s, y - 4 * s), P(x - 20 * s, y - 8 * s), close: true, fill: c, stroke: none)
  // 四腿
  for dx in (-18, -12, 12, 20) { draw.line(P(x + dx * s, y - 6 * s), P(x + (dx + 2) * s, y + 12 * s), stroke: (paint: c, thickness: 2 * s)) }
  // 颈与头（朝右）
  draw.line(P(x + 20 * s, y - 18 * s), P(x + 32 * s, y - 36 * s), P(x + 40 * s, y - 34 * s), P(x + 36 * s, y - 26 * s),
    P(x + 28 * s, y - 12 * s), stroke: (paint: c, thickness: 2.6 * s))
  // 尾
  draw.line(P(x - 22 * s, y - 18 * s), P(x - 32 * s, y - 12 * s), stroke: (paint: c, thickness: 1.8 * s))
  if rider {
    draw.line(P(x - 2 * s, y - 40 * s), P(x + 4 * s, y - 40 * s), P(x + 6 * s, y - 22 * s), P(x - 4 * s, y - 22 * s), close: true,
      fill: rgb("#42423e"), stroke: none)
    draw.circle(P(x + 1 * s, y - 45 * s), radius: 3 * s * u, fill: rgb("#42423e"), stroke: none)
    draw.line(P(x + 4 * s, y - 36 * s), P(x + 18 * s, y - 42 * s), stroke: (paint: rgb("#42423e"), thickness: 1.8 * s))
  }
}
// 星（八芒）
#let star(x, y, r) = {
  for k in range(4) {
    let a = k * 45deg
    let dx = r * calc.cos(a)
    let dy = r * calc.sin(a)
    draw.line(P(x - dx, y - dy), P(x + dx, y + dy), stroke: (paint: rgb("#3e3e3a"), thickness: 1.5pt))
  }
  draw.circle(P(x, y), radius: r * 0.3 * u, fill: rgb("#3e3e3a"), stroke: none)
}
// 棕榈
#let palm(x, y, s: 1) = {
  draw.line(P(x, y), P(x, y - 30 * s), stroke: (paint: gd, thickness: 1.1pt))
  for k in range(5) {
    let a = (-70 + k * 35) * 1deg
    draw.line(P(x, y - 30 * s), P(x + 12 * s * calc.cos(a), y - 30 * s - 10 * s * calc.sin(a) - 3 * s),
      stroke: (paint: gd, thickness: 0.8pt))
  }
}
// 小兽（侧视）
#let animal(x, y, s: 1, dark: false) = {
  let c = if dark { rgb("#44443e") } else { rgb("#6a6a66") }
  draw.line(P(x - 12 * s, y - 4 * s), P(x - 4 * s, y - 10 * s), P(x + 8 * s, y - 8 * s), P(x + 14 * s, y - 4 * s),
    P(x + 6 * s, y), P(x - 10 * s, y), close: true, fill: c, stroke: none)
  for dx in (-9, -4, 5, 9) { draw.line(P(x + dx * s, y), P(x + dx * s, y + 9 * s), stroke: (paint: c, thickness: 1.2 * s)) }
  draw.line(P(x + 10 * s, y - 6 * s), P(x + 16 * s, y - 12 * s), stroke: (paint: c, thickness: 1.5 * s))
}
// 鸟（立/卧，长尾）
#let bird(x, y, s: 1) = {
  let c = rgb("#5a5a56")
  draw.line(P(x - 10 * s, y - 6 * s), P(x - 2 * s, y - 14 * s), P(x + 12 * s, y - 12 * s), P(x + 18 * s, y - 8 * s),
    P(x + 12 * s, y - 4 * s), P(x + 2 * s, y - 2 * s), close: true, fill: c, stroke: none)
  draw.line(P(x, y - 12 * s), P(x - 8 * s, y - 20 * s), stroke: (paint: c, thickness: 2 * s))
  draw.line(P(x + 14 * s, y - 12 * s), P(x + 20 * s, y - 18 * s), stroke: (paint: c, thickness: 1.4 * s))
  // 尾羽
  draw.line(P(x - 8 * s, y - 6 * s), P(x - 26 * s, y - 4 * s), stroke: (paint: c, thickness: 1.6 * s))
}
// 鱼（侧视）
#let fish(x, y, s: 1) = {
  let c = rgb("#6a6a66")
  draw.line(P(x - 14 * s, y), P(x - 4 * s, y - 6 * s), P(x + 10 * s, y - 4 * s), P(x + 14 * s, y),
    P(x + 8 * s, y + 5 * s), P(x - 6 * s, y + 5 * s), close: true, fill: c, stroke: none)
  draw.line(P(x - 14 * s, y), P(x - 22 * s, y - 7 * s), P(x - 22 * s, y + 7 * s), close: true, fill: c, stroke: none)
  draw.circle(P(x + 7 * s, y - 1 * s), radius: 1.3 * s * u, fill: rgb("#d8d8d4"), stroke: none)
}
// 山形/三角纹
#let zigzag(x0, y0, x1, h, n: 10) = {
  let step = (x1 - x0) / n
  for k in range(n) { draw.line(P(x0 + k * step, y0), P(x0 + (k + 0.5) * step, y0 - h), P(x0 + (k + 1) * step, y0), stroke: (paint: gd, thickness: 1pt)) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= Sor 1495 =================
  band(12, 12, 240, 86, (x0, y0, x1, y1) => {
    // 左端高台构件
    ladder(x0 + 6, y1 - 6, 16, 56, rungs: 4)
    // 行列人物
    for k in range(5) { person(x0 + 40 + k * 24, y1 - 6, s: 1.1, dark: calc.even(k)) }
    // 中间大容器/器物
    draw.circle(P(x0 + 160, y0 + 42), radius: 13 * u, fill: rgb("#8a8a86"), stroke: (paint: gd, thickness: 0.8pt))
    // 右侧高台/建筑
    ladder(x0 + 184, y1 - 6, 18, 56, rungs: 4)
    for k in range(2) { person(x0 + 212 + k * 12, y1 - 6, s: 0.9, dark: true) }
  })
  cap(12, 102, "Sor 1495")

  // ================= Sor 1528 =================
  band(264, 30, 384, 86, (x0, y0, x1, y1) => {
    // 两格：各一坐像与兽/供台
    draw.line(P(x0 + 60, y0 + 6), P(x0 + 60, y1 - 6), stroke: (paint: gd, thickness: 1.2pt))
    seated(x0 + 24, y1 - 18, s: 1.0)
    animal(x0 + 44, y0 + 40, s: 0.85, dark: true)
    seated(x0 + 82, y1 - 18, s: 1.0, dark: true)
    animal(x0 + 104, y0 + 40, s: 0.85)
  })
  cap(264, 102, "Sor 1528")

  // ================= Sor 1317 =================
  band(432, 12, 764, 88, (x0, y0, x1, y1) => {
    // 长列：坐像与立像交替，右端供台
    for k in range(6) { seated(x0 + 26 + k * 46, y1 - 16, s: 1.0, dark: calc.even(k)) }
    for k in range(3) { person(x0 + 58 + k * 46, y1 - 8, s: 1.05, dark: calc.odd(k), arm: 1) }
    table(x0 + 286, y1 - 8, 34, 16, items: 2)
    person(x0 + 272, y1 - 8, s: 1.05, arm: 1)
  })
  cap(432, 104, "Sor 1317")

  // ================= Sor 644 =================
  band(800, 30, 994, 84, (x0, y0, x1, y1) => {
    for k in range(4) { seated(x0 + 22 + k * 42, y1 - 16, s: 0.95, dark: calc.even(k)) }
    // 高脚供台
    table(x0 + 150, y1 - 10, 30, 26, items: 1)
    // 上方横档
    draw.line(P(x0 + 4, y0 + 8), P(x1 - 4, y0 + 8), stroke: (paint: gd, thickness: 1.4pt))
  })
  cap(800, 104, "Sor 644")

  // ================= Sor 1428（大型场景） =================
  band(14, 96, 506, 258, (x0, y0, x1, y1) => {
    // 左：大罐/面包 + 立像 + 供桌
    bigjar(x0 + 42, y0 + 92, 32)
    person(x0 + 96, y1 - 26, s: 1.9, arm: 1)
    // 中：高脚供台 + 器皿
    table(x0 + 132, y0 + 120, 60, 52, items: 3)
    // 梯状高台/格架
    ladder(x0 + 214, y1 - 22, 38, 110, rungs: 7)
    // 第二组
    bigjar(x0 + 316, y0 + 92, 32)
    person(x0 + 372, y1 - 26, s: 1.9, dark: true, arm: 1)
    table(x0 + 408, y0 + 120, 60, 52, items: 3)
    ladder(x0 + 462, y1 - 22, 28, 110, rungs: 7)
    // 顶部横梁与符号（星/菱形）
    draw.line(P(x0 + 6, y0 + 14), P(x1 - 6, y0 + 14), stroke: (paint: gd, thickness: 1.8pt))
    for xx in (x0 + 70, x0 + 128, x0 + 282, x0 + 342) {
      draw.line(P(xx, y0 + 22), P(xx + 9, y0 + 31), P(xx, y0 + 40), P(xx - 9, y0 + 31), close: true, stroke: (paint: gd, thickness: 1pt))
    }
    // 底部横条
    draw.line(P(x0 + 6, y1 - 14), P(x1 - 6, y1 - 14), stroke: (paint: gd, thickness: 1.4pt))
  })
  cap(14, 272, "Sor 1428")

  // ================= Sor 1085 =================
  band(516, 146, 742, 222, (x0, y0, x1, y1) => {
    // 三匹马与骑者（有横向分栏线）
    draw.line(P(x0 + 4, y0 + 14), P(x1 - 4, y0 + 14), stroke: (paint: gd, thickness: 1.2pt))
    for k in range(3) { horse(x0 + 44 + k * 60, y1 - 22, s: 1.2, rider: true) }
    // 右端供台/立架
    table(x0 + 196, y1 - 30, 24, 22, items: 1)
    draw.line(P(x0 + 4, y0 + 26), P(x1 - 4, y1 - 30), stroke: (paint: gd, thickness: 0.8pt))
  })
  cap(516, 240, "Sor 1085")

  // ================= Sor 622 =================
  band(774, 150, 1002, 218, (x0, y0, x1, y1) => {
    // 上下几何纹带 + 中部棕榈与兽
    for k in range(14) {
      draw.line(P(x0 + 8 + k * 15, y0 + 10), P(x0 + 15 + k * 15, y0 + 20), P(x0 + 8 + k * 15, y0 + 30), stroke: (paint: gd, thickness: 0.9pt))
    }
    palm(x0 + 56, y1 - 12, s: 1.0)
    animal(x0 + 100, y0 + 34, s: 1.0)
    animal(x0 + 140, y0 + 40, s: 0.9, dark: true)
    palm(x0 + 180, y1 - 12, s: 1.0)
    // 下缘波浪线
    draw.hobby(P(x0 + 8, y1 - 10), P(x0 + 30, y1 - 18), P(x0 + 56, y1 - 10), P(x0 + 82, y1 - 18),
      P(x0 + 110, y1 - 10), P(x0 + 140, y1 - 18), P(x0 + 170, y1 - 10), P(x0 + 200, y1 - 18),
      stroke: (paint: gd, thickness: 1pt))
  })
  cap(774, 236, "Sor 622")

  // ================= Sor 195 =================
  band(12, 276, 252, 350, (x0, y0, x1, y1) => {
    // 坐像行列与树/植物
    palm(x0 + 22, y1 - 10, s: 1.1)
    for k in range(4) { seated(x0 + 56 + k * 38, y1 - 22, s: 1.15, dark: calc.even(k)) }
    palm(x0 + 214, y1 - 10, s: 1.1)
    draw.line(P(x0 + 6, y0 + 10), P(x1 - 6, y0 + 10), stroke: (paint: gd, thickness: 1.2pt))
  })
  cap(12, 366, "Sor 195")

  // ================= Sor 528 =================
  band(304, 280, 566, 362, (x0, y0, x1, y1) => {
    // 上排：星、持矛人物；下排：兽与兽
    draw.line(P(x0 + 6, y0 + 42), P(x1 - 6, y0 + 42), stroke: (paint: gd, thickness: 1.2pt))
    for k in range(3) { star(x0 + 32 + k * 74, y0 + 20, 9) }
    for k in range(3) { person(x0 + 56 + k * 74, y0 + 44, s: 1.1, dark: calc.odd(k), arm: 1) }
    // 矛
    for k in range(3) {
      draw.line(P(x0 + 66 + k * 74, y0 + 10), P(x0 + 62 + k * 74, y0 + 46), stroke: (paint: gd, thickness: 1.1pt))
    }
    animal(x0 + 30, y1 - 18, s: 1.1)
    animal(x0 + 96, y1 - 18, s: 1.1, dark: true)
    animal(x0 + 160, y1 - 18, s: 1.1)
    animal(x0 + 222, y1 - 18, s: 1.1, dark: true)
  })
  cap(304, 378, "Sor 528")

  // ================= Sor 1427 =================
  band(724, 270, 1004, 388, (x0, y0, x1, y1) => {
    // 上饰带（小方格）
    for k in range(16) {
      draw.rect(P(x0 + 8 + k * 17, y0 + 6), P(x0 + 20 + k * 17, y0 + 16), fill: rgb("#a2a29e"), stroke: (paint: gd, thickness: 0.5pt))
    }
    draw.line(P(x0 + 6, y0 + 20), P(x1 - 6, y0 + 20), stroke: (paint: gd, thickness: 1.2pt))
    // 中排：站立人物与高台/栅栏
    for k in range(4) { person(x0 + 30 + k * 58, y0 + 76, s: 1.15, dark: calc.even(k), arm: 1) }
    ladder(x0 + 204, y0 + 76, 30, 52, rungs: 4)
    draw.line(P(x0 + 6, y0 + 80), P(x1 - 6, y0 + 80), stroke: (paint: gd, thickness: 1.4pt))
    // 下三角/山形纹带
    zigzag(x0 + 8, y1 - 10, x1 - 8, 22, n: 18)
    draw.line(P(x0 + 6, y1 - 10), P(x1 - 6, y1 - 10), stroke: (paint: gd, thickness: 1.2pt))
  })
  cap(724, 402, "Sor 1427")

  // ================= Sor 1025 =================
  band(140, 426, 506, 494, (x0, y0, x1, y1) => {
    // 群鸟（上行）与水禽/鱼（下行）
    for k in range(5) { bird(x0 + 42 + k * 64, y0 + 32, s: 1.15) }
    for k in range(3) { fish(x0 + 60 + k * 92, y1 - 16, s: 1.2) }
    for k in range(2) { bird(x0 + 170 + k * 96, y1 - 14, s: 1.0) }
    draw.line(P(x0 + 6, y0 + 10), P(x1 - 6, y0 + 10), stroke: (paint: gd, thickness: 1.1pt))
  })
  cap(140, 510, "Sor 1025")

  // ================= Sor 1025（第二件：另一组鸟与鱼） =================
  band(560, 426, 908, 494, (x0, y0, x1, y1) => {
    for k in range(3) { fish(x0 + 60 + k * 96, y0 + 34, s: 1.15) }
    for k in range(4) { bird(x0 + 46 + k * 76, y1 - 18, s: 1.1) }
    draw.line(P(x0 + 6, y0 + 10), P(x1 - 6, y0 + 10), stroke: (paint: gd, thickness: 1.1pt))
  })
  cap(560, 510, "Sor 1025")

  // ================= 比例尺 0–3 cm =================
  let sx = 856
  let sy = 656
  let seg = 22
  for k in range(6) {
    draw.rect(P(sx + k * seg, sy), P(sx + (k + 1) * seg, sy + 5),
      fill: if calc.even(k) { rgb("#1a1a1a") } else { rgb("#f4f4f4") }, stroke: (paint: rgb("#1a1a1a"), thickness: 0.4pt))
  }
  // 两端上伸竖线
  draw.line(P(sx, sy - 16), P(sx, sy + 8), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(sx + 6 * seg, sy - 16), P(sx + 6 * seg, sy + 8), stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(sx, sy - 26), text(size: 9pt)[0], anchor: "center")
  draw.content(P(sx + 6 * seg + 36, sy - 26), text(size: 9pt)[3 cm], anchor: "center")
})
