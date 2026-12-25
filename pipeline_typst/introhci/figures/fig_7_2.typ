// ============================================================
// 图 7.2 —— 两个任务试次序列的界面示意：
// 上排（先高后低再中…）：滑动条目标值 33/50 → 14/14、37/43 → 12/12、34/34、41/41、18/20，
// 结果表情为中性；下排：数值 12、34、41、18 → 14、37 → 33/50，结果表情为微笑
// 原图：figures/fig_7_2.png（1435×572 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1435
#let H = 572
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let green = rgb("#3a9a3a")
#let red = rgb("#c03424")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 8pt)

// 一个 "tk" 窗口：rows = ((label, right, frac, right-color), ...)
#let tkwin(x, y, w, h, rows) = {
  // 窗体
  draw.rect(P(x, y), P(x + w, y + h), radius: 5 * u, fill: white,
    stroke: (paint: rgb("#8a8a8a"), thickness: 1.4pt))
  // 标题栏
  draw.rect(P(x + 1, y + 1), P(x + w - 1, y + 33), radius: 5 * u, fill: rgb("#d4d4d4"), stroke: none)
  draw.line(P(x + 1, y + 34), P(x + w - 1, y + 34), stroke: (paint: rgb("#9a9a9a"), thickness: 1.2pt))
  // 红黄绿三色按钮
  draw.circle(P(x + 18, y + 17), radius: 6 * u, fill: rgb("#e06050"), stroke: (paint: rgb("#a04038"), thickness: 1.2pt))
  draw.circle(P(x + 38, y + 17), radius: 6 * u, fill: rgb("#ecb040"), stroke: (paint: rgb("#b08030"), thickness: 1.2pt))
  draw.circle(P(x + 58, y + 17), radius: 6 * u, fill: rgb("#b8b8b0"), stroke: (paint: rgb("#888880"), thickness: 1.2pt))
  // 标题
  draw.content(P(x + w / 2, y + 18), anchor: "center", text(size: 8pt, fill: rgb("#333333"))[tk])

  // 各行滑动条
  let n = rows.len()
  let top = y + 36
  let area = h - 36 - 48
  let bh = area / n
  for (i, row) in rows.enumerate() {
    let ry = top + i * bh
    let (lab, right, frac, rc) = row
    // 灰色轨道
    let bar-x0 = x + 6
    let bar-x1 = x + w - 34
    let bar-y = ry + 26
    draw.rect(P(bar-x0, bar-y), P(bar-x1, bar-y + 20), fill: rgb("#d6d6d6"), stroke: none)
    // 滑块（白色小方块）
    let kw = 22
    let cx = bar-x0 + kw / 2 + frac * (bar-x1 - bar-x0 - kw)
    draw.rect(P(cx - kw / 2, bar-y - 2), P(cx + kw / 2, bar-y + 22), radius: 2 * u, fill: rgb("#f4f4f4"),
      stroke: (paint: rgb("#9a9a9a"), thickness: 1.2pt))
    draw.line(P(cx, bar-y + 3), P(cx, bar-y + 17), stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
    // 上方数值
    draw.content(P(cx, bar-y - 12), anchor: "center", text(size: 8pt, weight: "bold", fill: ink)[#lab])
    // 右侧目标值（绿/红）
    draw.content(P(x + w - 20, bar-y + 12), anchor: "east", text(size: 8pt, weight: "bold", fill: rc)[#right])
  }
  // "Next" 按钮
  draw.rect(P(x + w / 2 - 38, y + h - 44), P(x + w / 2 + 38, y + h - 16), radius: 5 * u,
    fill: rgb("#e8e8e8"), stroke: (paint: rgb("#b0b0b0"), thickness: 1.2pt))
  draw.content(P(x + w / 2, y + h - 30), anchor: "center", text(size: 7.8pt, fill: rgb("#444444"))[Next])
}

// 粗黑箭头
#let arr(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: rgb("#111111"), thickness: 6pt))
  draw.line(P(x1 + 2, y), P(x1 - 30, y - 17), P(x1 - 30, y + 17), fill: rgb("#111111"), stroke: none, close: true)
}

#let rows1 = (("33", "50", 0.66, red),)
#let rows2 = (("14", "14", 0.42, green), ("37", "43", 0.78, red))
#let rows3 = (("12", "12", 0.33, green), ("34", "34", 0.62, green), ("41", "41", 0.78, green), ("18", "20", 0.24, red))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排 =================
  tkwin(6, 6, 270, 290, rows1)
  tkwin(400, 6, 270, 290, rows2)
  tkwin(795, 6, 270, 290, rows3)
  arr(282, 382, 152)
  arr(677, 778, 152)
  arr(1072, 1174, 152)

  // 中性表情（上排右侧）
  draw.circle(P(1315, 150), radius: 72 * u, fill: rgb("#f7c42e"), stroke: (paint: rgb("#c88a10"), thickness: 3pt))
  draw.circle(P(1315, 150), radius: 62 * u, fill: rgb("#fbdc60"), stroke: none)
  // 眼睛（两段横条）
  draw.rect(P(1274, 124), P(1304, 136), radius: 6 * u, fill: rgb("#6a4a08"), stroke: none)
  draw.rect(P(1328, 124), P(1358, 136), radius: 6 * u, fill: rgb("#6a4a08"), stroke: none)
  // 平直的嘴
  draw.line(P(1284, 172), P(1348, 172), stroke: (paint: rgb("#6a4a08"), thickness: 7pt, cap: "round"))

  // ================= 下排 =================
  tkwin(6, 300, 270, 268, rows3)
  tkwin(400, 300, 270, 268, rows2)
  tkwin(795, 300, 270, 268, rows1)
  arr(282, 382, 420)
  arr(677, 778, 420)
  arr(1072, 1174, 420)

  // 微笑表情（下排右侧）
  draw.circle(P(1315, 425), radius: 72 * u, fill: rgb("#f7c42e"), stroke: (paint: rgb("#c88a10"), thickness: 3pt))
  draw.circle(P(1315, 425), radius: 62 * u, fill: rgb("#fbdc60"), stroke: none)
  // 眼睛（竖椭圆）
  draw.rect(P(1279, 393), P(1297, 427), radius: 9 * u, fill: rgb("#6a4a08"), stroke: none)
  draw.rect(P(1333, 393), P(1351, 427), radius: 9 * u, fill: rgb("#6a4a08"), stroke: none)
  // 张嘴微笑
  draw.line(..((1262, 442), (1274, 466), (1296, 482), (1315, 486), (1334, 482), (1356, 466), (1368, 442)).map(p => P(p.at(0), p.at(1))),
    fill: rgb("#5a3a05"), stroke: (paint: rgb("#5a3a05"), thickness: 3pt), close: true)
  // 上排牙齿（白色带）
  draw.line(P(1268, 444), P(1300, 452), P(1330, 452), P(1362, 444), P(1358, 456), P(1330, 462),
    P(1300, 462), P(1272, 456), fill: white, stroke: none, close: true)
}, length: 1cm)
