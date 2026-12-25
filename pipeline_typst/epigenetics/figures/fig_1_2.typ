// 图 1.2：DNA 双螺旋与核小体结构、组蛋白二聚体/四聚体组装示意（a–d）
// 说明：3D 分子表面用球体/丝带矢量示意近似；文字与布局按原图。
#set page(width: 13cm, height: (13 * 1153 / 1400) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1400
#let H = 1153
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let cH3 = rgb("#3f9a35")
#let cH4 = rgb("#2c3f9e")
#let cH2A = rgb("#e6d23a")
#let cH2B = rgb("#c42a26")
#let cNuc = rgb("#f0eda6")
#let cNuc2 = rgb("#b9c4ea")
#let cDNA = rgb("#3a8fd0")

// 球体（带高光，用于组蛋白/原子）
#let ball(x, y, r, col) = {
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: 1.2pt + rgb("#333333"))
  draw.circle(P(x - r * 0.25, y - r * 0.25), radius: r * 0.55 * u, fill: white.transparentize(55%), stroke: none)
}

// 核小体圆盘（浅黄-浅蓝渐变示意）
#let disc(x, y, r) = {
  draw.circle(P(x, y), radius: r * u, fill: cNuc2, stroke: 1.6pt + ink)
  draw.circle(P(x - r * 0.14, y - r * 0.18), radius: r * 0.90 * u, fill: cNuc, stroke: none)
}

// DNA 双丝带（交叉扭曲示意）：两端点 (x1,y1)-(x2,y2)
#let ribbon(x1, y1, x2, y2, th: 6pt, col: ink) = {
  let mx = (x1 + x2) / 2
  let amp = 26
  draw.bezier(P(x1, y1), P(x2, y2), P(mx - 60, y1 - amp), P(mx + 60, y2 - amp), stroke: (paint: col, thickness: th))
  draw.bezier(P(x1, y1), P(x2, y2), P(mx - 60, y1 + amp), P(mx + 60, y2 + amp), stroke: (paint: col, thickness: th))
}

// 弯箭头（start,end,ctrl1,ctrl2）
#let carrow(p0, p3, p1, p2, th: 1.8pt, sc: 0.65) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2), stroke: (paint: ink, thickness: th), mark: (end: "stealth", scale: sc, fill: ink))
}

