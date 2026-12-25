// =====================================================================
// 图 4.10 —— 电子散热器/风扇与带翅片散热器的 GPU 电路板
// 原图：figures/fig04-10.png（1751×2006 px）
// 说明：实物照片用灰阶矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 2006
#let u = W / 1751
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 散热器：矩形底座 + 竖直翅片
#let heatsink(cx, cy, w, h, n-fin) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: rgb("#bdbdbd"), stroke: 1.6pt)
  for i in range(n-fin) {
    let x = cx - w / 2 + 12 + i * (w - 24) / calc.max(n-fin - 1, 1)
    draw.line(P(x, cy - h / 2 + 8), P(x, cy + h / 2 - 8), stroke: (paint: rgb("#555"), thickness: 2pt))
  }
}

// 风扇
#let fan(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u * 1cm, fill: rgb("#444444"), stroke: 2pt)
  for k in range(7) {
    let a = k / 7 * 360deg
    let x1 = cx + r * 0.85 * calc.cos(a)
    let y1 = cy + r * 0.85 * calc.sin(a)
    let x2 = cx + r * 0.3 * calc.cos(a + 40deg)
    let y2 = cy + r * 0.3 * calc.sin(a + 40deg)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#222222"), thickness: 4pt))
  }
  draw.circle(P(cx, cy), radius: r * 0.28 * u * 1cm, fill: rgb("#c9c9c9"), stroke: 1.4pt)
}

#context canvas({
  draw.rect(P(0, 0), P(1751, 2006), fill: white, stroke: none)

  // ---------- 上排 3 件 ----------
  // 左：带翅片散热器（斜视）
  draw.rect(P(100, 150), P(520, 470), fill: rgb("#d0d0d0"), stroke: 1.6pt)
  for i in range(10) {
    let x = 130 + i * 38
    draw.line(P(x, 160), P(x - 50, 460), stroke: (paint: rgb("#999999"), thickness: 6pt))
  }
  // 中：带风扇的散热器
  heatsink(930, 300, 300, 280, 12)
  fan(850, 290, 105)
  // 右：黑色大散热器
  draw.rect(P(1200, 100), P(1600, 480), fill: rgb("#4a4a4a"), stroke: 1.6pt)
  for i in range(14) {
    let x = 1225 + i * 26
    draw.line(P(x, 115), P(x, 465), stroke: (paint: rgb("#222222"), thickness: 2pt))
  }

  // ---------- 中：两个带风扇的散热器 ----------
  for cx in (160, 460) {
    draw.rect(P(cx - 140, 640), P(cx + 140, 1040), fill: rgb("#c4c4c4"), stroke: 1.6pt)
    // 底部翅片/底座
    draw.rect(P(cx - 140, 900), P(cx + 140, 1080), fill: rgb("#a9a9a9"), stroke: 1.4pt)
    for i in range(16) {
      let x = cx - 125 + i * 16
      draw.line(P(x, 910), P(x, 1070), stroke: 1.4pt)
    }
    fan(cx, 760, 120)
    // 螺丝柱
    for sx in (cx - 120, cx + 120) {
      draw.circle(P(sx, 675), radius: 12 * u * 1cm, fill: rgb("#888"), stroke: 1pt)
    }
  }

  // ---------- 下：GPU 电路板 ----------
  draw.rect(P(120, 1120), P(1650, 1500), fill: rgb("#d6d6d6"), stroke: 1.8pt)
  // 电路板走线与元件
  for i in range(16) {
    let y = 1160 + i * 20
    draw.line(P(150, y), P(400, y + 15), stroke: (paint: rgb("#8a8a8a"), thickness: 1pt))
  }
  // 左侧电解电容
  for i in range(3) {
    draw.circle(P(320 + i * 90, 1240), radius: 36 * u * 1cm, fill: rgb("#333"), stroke: 1.4pt)
    draw.circle(P(320 + i * 90, 1240), radius: 24 * u * 1cm, fill: rgb("#777"), stroke: 1pt)
  }
  // 黑色大散热器（中右）
  draw.rect(P(620, 1180), P(1520, 1470), fill: rgb("#3f3f3f"), stroke: 1.8pt)
  for i in range(22) {
    let x = 645 + i * 40
    draw.line(P(x, 1195), P(x, 1455), stroke: (paint: rgb("#222222"), thickness: 2.4pt))
  }
  // 右侧接口
  draw.rect(P(1540, 1210), P(1650, 1380), fill: rgb("#b0b0b0"), stroke: 1.4pt)
  for i in range(8) {
    draw.line(P(1550 + i * 12, 1230), P(1550 + i * 12, 1360), stroke: 1pt)
  }
  // 底部金手指
  for i in range(26) {
    let x = 680 + i * 24
    draw.line(P(x, 1500), P(x, 1545), stroke: (paint: rgb("#c9a227"), thickness: 4pt))
  }
})
