// 图 4.7：Xist 调控网络与 X 染色体失活/再激活的发育周期（a, b）
#set page(width: 12cm, height: (12 * 1187 / 1273) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1273
#let H = 1187
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let orange = rgb("#e86818")
#let green = rgb("#1a7a2a")
#let red = rgb("#d82020")
#let grey = rgb("#8a8a8a")

// 细胞（灰色粗外圈 + 可选填充）
#let cell(cx, cy, r, inner: none) = {
  draw.circle(P(cx, cy), radius: r * u, fill: inner, stroke: 8pt + grey)
  draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: 1.5pt + ink)
}

// 小圆圈（核/细胞）
#let ring(cx, cy, r, lw: 2.4pt) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: lw + ink)
}

// 粗黑弯箭头
#let carrow(p0, p3, p1, p2, col: ink, lw: 3pt, sc: 1.4) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2), stroke: (paint: col, thickness: lw), mark: (end: "stealth", scale: sc, fill: col))
}

// 细箭头
#let sarr(x1, y1, x2, y2, col: ink, lw: 1.8pt, sc: 0.9) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: lw), mark: (end: "stealth", scale: sc, fill: col))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 a =================
  draw.content(P(350, 85), text(size: 10.5pt, weight: "bold", "a"), anchor: "west")
  // 顶部标签
  draw.content(P(640, 72), text(size: 8.6pt, weight: "bold", fill: green, "X 连锁"), anchor: "center")
  draw.content(P(640, 106), text(size: 8.6pt, weight: "bold", fill: green, "激活因子"), anchor: "center")
  draw.content(P(905, 84), text(size: 8.6pt, weight: "bold", fill: orange, "常染色体"), anchor: "center")
  draw.content(P(905, 118), text(size: 8.6pt, weight: "bold", fill: orange, "阻断因子"), anchor: "center")
  // Rex1 椭圆
  draw.circle(P(1125, 105), radius: (68 * u, 42 * u), fill: white, stroke: 4pt + orange)
  draw.content(P(1125, 105), text(size: 9pt, style: "italic", "Rex1"), anchor: "center")
  // chrX 线
  draw.content(P(415, 272), text(size: 8.4pt, "chrX"), anchor: "center")
  draw.line(P(478, 305), P(1105, 305), stroke: 2.6pt + ink)
  // Rnf12 椭圆基因座
  draw.circle(P(500, 305), radius: (52 * u, 18 * u), fill: white, stroke: 2.6pt + ink)
  draw.content(P(525, 355), text(size: 8.6pt, style: "italic", "Rnf12"), anchor: "center")
  // 虚线区段
  for i in range(4) {
    draw.line(P(590 + i * 14, 305), P(598 + i * 14, 305), stroke: 3pt + ink)
  }
  // Xist 起始位点与启动子箭头
  draw.circle(P(685, 305), radius: 11 * u, fill: white, stroke: 2.6pt + ink)
  draw.line(P(685, 294), P(685, 260), P(752, 260), stroke: (paint: ink, thickness: 2.6pt), mark: (end: "stealth", scale: 1.0, fill: ink))
  draw.content(P(790, 245), text(size: 8.6pt, style: "italic", "Xist"), anchor: "center")
  // Tsix 箭头（左向）
  draw.line(P(1105, 315), P(1105, 342), P(1005, 342), stroke: (paint: ink, thickness: 2.4pt), mark: (end: "stealth", scale: 1.0, fill: ink))
  draw.content(P(955, 348), text(size: 8.6pt, style: "italic", "Tsix"), anchor: "center")
  // 右侧位点圆圈
  draw.circle(P(1105, 300), radius: 11 * u, fill: white, stroke: 2.6pt + ink)
  // 绿色激活弯箭头
  carrow((555, 268), (700, 192), (590, 190), (665, 185), col: green, lw: 3pt, sc: 1.4)
  // 黑色抑制弯箭头（Tsix → Xist）
  carrow((960, 380), (662, 330), (830, 450), (700, 390), col: ink, lw: 3pt, sc: 1.4)
  // Rex1 → 右侧位点
  carrow((1125, 152), (1108, 285), (1130, 220), (1125, 260), col: ink, lw: 3pt, sc: 1.4)
  draw.content(P(1005, 405), text(size: 8.4pt, weight: "bold", fill: orange, "顺式作用"), anchor: "center")
  draw.content(P(1005, 436), text(size: 8.4pt, weight: "bold", fill: orange, "抑制因子"), anchor: "center")

  // ================= 面板 b =================
  draw.content(P(350, 508), text(size: 10.5pt, weight: "bold", "b"), anchor: "west")

  // 卵母细胞
  cell(595, 720, 42)
  ring(595, 720, 30, lw: 2pt)
  draw.content(P(475, 705), text(size: 9pt, "卵母细胞"), anchor: "center")

  // 受精卵
  cell(730, 555, 48)
  ring(720, 555, 16)
  ring(745, 550, 13)
  draw.content(P(755, 632), text(size: 9pt, "受精卵"), anchor: "center")
  draw.content(P(520, 570), text(size: 9pt, "受精"), anchor: "center")
  carrow((645, 690), (685, 615), (650, 665), (668, 640), lw: 2.2pt, sc: 1.0)

  // 2 细胞期
  cell(885, 575, 52)
  ring(868, 575, 26, lw: 2.4pt)
  ring(902, 575, 26, lw: 2.4pt)
  carrow((790, 540), (838, 548), (810, 530), (825, 540), lw: 2.2pt, sc: 1.0)

  // 印记 XCI（4 细胞）
  cell(1055, 685, 58)
  for (dx, dy) in ((-18, -20), (20, -18), (-20, 22), (18, 22)) {
    ring(1055 + dx, 685 + dy, 17, lw: 2pt)
    draw.circle(P(1055 + dx, 685 + dy), radius: 8 * u, fill: rgb("#f0a030"), stroke: 1pt + ink)
  }
  carrow((925, 625), (988, 648), (950, 625), (970, 640), lw: 2.2pt, sc: 1.0)
  draw.content(P(1088, 598), text(size: 9pt, weight: "bold", fill: orange, "印记 XCI"), anchor: "center")
  draw.content(P(1150, 682), text(size: 8.6pt, "Xi"), anchor: "east")
  draw.content(P(1157, 694), text(size: 5.6pt, "p"), anchor: "west")
  draw.content(P(1195, 682), text(size: 8.6pt, "Xa"), anchor: "east")
  draw.content(P(1202, 694), text(size: 5.6pt, "m"), anchor: "west")

  // 囊胚
  cell(1020, 900, 58)
  draw.circle(P(1012, 892), radius: 30 * u, fill: grey, stroke: 1.5pt + ink)
  for (dx, dy) in ((-14, -8), (6, -12), (-10, 8), (10, 8), (0, 0), (-4, -20), (14, -4)) {
    draw.circle(P(1012 + dx, 892 + dy), radius: 7 * u, fill: rgb("#f0a030"), stroke: 0.8pt + ink)
  }
  carrow((1090, 748), (1062, 842), (1090, 800), (1082, 830), lw: 2.2pt, sc: 1.0)
  draw.content(P(1195, 925), text(size: 9pt, "囊胚"), anchor: "center")

  // 外胚层（epiblast）
  cell(835, 1030, 68)
  // 下半绿色区域示意
  draw.merge-path(fill: rgb("#8ab89a"), stroke: none, close: true, {
    draw.bezier(P(835 - 55, 1030), P(835 + 55, 1030), P(835 - 45, 1090), P(835 + 45, 1090))
    draw.bezier(P(835 + 55, 1030), P(835 - 55, 1030), P(835 + 45, 1085), P(835 - 45, 1085))
  })
  carrow((980, 950), (912, 1000), (960, 985), (935, 995), lw: 2.2pt, sc: 1.0)
  draw.content(P(1075, 1010), text(size: 9pt, fill: green, "外胚层中的"), anchor: "center")
  draw.content(P(1075, 1042), text(size: 9pt, fill: green, "Xi 再激活"), anchor: "center")

  // 随机 XCI（双色椭圆）
  cell(640, 960, 72)
  draw.circle(P(640, 1005), radius: (60 * u, 62 * u), fill: rgb("#d82020"), stroke: 2pt + ink)
  draw.circle(P(640, 925), radius: (58 * u, 55 * u), fill: rgb("#f0a030"), stroke: 2pt + ink)
  draw.circle(P(640, 960), radius: (30 * u, 55 * u), fill: white, stroke: 2pt + ink)
  carrow((790, 1048), (700, 1020), (750, 1045), (725, 1030), lw: 2.2pt, sc: 1.0)
  carrow((620, 890), (592, 782), (625, 840), (612, 810), lw: 2.2pt, sc: 1.0)
  draw.content(P(470, 790), text(size: 9pt, fill: green, "PGCs 中的"), anchor: "center")
  draw.content(P(470, 822), text(size: 9pt, fill: green, "Xi 再激活"), anchor: "center")
  draw.content(P(520, 936), text(size: 8.6pt, "Xi"), anchor: "east")
  draw.content(P(527, 948), text(size: 5.6pt, "p"), anchor: "west")
  draw.content(P(562, 936), text(size: 8.6pt, "Xa"), anchor: "east")
  draw.content(P(569, 948), text(size: 5.6pt, "m"), anchor: "west")
  draw.content(P(520, 1012), text(size: 8.6pt, "Xi"), anchor: "east")
  draw.content(P(527, 1024), text(size: 5.6pt, "m"), anchor: "west")
  draw.content(P(570, 1012), text(size: 8.6pt, "Xa"), anchor: "east")
  draw.content(P(577, 1024), text(size: 5.6pt, "p"), anchor: "west")
  draw.content(P(630, 1110), text(size: 9pt, fill: red, "随机"), anchor: "center")
  draw.content(P(630, 1142), text(size: 9pt, fill: red, "XCI"), anchor: "center")
})
