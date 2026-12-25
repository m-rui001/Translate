// 图 2.1：决定核小体位置的序列（a 核小体序列偏好保留原始分子渲染；b 核小体定位决定因素以 CeTZ 重绘）
// 原图 1510×623 px，坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 14cm, height: (14 * 623 / 1510) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 623
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let fnt = ("Arial", "Noto Sans SC")
#let ink = rgb("#1a1a1a")
#let grey = rgb("#bdbdbd")
#let dgrey = rgb("#7a7a7a")
#let grn = rgb("#5aa832")
#let grn-d = rgb("#2f6b14")
#let purp = rgb("#b48cc8")
#let purp-d = rgb("#6e3f86")
#let yel = rgb("#f2e020")
#let yel-d = rgb("#b5a300")
#let blu = rgb("#9aa8e8")
#let blu-d = rgb("#4a5aa8")
#let pink = rgb("#fbe0d8")
#let pink-d = rgb("#e0a898")
#let red = rgb("#e04a4a")
#let red-d = rgb("#a02020")

#let lbl(x, y, body, size: 8pt, fill: ink, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(font: fnt, size: size, fill: fill, weight: weight, body), anchor: anchor)
}
#let ell(cx, cy, rx, ry, col, stroke: 0.8pt + dgrey) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: col, stroke: stroke)
}
// 核小体圆点（灰色=不确定/占据，黑色=定位良好）
#let dot(x, y, black: false) = {
  draw.circle(P(x, y), radius: 13 * u, fill: if black { ink } else { grey }, stroke: if black { 1pt + ink } else { 1pt + grey })
}
// 绿色转录因子哑铃形椭圆
#let tf(x, y) = {
  draw.circle(P(x, y), radius: (19 * u, 42 * u), fill: rgb("#6ab83a"), stroke: 1.4pt + grn-d)
  draw.circle(P(x - 3, y - 8), radius: (7 * u, 24 * u), fill: rgb("#a8dc7a"), stroke: none)
}
// 紫色重塑复合物（主椭圆 + 小圆 + 向上花瓣）
#let remodeler(x, y, flip: false) = {
  let s = if flip { -1 } else { 1 }
  draw.circle(P(x + s * 26, y - 8), radius: (14 * u, 34 * u), fill: rgb("#c9a8dc"), stroke: 1.2pt + purp-d)
  draw.circle(P(x, y), radius: (38 * u, 27 * u), fill: purp, stroke: 1.2pt + purp-d)
  draw.circle(P(x - s * 24, y + 6), radius: 12 * u, fill: purp, stroke: 1.2pt + purp-d)
}
// 蓝紫色重塑因子
#let remblue(x, y) = {
  draw.circle(P(x, y), radius: (21 * u, 21 * u), fill: blu, stroke: 1pt + blu-d)
  draw.circle(P(x - 12, y + 16), radius: 12 * u, fill: blu, stroke: 1pt + blu-d)
}
// 黄色 PIC 复合物
#let pic(x, y) = {
  draw.circle(P(x - 45, y + 22), radius: (30 * u, 14 * u), fill: yel, stroke: 1pt + yel-d)
  draw.circle(P(x - 8, y - 4), radius: (40 * u, 26 * u), fill: yel, stroke: 1pt + yel-d)
  draw.circle(P(x + 28, y + 14), radius: (36 * u, 24 * u), fill: yel, stroke: 1pt + yel-d)
}
// 棕色 Pol II 复合物（浅粉 + 红色亚基）
#let pol(x, y, dy: 0) = {
  draw.circle(P(x - 25, y + 8), radius: (32 * u, 24 * u), fill: pink, stroke: 1pt + pink-d)
  draw.circle(P(x + 10, y + 10), radius: (34 * u, 24 * u), fill: pink, stroke: 1pt + pink-d)
  draw.circle(P(x + 45, y - 6), radius: (26 * u, 26 * u), fill: pink, stroke: 1pt + pink-d)
  draw.circle(P(x + 36, y - 28), radius: (21 * u, 15 * u), fill: red, stroke: 1pt + red-d)
  draw.circle(P(x + 52, y - 24), radius: 8 * u, fill: rgb("#f08a8a"), stroke: none)
}
// 波浪 mRNA
#let mrna(x0, y0, x1, y1) = {
  let pts = range(31).map(i => {
    let t = i / 30
    let x = x0 + (x1 - x0) * t
    let y = y0 + (y1 - y0) * t + 5 * calc.sin(t * 6 * 2 * calc.pi)
    P(x, y)
  })
  draw.line(..pts, stroke: 2pt + rgb("#d87a6a"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 a：原始核小体结构渲染（保留栅格） =================
  draw.content(P(395, 311.5), image("fig_2_1_panel_a.png", width: 790 * u * 1cm, height: 623 * u * 1cm), anchor: "center")
  // 用中文替换 “Dyad” 标注
  draw.rect(P(464, 163), P(536, 196), fill: white, stroke: none)
  lbl(497, 180, "二分轴", size: 7.4pt)
  draw.line(P(536, 180), P(550, 178), stroke: (paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  lbl(825, 24, "b", size: 11pt, weight: "bold")

  // ================= 面板 b：核小体定位的决定因素 =================
  // ---------- 第一行：NDR 由 poly(dA:dT) 与转录因子/重塑复合物产生 ----------
  draw.rect(P(860, 100), P(1505, 122), fill: grey, stroke: none, radius: 10pt)
  draw.line(P(862, 110), P(1503, 110), stroke: 1.5pt + dgrey)
  // 灰色核小体
  for x in (875, 906, 1057, 1088, 1252, 1285, 1435, 1466) { dot(x, 76) }
  // poly(dA:dT) 序列
  for xc in (985, 1358) {
    draw.rect(P(xc - 52, 96), P(xc + 52, 136), fill: white, stroke: none)
    lbl(xc, 108, "AAAAAAAA", size: 7.2pt, weight: "bold")
    lbl(xc, 130, "TTTTTTTT", size: 7.2pt, fill: rgb("#c02020"), weight: "bold")
    for i in range(8) {
      draw.line(P(xc - 44 + i * 13, 136), P(xc - 44 + i * 13, 145), stroke: 1.2pt + ink)
    }
  }
  // 核小体耗竭区标签
  lbl(985, 70, "NDR", size: 8pt, weight: "bold")
  lbl(1172, 70, "NDR", size: 8pt, weight: "bold")
  lbl(1352, 70, "NDR", size: 8pt, weight: "bold")
  // 转录因子
  tf(1150, 132)
  tf(1184, 132)
  tf(1340, 132)
  tf(1374, 132)
  lbl(1148, 192, "转录因子", size: 7.4pt, weight: "bold")
  // 重塑复合物
  remodeler(1220, 140)
  remodeler(1405, 132, flip: true)
  lbl(1305, 192, "重塑复合物", size: 7.4pt, weight: "bold")

  // ---------- 第二行：PIC 与 +1/+2 核小体 ----------
  draw.rect(P(860, 298), P(1505, 320), fill: grey, stroke: none, radius: 10pt)
  draw.line(P(862, 308), P(1503, 308), stroke: 1.5pt + dgrey)
  dot(875, 268)
  dot(906, 268, black: true)
  for x in (1120, 1152) { dot(x, 268, black: true) }
  for x in (1185, 1216, 1248, 1280, 1312, 1344, 1376, 1408, 1440, 1472) { dot(x, 268) }
  lbl(904, 240, "−1", size: 8pt, weight: "bold")
  lbl(1112, 240, "+1", size: 8pt, weight: "bold")
  lbl(1158, 240, "+2", size: 8pt, weight: "bold")
  lbl(1000, 268, "NDR", size: 8pt, weight: "bold")
  remblue(930, 302)
  remblue(1075, 302)
  pic(988, 334)
  lbl(1000, 382, "预起始复合物（PIC）", size: 7.5pt, weight: "bold")
  lbl(1148, 342, "重塑复合物", size: 8pt, weight: "bold")

  // ---------- 第三行：Pol II 转录与 mRNA ----------
  draw.rect(P(860, 476), P(1505, 498), fill: grey, stroke: none, radius: 10pt)
  draw.line(P(862, 486), P(1503, 486), stroke: 1.5pt + dgrey)
  dot(875, 450)
  dot(906, 450, black: true)
  lbl(998, 452, "NDR", size: 8pt, weight: "bold")
  for x in (1085, 1125, 1162, 1200, 1240, 1275, 1310) { dot(x, 450, black: true) }
  for x in (1345, 1380, 1418, 1455, 1490) { dot(x, 450) }
  remblue(930, 480)
  remblue(1075, 480)
  pic(988, 512)
  lbl(990, 560, "预起始复合物（PIC）", size: 6.8pt, weight: "bold")
  // Pol II 与 mRNA
  pol(1165, 512)
  pol(1330, 504)
  lbl(1150, 550, "Pol II", size: 7.2pt, weight: "bold")
  lbl(1285, 570, "重塑复合物", size: 7.2pt, weight: "bold")
  mrna(1130, 532, 1078, 585)
  lbl(1090, 600, "mRNA", size: 7.5pt, weight: "bold")
  mrna(1300, 526, 1225, 596)
})
