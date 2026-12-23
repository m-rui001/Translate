// =====================================================================
// 图 3.75 —— 高速显微图像预处理与两相液滴识别（Mask/RCNN、Hummingbird）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_75.png（1047×665 px）
//
// 左：三帧灰度图（RGB filter 预处理）；中上/右上：伪彩液滴图像（Mask、RCNN）；
// 中下/右下：灰度图与绿色圆环标注（Hummingbird Algorithm）。
// 显微照片用灰阶/伪彩色阶与圆斑做矢量示意近似，位置、文字、比例尺对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1047
#set page(width: W * 1cm, height: 665 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en", fill: black)

#let P(x, y) = (x * u, -y * u)

// 颜色
#let c-blk = rgb("#221F20")
#let c-grn = rgb("#8CC63F")

// ---- 灰度显微图（示意近似）：径向亮斑 + 暗环 ------------------------
#let gray-photo(x0, y0, x1, y1, cx, cy, rad, dark-bg: true) = {
  let w = x1 - x0
  let h = y1 - y0
  // 底色
  draw.rect(P(x0, y0), P(x1, y1), fill: if dark-bg { rgb("#2E2E2E") } else { rgb("#6E6E6E") }, stroke: none)
  // 逐层同心圆模拟液滴亮中心向暗边过渡
  let n = 18
  for k in range(n) {
    let t = k / (n - 1)
    let r = rad * (1 - 0.75 * t)
    let g = if dark-bg { 40 + 190 * (1 - t) } else { 90 + 110 * (1 - t) }
    let gi = int(calc.round(g))
    let col = rgb(gi, gi, gi)
    draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
  }
  // 暗环斑点
  let spots = ((0.32, 0.30, 0.09), (0.55, 0.22, 0.07), (0.66, 0.55, 0.08), (0.40, 0.68, 0.07), (0.25, 0.55, 0.05))
  for (fx, fy, fr) in spots {
    draw.circle(P(cx - rad + 2 * rad * fx, cy - rad + 2 * rad * fy), radius: fr * rad * 0.5 * u,
      fill: rgb("#3A3A3A"), stroke: (paint: rgb("#9A9A9A"), thickness: 0.8pt))
  }
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: rgb("#1A1A1A"), thickness: 0.8pt))
}

// ---- 伪彩显微图（示意近似）：亮黄绿底 + 彩色散斑 --------------------
#let color-photo(x0, y0, x1, y1, cx, cy, rad) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#1E1E1E"), stroke: none)
  // 彩色同心圆（黄→绿→白）
  let n = 16
  for k in range(n) {
    let t = k / (n - 1)
    let r = rad * (1 - 0.78 * t)
    let col = if t < 0.45 { rgb("#2E7D3A") } else if t < 0.62 { rgb("#8CC63F") } else if t < 0.74 { rgb("#D9E04A") } else if t < 0.86 { rgb("#F7F2A0") } else { rgb("#FFF9D8") }
    draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
  }
  // 散斑（红/蓝/绿/品红小圆）
  let cols = (rgb("#E8274B"), rgb("#1F7AC8"), rgb("#8CC63F"), rgb("#C83A9A"), rgb("#F2C500"))
  let seed = (7, 13, 29, 41, 53)
  for k in range(90) {
    let rr = rad * (0.12 + 0.78 * calc.rem(k * 37, 100) / 100)
    let px = cx + rr * calc.cos(k * 0.93)
    let py = cy + rr * calc.sin(k * 1.37)
    if px > x0 + 8 and px < x1 - 8 and py > y0 + 8 and py < y1 - 8 {
      let c = cols.at(calc.rem(k, 5))
      draw.circle(P(px, py), radius: (1.6 + calc.rem(k, 4) * 0.9 + 0.1) * u, fill: c, stroke: none)
    }
  }
  // 两个较大液滴（蓝紫边环）
  draw.circle(P(cx + 30, cy - 45), radius: 22 * u, fill: rgb("#5B4FA8"), stroke: (paint: rgb("#D9A0D0"), thickness: 2pt))
  draw.circle(P(cx + 30, cy - 45), radius: 12 * u, fill: rgb("#7A6FC0"), stroke: none)
  draw.circle(P(cx - 20, cy + 55), radius: 12 * u, fill: rgb("#E08AB8"), stroke: (paint: rgb("#C84A8A"), thickness: 2pt))
}