// 直箭头
#let sarrow(x1, y1, x2, y2, th: 2.6pt, sc: 1.1) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: th), mark: (end: "stealth", scale: sc, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 面板标号
  for (x, y, s) in ((18, 55, "a"), (18, 435, "b"), (18, 800, "c"), (840, 55, "d")) {
    draw.content(P(x, y), text(size: 12pt, weight: "bold", s), anchor: "west")
  }

  // ================= 面板 a =================
  draw.content(P(165, 82), text(size: 8.5pt, "DNA"), anchor: "center")
  // 左侧空间填充双螺旋：两列球体交错并绕轴旋转
  for i in range(14) {
    let t = i * 0.52
    let yy = 118 + i * 20
    draw.circle(P(178 + 34 * calc.sin(t), yy), radius: 13.5 * u, fill: rgb("#a8a8a8"), stroke: 0.9pt + rgb("#555555"))
    draw.circle(P(178 + 34 * calc.sin(t) - 4, yy - 4), radius: 6 * u, fill: rgb("#d8d8d8"), stroke: none)
    draw.circle(P(178 - 34 * calc.sin(t), yy + 9), radius: 13.5 * u, fill: rgb("#9a9a9a"), stroke: 0.9pt + rgb("#555555"))
    draw.circle(P(178 - 34 * calc.sin(t) - 4, yy + 5), radius: 6 * u, fill: rgb("#cfcfcf"), stroke: none)
    if i < 13 {
      let yy2 = yy + 20
      draw.line(P(178 + 34 * calc.sin(t), yy), P(178 + 34 * calc.sin(t + 0.52), yy2), stroke: 1.6pt + rgb("#777777"))
      draw.line(P(178 - 34 * calc.sin(t), yy + 9), P(178 - 34 * calc.sin(t + 0.52), yy2 + 9), stroke: 1.6pt + rgb("#777777"))
    }
  }
  // 沟槽标注
  draw.content(P(38, 148), text(size: 8pt, "小沟"), anchor: "west")
  draw.bezier(P(42, 190), P(130, 205), P(70, 180), P(95, 195), stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.65, fill: ink))
  draw.content(P(22, 235), text(size: 8pt, "大沟"), anchor: "west")
  draw.bezier(P(88, 262), P(150, 232), P(80, 292), P(112, 268), stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.65, fill: ink))
  // 右旋弯箭头
  draw.content(P(335, 148), text(size: 8pt, "右手螺旋"), anchor: "center")
  carrow((318, 180), (300, 168), (338, 208), (300, 206), sc: 0.6)
  draw.bezier(P(352, 190), P(300, 165), P(360, 200), P(330, 215), stroke: (paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.55, fill: ink))

  // 中央 DNA 双螺旋丝带
  draw.bezier(P(375, 205), P(760, 295), P(470, 340), P(680, 170), stroke: (paint: ink, thickness: 5pt))
  draw.bezier(P(375, 300), P(760, 185), P(470, 150), P(700, 310), stroke: (paint: ink, thickness: 5pt))
  // 碱基对横档
  for i in range(9) {
    let x = 420 + i * 36
    let yc = 252 + 38 * calc.sin(i * 0.62 + 0.4)
    let dy = 42 + 12 * calc.cos(i * 0.62)
    draw.line(P(x - 10, yc - dy), P(x + 10, yc + dy), stroke: 2.4pt + ink)
  }
  // 5'/3' 端点标注
  draw.content(P(370, 202), text(size: 8pt, weight: "bold", "5'"), anchor: "east")
  draw.content(P(383, 322), text(size: 8pt, weight: "bold", "3'"), anchor: "east")
  draw.content(P(772, 180), text(size: 8pt, weight: "bold", "3'"), anchor: "west")
  draw.content(P(768, 300), text(size: 8pt, weight: "bold", "5'"), anchor: "west")

  // ================= 面板 b =================
  draw.content(P(222, 512), text(size: 8pt, "右手螺旋"), anchor: "center")
  // 右旋弯箭头
  draw.bezier(P(168, 575), P(250, 592), P(215, 545), P(262, 552), stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.65, fill: ink))
  // DNA 双丝带
  ribbon(105, 615, 415, 635, th: 5pt)
  draw.bezier(P(150, 700), P(290, 680), P(180, 680), P(260, 650), stroke: (paint: ink, thickness: 4pt))
  draw.content(P(225, 722), text(size: 8.5pt, "DNA"), anchor: "center")

  // 核小体（盘 + 缠绕 DNA）
  disc(575, 625, 105)
  // 缠绕的双圈（黑色粗细丝带）
  for k in (-1, 0, 1) {
    draw.circle(P(575, 625), radius: (142 + k * 6) * u, stroke: 4.2pt + ink, fill: none)
  }
  // 以倾斜椭圆替换圆形缠绕（更贴近原图斜向缠绕）
  draw.bezier(P(440, 700), P(720, 560), P(430, 520), P(710, 720), stroke: (paint: ink, thickness: 5pt))
  draw.bezier(P(455, 735), P(715, 695), P(500, 800), P(690, 600), stroke: (paint: ink, thickness: 5pt))
  // 内部虚线（被遮挡的 DNA 背面）
  draw.bezier(P(510, 520), P(640, 545), P(540, 490), P(610, 590), stroke: (paint: rgb("#777777"), thickness: 2pt, dash: "dashed"))
  draw.content(P(575, 795), text(size: 8.5pt, "核小体"), anchor: "center")
  // 左手性
  draw.content(P(515, 420), text(size: 8pt, "左手超螺旋"), anchor: "center")
  draw.bezier(P(572, 470), P(625, 442), P(600, 470), P(620, 430), stroke: (paint: ink, thickness: 1.8pt), mark: (end: "stealth", scale: 0.65, fill: ink))

  // ================= 面板 c =================
  // 左侧核小体
  disc(168, 962, 96)
  draw.bezier(P(70, 1010), P(270, 880), P(60, 920), P(285, 1010), stroke: (paint: ink, thickness: 5pt))
  draw.bezier(P(82, 1050), P(258, 1020), P(90, 1090), P(250, 930), stroke: (paint: ink, thickness: 5pt))
  // 粉色 A 标签
  for (x, y, ang) in ((168, 975, -12deg), (196, 1010, -12deg)) {
    draw.rect(P(x - 22, y - 16), P(x + 22, y + 16), fill: rgb("#f2b8b0"), stroke: 1.2pt + ink)
    draw.content(P(x, y), text(size: 9pt, "A"), anchor: "center")
  }
  // 右侧核小体
  disc(600, 948, 105)
  draw.bezier(P(490, 1015), P(715, 865), P(485, 905), P(725, 1015), stroke: (paint: ink, thickness: 5pt))
  draw.bezier(P(505, 1055), P(700, 1000), P(520, 1090), P(690, 910), stroke: (paint: ink, thickness: 5pt))
  // 右侧核小体上的 A 标签
  for (x, y) in ((612, 980), (662, 1042)) {
    draw.rect(P(x - 22, y - 16), P(x + 22, y + 16), fill: rgb("#f2b8b0"), stroke: 1.2pt + ink)
    draw.content(P(x, y), text(size: 9pt, "A"), anchor: "center")
  }
  // 连接 DNA 与第三个 A
  draw.bezier(P(700, 1040), P(720, 930), P(690, 1120), P(760, 1060), stroke: (paint: ink, thickness: 4pt))
  draw.bezier(P(720, 1062), P(800, 1085), P(745, 1035), P(790, 1100), stroke: (paint: ink, thickness: 4pt))
  draw.rect(P(718, 1052), P(762, 1084), fill: rgb("#f2b8b0"), stroke: 1.2pt + ink)
  draw.content(P(740, 1068), text(size: 9pt, "A"), anchor: "center")
  // ~70bp 标注（斜向手写体）
  draw.content(P(385, 850), text(size: 9pt, rotate(-14deg, reflow: true)[约 70 bp]), anchor: "center")
  draw.line(P(306, 872), P(322, 856), stroke: 1.8pt + ink)
  draw.line(P(322, 856), P(340, 846), stroke: 1.8pt + ink)
  draw.line(P(340, 846), P(352, 850), stroke: 1.8pt + ink)

  // ================= 面板 d =================
  // 顶部四个组蛋白球
  for (x, y, col, s) in ((900, 120, cH3, "H3"), (1025, 120, cH4, "H4"), (1185, 120, cH2A, "H2A"), (1320, 120, cH2B, "H2B")) {
    draw.content(P(x, 72), text(size: 8.5pt, s), anchor: "center")
    ball(x, y, 31, col)
  }
  // 箭头 → 二聚体
  sarrow(915, 160, 950, 255)
  sarrow(1010, 160, 985, 255)
  sarrow(1175, 160, 1225, 255)
  sarrow(1310, 160, 1250, 255)
  // H3-H4 二聚体
  ball(955, 305, 31, cH3)
  ball(1000, 300, 31, cH4)
  draw.content(P(962, 378), text(size: 8.5pt, "H3-H4"), anchor: "center")
  draw.content(P(962, 408), text(size: 8.5pt, "二聚体"), anchor: "center")
  // H2A-H2B 二聚体
  ball(1235, 305, 31, cH2A)
  ball(1283, 300, 31, cH2B)
  draw.content(P(1262, 378), text(size: 8.5pt, "H2A-H2B"), anchor: "center")
  draw.content(P(1262, 408), text(size: 8.5pt, "二聚体"), anchor: "center")
  // 箭头 → 四聚体
  sarrow(955, 435, 955, 490)
  sarrow(1262, 435, 1262, 490)
  // H3-H4 四聚体
  ball(945, 548, 31, cH4)
  ball(995, 548, 31, cH3)
  ball(945, 597, 31, cH3)
  ball(995, 597, 31, cH4)
  draw.content(P(968, 645), text(size: 8.5pt, "H3-H4"), anchor: "center")
  draw.content(P(968, 675), text(size: 8.5pt, "四聚体"), anchor: "center")
  // H2A-H2B 四聚体
  ball(1225, 545, 31, cH2B)
  ball(1280, 545, 31, cH2A)
  ball(1225, 594, 31, cH2A)
  ball(1280, 594, 31, cH2B)
  draw.content(P(1255, 645), text(size: 8.5pt, "H2A-H2B"), anchor: "center")
  draw.content(P(1255, 675), text(size: 8.5pt, "四聚体"), anchor: "center")
  // 箭头 → 完整核小体
  sarrow(1005, 700, 1040, 760)
  sarrow(1255, 700, 1215, 755)

  // 底部核小体：8 个组蛋白球 + 蓝色 DNA 缠绕
  // 蓝色 DNA 丝带（先画在后层）
  draw.bezier(P(990, 900), P(1120, 855), P(1010, 780), P(1060, 880), stroke: (paint: cDNA, thickness: 4pt))
  draw.bezier(P(1015, 955), P(1180, 870), P(980, 960), P(1150, 830), stroke: (paint: cDNA, thickness: 4pt))
  draw.bezier(P(1080, 1010), P(1235, 1010), P(1040, 1060), P(1220, 960), stroke: (paint: cDNA, thickness: 4pt))
  draw.bezier(P(1045, 1035), P(1190, 945), P(1040, 1080), P(1160, 930), stroke: (paint: cDNA, thickness: 4pt))
  // 球体
  ball(1010, 925, 55, cH2A)
  ball(1150, 895, 50, cH3)
  ball(1215, 955, 55, cH2A)
  ball(1140, 1015, 48, cH2B)
  ball(1065, 985, 50, cH2B)
  ball(1105, 950, 46, cH4)
  ball(1175, 965, 44, cH2B)
  ball(1075, 925, 44, cH3)
  // 标签与引线
  draw.content(P(975, 1035), text(size: 8.5pt, "DNA"), anchor: "center")
  draw.line(P(1005, 1028), P(1035, 1000), stroke: 1.6pt + ink)
  draw.content(P(985, 1090), text(size: 8.5pt, "核小体"), anchor: "center")
  draw.line(P(1050, 1082), P(1055, 1035), stroke: 1.6pt + ink)
})
