// ============================================================
// 练习题图（p721 第 1 题）—— 2016 年各环节年度总能耗横向条形图
// 类别：YouTube Servers / Core and Metro Network / Access Network /
//       User Devices / Cellular Mobile Network
// 五种纹理填充：小菱形网纹、大菱形网纹、点阵、水平细线、斜线
// 原图：figures/fig_ex_p721_1.png（1165×816 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1165
#let H = 816
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let grid = rgb("#8f8f8f")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 12pt)

// 虚线网格样式（与原图 5px 实 / 4.5px 空 的浅灰短划线一致）
#let grid-st = (paint: grid, thickness: 0.6pt, dash: (1.9pt, 1.8pt))
// 图框与条形边框
#let frame-st = (paint: ink, thickness: 1.0pt)
#let bar-st = (paint: ink, thickness: 0.8pt)

// 矩形内斜线 / 交叉网纹的裁剪绘制（mathematical clip）
// dir = 1："/" 方向（x + y = c）；dir = -1："\" 方向（x − y = c）
#let hatch(x0, y0, x1, y1, dir: 1, period: 14, th: 1pt) = {
  let c = if dir == 1 { x0 + y0 } else { x0 - y1 }
  let cend = if dir == 1 { x1 + y1 } else { x1 - y0 }
  while c <= cend {
    let lo = if dir == 1 { calc.max(x0, c - y1) } else { calc.max(x0, c + y0) }
    let hi = if dir == 1 { calc.min(x1, c - y0) } else { calc.min(x1, c + y1) }
    if hi > lo {
      let ya = if dir == 1 { c - lo } else { lo - c }
      let yb = if dir == 1 { c - hi } else { hi - c }
      draw.line(P(lo, ya), P(hi, yb), stroke: (paint: ink, thickness: th))
    }
    c += period
  }
}

// 点阵填充
#let dots(x0, x1, y0, y1, dx: 7.15, dy: 7.15, r: 1.9) = {
  let y = y0
  while y <= y1 {
    let x = x0
    while x <= x1 {
      draw.circle(P(x, y), radius: r * u, fill: ink, stroke: none)
      x += dx
    }
    y += dy
  }
}
// 水平条纹填充
#let hstripes(x0, x1, ys, th: 0.85pt) = {
  for y in ys {
    draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: th))
  }
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 标题 ----------
  draw.content(P(619, 20), anchor: "center",
    text(size: 12.6pt, fill: ink)[Annual Total Energy Consumption (2016-01-01– 2017-01-01)])

  // ---------- 条形（先画条，网格线压在其上） ----------
  // 1) YouTube Servers：小菱形交叉网纹
  draw.rect(P(156, 101), P(196, 172), fill: white, stroke: bar-st)
  hatch(156, 101, 196, 172, dir: 1, period: 11, th: 0.75pt)
  hatch(156, 101, 196, 172, dir: -1, period: 11, th: 0.75pt)

  // 2) Core and Metro Network：大菱形交叉网纹
  draw.rect(P(156, 240), P(364, 311), fill: white, stroke: bar-st)
  hatch(156, 240, 364, 311, dir: 1, period: 18, th: 0.95pt)
  hatch(156, 240, 364, 311, dir: -1, period: 18, th: 0.95pt)

  // 3) Access Network：点阵
  draw.rect(P(156, 377), P(645, 448), fill: white, stroke: bar-st)
  dots(159.5, 643, 387.2, 445, dx: 7.15, dy: 7.15, r: 1.65)

  // 4) User Devices：水平细线条纹（无外框，仅上沿加粗）
  draw.line(P(156, 515.5), P(835, 515.5), stroke: (paint: ink, thickness: 1.2pt))
  hstripes(156, 835, (520.5, 531, 541.5, 552.5, 563.5, 574.5, 584.5), th: 0.85pt)

  // 5) Cellular Mobile Network：单斜线（/）
  draw.rect(P(156, 652), P(1102, 720), fill: white, stroke: bar-st)
  hatch(156, 652, 1102, 720, dir: 1, period: 11, th: 1.0pt)

  // ---------- 网格虚线（覆盖在条形之上） ----------
  for y in (137, 274, 412.5, 551.5, 687.5) {
    draw.line(P(156, y), P(1147, y), stroke: grid-st)
  }
  for x in (266.5, 377.5, 488, 598.5, 708.5, 819, 930, 1041) {
    draw.line(P(x, 68), P(x, 723), stroke: grid-st)
  }

  // ---------- 外框 ----------
  draw.rect(P(155, 68), P(1147, 723), stroke: frame-st)

  // ---------- 类别标签（右侧对齐于坐标轴左侧） ----------
  let cat(cx, cy, s) = {
    draw.content(P(cx, cy), anchor: "east", text(size: 12pt, fill: ink, s))
  }
  cat(135, 118, [YouTube])
  cat(135, 158, [Servers])
  cat(135, 244, [Core and])
  cat(135, 284, [Metro])
  cat(135, 323, [Network])
  cat(135, 396, [Access])
  cat(135, 435, [Network])
  cat(135, 532, [User])
  cat(135, 572, [Devices])
  cat(135, 658, [Cellular])
  cat(135, 698, [Mobile])
  cat(135, 736, [Network])

  // ---------- 横轴刻度数值 ----------
  for (x, s) in ((155, "0"), (266.5, "1000"), (377.5, "2000"), (488, "3000"),
                 (598.5, "4000"), (708.5, "5000"), (819, "6000"),
                 (930, "7000"), (1041, "8000")) {
    draw.content(P(x, 787), anchor: "center", text(size: 11.6pt, fill: ink, s))
  }
}, length: 1cm)
