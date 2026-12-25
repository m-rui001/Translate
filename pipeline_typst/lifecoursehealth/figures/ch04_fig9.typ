// ============================================================
//  图 4.9（原 ch04_fig9.png） 人类早期妊娠中的表观遗传甲基化事件：
//  原始生殖细胞 → 配子发生 → 受精 → 卵裂/囊胚 → 体细胞与滋养层谱系。
//  原图 1305×816；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1305
#let H = 816
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let blue = rgb("#1b5e8f")
  let line-b = st(blue, 1.8pt)
  let thin-b = st(blue, 1.0pt)

  // ---------- 坐标轴 ----------
  // 纵轴（带箭头）、横轴（带箭头）
  arr((52, 760), (52, 20), ink: blue, t: 1.6pt, scale: 0.45)
  arr((52, 715), (1290, 715), ink: blue, t: 1.6pt, scale: 0.45)
  txt(22, 330, [甲基化程度], size: 9.6pt, fill: blue, weight: "bold", angle: -90deg)
  txt(650, 792, [发育阶段], size: 9.6pt, fill: blue, weight: "bold")
  // 受精虚线
  ln((567, 12), (567, 715), stroke: st(blue, 1.3pt, dash: "dashed"))

  // 断点标记 //（两条短斜线）
  let brk(x, y) = {
    ln((x - 6, y + 8), (x + 4, y - 8), stroke: st(blue, 1.3pt))
    ln((x + 4, y + 8), (x + 14, y - 8), stroke: st(blue, 1.3pt))
  }

  // ---------- 发育阶段刻度文字 ----------
  let stage-labels = (
    (270, 742, [性腺\ 分化]),
    (420, 742, [生殖细胞\ 发育]),
    (607, 742, [受精]),
    (720, 742, [桑椹胚]),
    (850, 742, [早期\ 囊胚]),
    (1000, 742, [原肠胚形成前]),
    (1195, 742, [性腺\ 分化]),
  )
  for (x, y, s) in stage-labels {
    txt(x, y, s, size: 8.6pt, fill: blue)
  }

  // ---------- 左侧：原始生殖细胞水平段 ----------
  circle(56, 668, 5, fill: blue, stroke: none)
  txt(76, 655, [原始生殖细胞], size: 8.4pt, fill: blue, anchor: "west")
  ln((56, 668), (132, 668), stroke: line-b)
  brk(140, 668)
  ln((160, 668), (225, 668), stroke: line-b)

  // ---------- 生殖细胞发育：从头甲基化 ----------
  // 上行：走向精子；下行：走向卵子
  curve(((225, 668), (270, 650), (300, 520), (340, 455)), stroke: line-b)
  curve(((300, 650), (340, 640), (430, 585), (470, 505)), stroke: line-b)
  // 标注框
  rect(315, 440, 472, 575, fill: white, stroke: thin-b, radius: 4pt)
  mtext(393, 470, ([生殖细胞], [发育中的], [从头甲基化]), dy: 27, size: 8.6pt, fill: blue)
  // 框上方的精子路径与精子
  curve(((400, 440), (450, 370), (500, 302), (552, 276)), stroke: line-b)
  txt(525, 240, [精子], size: 9.0pt, fill: blue)
  circle(556, 270, 8, fill: white, stroke: line-b)
  circle(556, 270, 3, fill: blue, stroke: none)
  // 卵子路径
  curve(((472, 505), (505, 480), (530, 462), (550, 455)), stroke: line-b)
  txt(542, 478, [卵子], size: 9.0pt, fill: blue)
  circle(552, 455, 9, fill: white, stroke: line-b)
  circle(552, 455, 4, fill: blue, stroke: none)

  // ---------- 受精卵 ----------
  mtext(584, 318, ([受精], [卵母细胞]), dy: 24, size: 8.6pt, fill: blue)
  circle(584, 362, 15, fill: white, stroke: line-b)
  circle(584, 362, 9, fill: none, stroke: thin-b)
  circle(584, 362, 4, fill: blue, stroke: none)
  // 精子与卵子汇合到受精卵的短连线
  ln((567, 276), (567, 362), stroke: thin-b)
  ln((567, 362), (567, 455), stroke: thin-b)

  // ---------- 受精卵 → 囊胚：早期胚胎去甲基化 ----------
  curve(((612, 368), (668, 368), (690, 372), (728, 425)), stroke: line-b)
  curve(((728, 505), (760, 560), (805, 620), (838, 640)), stroke: line-b)
  // 框覆盖在曲线上
  rect(625, 430, 800, 520, fill: white, stroke: thin-b, radius: 4pt)
  mtext(712, 458, ([早期胚胎], [去甲基化]), dy: 29, size: 8.8pt, fill: blue)

  // 囊胚
  circle(842, 642, 18, fill: white, stroke: line-b)
  circle(842, 642, 8, fill: blue, stroke: none)
  txt(842, 608, [囊胚], size: 9.0pt, fill: blue)

  // ---------- 囊胚 → 体细胞谱系（向上） ----------
  curve(((855, 638), (890, 560), (930, 380), (962, 175)), stroke: line-b)
  // 眼睛图标（体细胞）
  ellipse(992, 120, 22, 10, fill: white, stroke: thin-b)
  circle(992, 120, 5, fill: blue, stroke: none)
  txt(950, 88, [体细胞], size: 9.0pt, fill: blue)
  ln((1016, 120), (1185, 120), stroke: line-b)
  brk(1045, 120)
  brk(1080, 120)
  brk(1115, 120)
  brk(1150, 120)
  txt(1230, 88, [成年], size: 9.4pt, fill: blue)
  // 维持甲基化框
  rect(1075, 140, 1220, 195, fill: white, stroke: thin-b, radius: 4pt)
  mtext(1148, 158, ([维持], [甲基化]), dy: 26, size: 8.4pt, fill: blue)
  // 体细胞谱系从头甲基化框
  rect(885, 285, 1055, 400, fill: white, stroke: thin-b, radius: 4pt)
  mtext(970, 304, ([体细胞谱系中], [的从头甲基化]), dy: 27, size: 8.4pt, fill: blue)

  // ---------- 囊胚 → 原始生殖细胞（右侧水平） ----------
  ln((860, 652), (980, 665), stroke: line-b)
  circle(962, 668, 5, fill: blue, stroke: none)
  txt(1030, 680, [原始生殖细胞], size: 8.2pt, fill: blue)
  // 断点与向右上走向胎盘/卵黄囊
  ln((1055, 668), (1075, 668), stroke: line-b)
  brk(1082, 668)
  ln((1098, 668), (1150, 668), stroke: line-b)
  brk(1160, 668)
  curve(((1175, 668), (1200, 630), (1225, 570), (1240, 520)), stroke: line-b)
  brk(1212, 534)
  brk(1238, 492)
  mtext(1275, 418, ([胎盘、], [卵黄囊]), dy: 26, size: 8.4pt, fill: blue)
  // 虚线上升箭头与说明
  arr((1168, 625), (1218, 565), ink: blue, t: 1.3pt, scale: 0.4)
  txt(1285, 612, [如左侧所示], size: 8.0pt, fill: blue, anchor: "east")
  // 滋养层谱系从头甲基化框
  rect(1005, 510, 1165, 625, fill: white, stroke: thin-b, radius: 4pt)
  mtext(1085, 530, ([滋养层谱系中], [的从头甲基化]), dy: 28, size: 8.4pt, fill: blue)
}, length: 1cm))