// ---- 白色比例尺（带 “1000 µm” 文字） --------------------------------
#let scale-bar(x, y) = {
  draw.rect(P(x, y), P(x + 56, y + 7), fill: white, stroke: none)
  draw.content(P(x + 28, y - 11), anchor: "center", text(size: 8pt, fill: white)[1000 µm])
}
// 白色角标（显微视野角）
#let corner(x, y, dx, dy) = {
  draw.line(P(x, y), P(x + dx, y), stroke: (paint: white, thickness: 1.6pt))
  draw.line(P(x, y), P(x, y + dy), stroke: (paint: white, thickness: 1.6pt))
}
// 白底条件框
#let callout(x0, y0, x1, y1, lines) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 4 * u, fill: white, stroke: (paint: c-blk, thickness: 1.1pt))
  for (i, s) in lines.enumerate() {
    draw.content(P(x0 + 12, y0 + 17 + i * 18), anchor: "west", text(size: 10pt, s))
  }
}
// 水平箭头
#let arrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1 - 6, y), stroke: (paint: c-blk, thickness: 1.5pt))
  draw.line(P(x1, y), P(x1 - 14, y - 7), stroke: (paint: c-blk, thickness: 1.5pt))
  draw.line(P(x1, y), P(x1 - 14, y + 7), stroke: (paint: c-blk, thickness: 1.5pt))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1047, 665), fill: white, stroke: none)

  // ---- 一、左侧三帧灰度图 + 预处理括号 ------------------------------
  gray-photo(8, 10, 182, 137, 98, 76, 55)
  gray-photo(8, 140, 182, 268, 96, 205, 55)
  gray-photo(8, 272, 182, 400, 98, 338, 58)
  // 大括号
  draw.line(P(186, 12), P(205, 12), P(205, 180), P(219, 205), P(205, 232), P(205, 397), P(186, 397),
    stroke: (paint: c-blk, thickness: 1.3pt))
  draw.content(P(86, 435), anchor: "center", text(size: 11pt)[Pre-Processing:])
  draw.content(P(86, 458), anchor: "center", text(size: 11pt)[RGB filter])

  // ---- 二、中上：伪彩图（Mask 前） -----------------------------------
  color-photo(244, 88, 604, 350, 430, 228, 120)
  corner(246, 348, 24, -18)
  corner(602, 90, -24, 18)
  scale-bar(494, 326)
  callout(425, 68, 578, 205, ("Water", "hydrogen", "n = 1000 rpm", "p = 5 bar", "T = 76 °C"))
  // 箭头 + Mask / RCNN
  arrow(600, 690, 214)
  draw.content(P(636, 194), anchor: "center", text(size: 11pt)[Mask])
  draw.content(P(636, 246), anchor: "center", text(size: 11pt)[RCNN])

  // ---- 三、右上：伪彩图（Mask 后） -----------------------------------
  color-photo(716, 90, 1040, 352, 880, 228, 122)
  corner(718, 350, 24, -18)
  corner(1038, 92, -24, 18)
  scale-bar(968, 328)

  // ---- 四、中下：灰度图（Hummingbird 前） ----------------------------
  draw.rect(P(244, 385), P(604, 648), fill: rgb("#6E6E6E"), stroke: none)
  // 淡圆形气泡
  for (bx, by, br) in ((280, 470, 34), (420, 520, 26), (330, 560, 28), (500, 450, 22), (390, 600, 30), (540, 580, 24)) {
    draw.circle(P(bx, by), radius: br * u, fill: rgb("#7C7C7C"), stroke: (paint: rgb("#9A9A9A"), thickness: 1.6pt))
  }
  corner(246, 646, 24, -18)
  corner(602, 387, -24, 18)
  scale-bar(494, 622)
  callout(378, 370, 578, 510, ("Water,1-Dodecene", "(90:10)", "n = 1000 rpm", "p = 5 bar", "T = 76 °C"))
  // 箭头 + Hummingbird Algorithm
  arrow(600, 690, 605)
  draw.content(P(660, 512), anchor: "center", text(size: 11pt)[Hummingbird])
  draw.content(P(648, 562), anchor: "center", text(size: 11pt)[Algorithm])

  // ---- 五、右下：灰度图 + 绿色识别圆环 -------------------------------
  draw.rect(P(716, 385), P(1040, 648), fill: rgb("#6E6E6E"), stroke: none)
  for (bx, by, br) in ((790, 430, 20), (870, 500, 16), (760, 560, 24), (930, 600, 20)) {
    draw.circle(P(bx, by), radius: br * u, fill: rgb("#787878"), stroke: (paint: rgb("#8E8E8E"), thickness: 1.4pt))
  }
  // 绿色圆环标注
  for (gx, gy, gr) in ((782, 442, 9), (803, 480, 22), (748, 548, 15), (968, 450, 15), (810, 400, 6)) {
    draw.circle(P(gx, gy), radius: gr * u, fill: none, stroke: (paint: c-grn, thickness: 2.8pt))
  }
  corner(718, 646, 24, -18)
  corner(1038, 387, -24, 18)
  scale-bar(968, 622)
})
