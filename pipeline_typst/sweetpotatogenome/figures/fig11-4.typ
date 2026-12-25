// ============================================================
// 图 11.4 甜薯表型采集 App 截图（样本详情：QR、亲本、元数据）
// 原图：figures/fig11-4.png（695×1428 px）
// 蓝色标题栏 + 信息卡片（含二维码）+ Parents/Metadata 面板。
// 二维码为确定性伪随机点阵示意，保留三个定位角。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": ink, pr

#let PW = 695
#let PH = 1428
#let W = 10.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let R(x0, y0, x1, y1, fill: none, stroke: none, r: 0) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: r * u)
#let T(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular") = draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, body))
#let S(col, t) = (paint: col, thickness: t)

#let blue = rgb("#3d509d")
#let blue2 = rgb("#324492")
#let orange = rgb("#e9532f")
#let linec = rgb("#6f6f6f")
#let txtc = rgb("#666666")

// 绘制二维码：左上角 (x0,y0)，边长 size，n×n 模块
#let qr(x0, y0, size, n, seed) = {
  let cell = size / n
  let inFinder(i, j) = {
    let f(i, j, o) = i >= o and i < o + 7 and j >= o and j < o + 7
    f(i, j, 0) or f(i, j, n - 7)
  }
  // 定位角 7×7
  for (fi, fj) in ((0, 0), (n - 7, 0), (0, n - 7)) {
    draw.rect(P(x0 + fi * cell, y0 + fj * cell), P(x0 + (fi + 7) * cell, y0 + (fj + 7) * cell), fill: white, stroke: none)
    draw.rect(P(x0 + fi * cell, y0 + fj * cell), P(x0 + (fi + 7) * cell, y0 + (fj + 7) * cell), fill: none, stroke: S(ink, 0.9pt))
    draw.rect(P(x0 + (fi + 1) * cell, y0 + (fj + 1) * cell), P(x0 + (fi + 6) * cell, y0 + (fj + 6) * cell), fill: ink, stroke: none)
    draw.rect(P(x0 + (fi + 2) * cell, y0 + (fj + 2) * cell), P(x0 + (fi + 5) * cell, y0 + (fj + 5) * cell), fill: white, stroke: none)
    draw.rect(P(x0 + (fi + 3) * cell, y0 + (fj + 3) * cell), P(x0 + (fi + 4) * cell, y0 + (fj + 4) * cell), fill: ink, stroke: none)
  }
  for i in range(n) {
    for j in range(n) {
      if not inFinder(i, j) and pr(i + j * n, seed) > 0.45 {
        draw.rect(P(x0 + i * cell, y0 + j * cell), P(x0 + (i + 1) * cell, y0 + (j + 1) * cell), fill: ink, stroke: none)
      }
    }
  }
}

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 手机外框 ----
  R(10, 10, 682, 1338, fill: rgb("#2a2a2a"), stroke: S(rgb("#666666"), 1.4pt), r: 56)
  R(26, 30, 666, 1320, fill: rgb("#0e0e0e"), r: 44)
  draw.circle(P(100, 70), radius: 22 * u, fill: rgb("#3a3a3a"), stroke: S(rgb("#555555"), 2pt))
  draw.circle(P(95, 66), radius: 3 * u, fill: rgb("#888888"))
  // 屏幕白底（底部圆角）
  R(38, 40, 656, 1244, fill: rgb("#f8f8f9"), r: 24)

  // ---- 顶部蓝色栏 ----
  draw.rect(P(38, 40), P(656, 100), fill: blue2, stroke: none)
  draw.rect(P(38, 100), P(656, 208), fill: blue, stroke: none)
  T(128, 74, [4:02], size: 7pt, fill: white, anchor: "west")
  // 云朵图标
  draw.circle(P(188, 76), radius: 8 * u, fill: white)
  draw.circle(P(199, 78), radius: 6 * u, fill: white)
  draw.rect(P(180, 77), P(202, 84), fill: white, stroke: none)
  // 右侧 Wi-Fi、信号、电池
  draw.arc(P(552, 78), start: 45deg, stop: 135deg, radius: 9 * u, stroke: S(white, 1.1pt))
  draw.circle(P(552, 76), radius: 2 * u, fill: white)
  draw.line(P(578, 84), P(578, 74), stroke: S(white, 1.5pt))
  draw.line(P(586, 84), P(586, 70), stroke: S(white, 1.5pt))
  draw.line(P(594, 84), P(594, 66), stroke: S(white, 1.5pt))
  R(614, 68, 634, 82, fill: white, stroke: none, r: 2)
  R(632, 71, 636, 79, fill: white, stroke: none, r: 1)
  // 返回箭头 + 打印 + 删除
  draw.line(P(86, 158), P(68, 170), P(86, 182), stroke: S(white, 2pt))
  draw.line(P(68, 170), P(94, 170), stroke: S(white, 2pt))
  // 打印图标
  R(526, 160, 558, 174, fill: white, stroke: none, r: 2)
  R(516, 170, 566, 186, fill: white, stroke: none, r: 2)
  R(532, 162, 552, 168, fill: blue, stroke: none, r: 1)
  R(532, 186, 552, 194, fill: white, stroke: S(blue, 1pt), r: 1)
  // 垃圾桶
  draw.line(P(600, 162), P(624, 162), stroke: S(white, 2pt))
  draw.line(P(606, 157), P(618, 157), stroke: S(white, 2pt))
  draw.line(P(603, 162), P(605, 188), P(619, 188), P(621, 162), stroke: S(white, 1.6pt))

  // ---- 信息卡片（二维码 + 文本）----
  R(52, 220, 641, 385, fill: none, stroke: S(linec, 1.2pt), r: 6)
  qr(75, 248, 112, 25, 11)
  let info = (
    (246, "Bellevue"), (275, "MC14-0363"), (304, "2024-02-15"),
    (332, "Bryan Ellerbrock"), (360, "48851f26-afae-436e-bcac-637b9a615835"),
  )
  for (yy, s) in info {
    T(204, yy, s, size: 8.2pt, fill: txtc, anchor: "west")
  }

  // ---- Parents 面板 ----
  R(52, 413, 641, 654, fill: none, stroke: S(linec, 1.2pt), r: 6)
  R(62, 430, 140, 456, fill: white, stroke: none)
  T(100, 446, [亲本], size: 10pt, fill: txtc)
  // 两条橙色亲本标签
  for (yy, label) in ((499, "BELLEVUE"), (599, "MC14-0363")) {
    R(122, yy - 27, 620, yy + 27, fill: orange, stroke: none, r: 4)
    T(152, yy, label, size: 11pt, fill: white, anchor: "west", weight: "bold")
    qr(67, yy - 18, 36, 10, if label == "BELLEVUE" { 3 } else { 7 })
  }

  // ---- Metadata 面板 ----
  R(52, 684, 641, 1003, fill: none, stroke: S(linec, 1.2pt), r: 6)
  R(62, 700, 170, 726, fill: white, stroke: none)
  T(112, 716, [元数据], size: 10pt, fill: txtc)
  let fields = ((746, "Flowers", "5", true), (838, "Fruits", "0", false), (930, "Seeds", "0", false))
  for (yy, lab, val, focus) in fields {
    R(60, yy - 14, 630, yy + 80, fill: white, stroke: S(if focus { rgb("#3d509d") } else { rgb("#aaaaaa") }, if focus { 1.8pt } else { 1.0pt }), r: 6)
    R(74, yy - 13, 74 + 12 * lab.len() + 14, yy + 9, fill: white, stroke: none)
    T(82, yy - 2, lab, size: 9pt, fill: if focus { rgb("#3d509d") } else { txtc }, anchor: "west")
    T(90, yy + 34, val, size: 10pt, fill: ink, anchor: "west")
  }
  // 焦点光标
  draw.line(P(106, 762), P(106, 792), stroke: S(rgb("#3d509d"), 1.4pt))

  // ---- 底部导航横条 ----
  draw.rect(P(38, 1244), P(656, 1320), fill: rgb("#111111"), stroke: none)
  R(255, 1258, 440, 1268, fill: rgb("#3a3a3a"), r: 5)
})
