// ============================================================
// 图 11.6 SweetPotatoBase 系谱图（Pedigree，Beauregard / Monaco 等）
// 原图：figures/fig11-6.png（1442×932 px）
// 红色 = 母本（Female Parent），蓝色 = 父本（Male Parent），
// 紫色 = 展开节点与主干；所有曲线按原图像素走向逐段量取。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": ink

#let PW = 1442
#let PH = 932
#let W = 16.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let R(x0, y0, x1, y1, fill: none, stroke: none, r: 0) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: r * u)
#let T(x, y, body, size: 6pt, fill: ink, anchor: "center", weight: "regular") = draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, body))
#let S(col, t) = (paint: col, thickness: t)

#let red = rgb("#e0403a")
#let blue = rgb("#3b55a5")
#let purple = rgb("#6b1560")
#let boxline = rgb("#9a9a9a")
#let txtc = rgb("#4a4a4a")

// 平滑曲线
#let cur(pts, col, t: 1.7pt) = draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: S(col, t))
// 折线
#let pl(pts, col, t: 1.7pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: S(col, t))

// 名称标签框（白底灰边圆角）
#let label(cx, cy, w, text, fill: white, edge: boxline, ew: 1.0pt) = {
  R(cx - w / 2, cy - 11, cx + w / 2, cy + 11, fill: fill, stroke: S(edge, ew), r: 7)
  T(cx, cy, text, size: 6.2pt, fill: txtc, weight: "bold")
}

// 展开节点（紫色圆 + 白色箭头），dir 取 "up" / "down" / "right" / "left"
#let node(cx, cy, dir: "right", r: 11) = {
  draw.circle(P(cx, cy), radius: r * u, fill: purple, stroke: none)
  let a = 5.5
  if dir == "right" {
    draw.line(P(cx - 5, cy), P(cx + 5, cy), stroke: S(white, 1.6pt))
    draw.line(P(cx + 1.5, cy - 3.5), P(cx + 5, cy), P(cx + 1.5, cy + 3.5), stroke: S(white, 1.6pt))
  } else if dir == "left" {
    draw.line(P(cx + 5, cy), P(cx - 5, cy), stroke: S(white, 1.6pt))
    draw.line(P(cx - 1.5, cy - 3.5), P(cx - 5, cy), P(cx - 1.5, cy + 3.5), stroke: S(white, 1.6pt))
  } else if dir == "up" {
    draw.line(P(cx, cy + 5), P(cx, cy - 5), stroke: S(white, 1.6pt))
    draw.line(P(cx - 3.5, cy - 1.5), P(cx, cy - 5), P(cx + 3.5, cy - 1.5), stroke: S(white, 1.6pt))
  } else {
    draw.line(P(cx, cy - 5), P(cx, cy + 5), stroke: S(white, 1.6pt))
    draw.line(P(cx - 3.5, cy + 1.5), P(cx, cy + 5), P(cx + 3.5, cy + 1.5), stroke: S(white, 1.6pt))
  }
}

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ============ 顶部图例 ============
  // 画布边框
  draw.rect(P(42, 42), P(1418, 858), fill: white, stroke: S(rgb("#e2e2e2"), 0.9pt))
  // Drag to Pan（十字箭头）
  draw.line(P(24, 29), P(36, 29), stroke: S(rgb("#444444"), 1.4pt))
  draw.line(P(30, 23), P(30, 35), stroke: S(rgb("#444444"), 1.4pt))
  draw.line(P(27, 26), P(33, 32), stroke: S(rgb("#444444"), 1.2pt))
  draw.line(P(33, 26), P(27, 32), stroke: S(rgb("#444444"), 1.2pt))
  T(42, 29, [拖动平移], size: 4.2pt, fill: rgb("#555555"), anchor: "west")
  // Scroll to Zoom（放大镜）
  draw.circle(P(146, 27), radius: 5.5 * u, stroke: S(rgb("#444444"), 1.4pt))
  draw.line(P(150, 31), P(155, 36), stroke: S(rgb("#444444"), 1.6pt))
  T(162, 29, [滚轮缩放], size: 4.2pt, fill: rgb("#555555"), anchor: "west")
  // Female Parent
  draw.line(P(282, 29), P(298, 29), stroke: S(red, 2.4pt))
  T(305, 29, [母本], size: 4.2pt, fill: rgb("#555555"), anchor: "west")
  // Male Parent
  draw.line(P(405, 29), P(421, 29), stroke: S(blue, 2.4pt))
  T(428, 29, [父本], size: 4.2pt, fill: rgb("#555555"), anchor: "west")
  // Expand Pedigree
  draw.circle(P(534, 29), radius: 6 * u, fill: purple, stroke: none)
  T(546, 29, [展开系谱], size: 4.2pt, fill: rgb("#555555"), anchor: "west")

  // ============ 主干与早期节点 ============
  // Ruddy 顶部展开节点 → 标签框
  draw.line(P(575, 101), P(575, 139), stroke: S(purple, 2pt))
  node(575, 90, dir: "up")
  // 03EL 标签 → 下方节点
  draw.line(P(802, 162), P(811, 176), stroke: S(purple, 2pt))
  // Ruddy 下方母本红线：左支至左侧节点、右支至汇合点
  cur(((575, 173), (575, 200), (560, 218), (520, 228), (450, 236), (390, 240), (345, 252), (315, 280), (300, 315), (296, 340)), red)
  cur(((575, 200), (582, 228), (610, 248), (638, 268), (648, 288)), red)
  // 03EL 父本蓝线：向下左弯至汇合点
  cur(((811, 197), (805, 220), (780, 240), (740, 258), (700, 268), (665, 275), (648, 290)), blue)
  // 汇合点 → 紫色主干 → 横向括号 → Monaco / 右侧节点
  draw.line(P(648, 288), P(648, 305), stroke: S(purple, 2.0pt))
  draw.line(P(530, 305), P(765, 305), stroke: S(purple, 2.0pt))
  draw.line(P(530, 305), P(530, 353), stroke: S(purple, 2.0pt))
  draw.line(P(765, 305), P(765, 342), stroke: S(purple, 2.0pt))

  // ============ Monaco 向下的三条父/母曲线 ============
  // 红左：Monaco → NC15 括号
  cur(((520, 377), (512, 402), (460, 430), (390, 440), (320, 452), (255, 475), (234, 505)), red)
  // 蓝：Monaco → NC22 汇合点
  cur(((522, 378), (538, 402), (580, 425), (640, 440), (672, 465), (690, 505), (693, 510)), blue)
  // 红右：Monaco → 右侧节点（1060,565）
  cur(((528, 378), (558, 418), (620, 436), (700, 450), (800, 458), (900, 460), (980, 470), (1030, 485), (1055, 505), (1060, 520)), red)

  // ============ Beauregard 向下的曲线族 ============
  // 红左：→ NC22 汇合点
  cur(((1042, 170), (1005, 195), (992, 235), (988, 320), (985, 385), (975, 425), (930, 440), (850, 446), (770, 450), (720, 468), (700, 495), (693, 510)), red)
  // 蓝左：→ 右侧节点（1060,565）
  cur(((1048, 170), (1028, 195), (1020, 250), (1020, 350), (1022, 400), (1040, 455), (1056, 480), (1060, 500), (1060, 520)), blue)
  // 中红：→ 向右下绕行 → 底部节点（643,777）
  cur(((1045, 170), (1048, 220), (1048, 330), (1050, 380), (1075, 398), (1130, 408), (1210, 418), (1265, 424), (1285, 445), (1290, 520), (1288, 590), (1260, 620), (1180, 632), (1100, 650), (1000, 668), (900, 672), (820, 673), (740, 674), (690, 684), (662, 712), (645, 745), (643, 758)), red)
  // 右蓝：→ 向右下绕行 → 底部节点（876,777）
  cur(((1045, 170), (1072, 190), (1082, 250), (1082, 340), (1088, 378), (1130, 400), (1210, 415), (1265, 424), (1300, 440), (1315, 480), (1318, 540), (1312, 590), (1285, 612), (1220, 625), (1130, 645), (1020, 667), (950, 675), (900, 685), (888, 712), (879, 745), (876, 758)), blue)
  // 右侧远支红线：→ 节点（1313,350）
  cur(((1045, 168), (1075, 190), (1120, 208), (1200, 225), (1270, 242), (1305, 270), (1313, 300), (1313, 338)), red)
  // 节点 1313 的短主干
  draw.line(P(1313, 342), P(1313, 345), stroke: S(purple, 2pt))

  // ============ NC15 分支 ============
  // NC15 括号：左端节点（125,510）— 右端节点（350,557）
  draw.line(P(125, 510), P(350, 510), stroke: S(purple, 2.0pt))
  draw.line(P(350, 510), P(350, 548), stroke: S(purple, 2.0pt))
  draw.line(P(125, 522), P(125, 565), stroke: S(purple, 2.0pt))
  draw.line(P(125, 590), P(125, 602), stroke: S(purple, 2.0pt))
  // NC15 底部节点发出的长曲线：红 → 底部右节点（876,777）
  cur(((125, 626), (190, 645), (320, 660), (480, 668), (620, 674), (720, 676), (800, 678), (850, 692), (872, 725), (876, 755)), red)
  // 蓝 → 底部左节点（643,777）
  cur(((125, 626), (190, 648), (320, 664), (480, 672), (580, 680), (615, 692), (636, 718), (643, 755)), blue)

  // ============ NC22 分支 ============
  draw.line(P(580, 510), P(807, 510), stroke: S(purple, 2.0pt))
  draw.line(P(580, 510), P(580, 553), stroke: S(purple, 2.0pt))
  draw.line(P(807, 510), P(807, 542), stroke: S(purple, 2.0pt))

  // ============ 右侧节点 1060 主干 ============
  draw.line(P(1060, 500), P(1060, 555), stroke: S(purple, 2.0pt))

  // ============ 节点符号 ============
  node(296, 348, dir: "right")
  node(811, 187, dir: "down")
  node(765, 354, dir: "right")
  node(1313, 350, dir: "right")
  node(125, 510, dir: "up")
  node(350, 557, dir: "right")
  node(807, 556, dir: "right")
  node(1060, 566, dir: "right")
  node(125, 614, dir: "down")
  node(643, 768, dir: "right")
  node(876, 768, dir: "right")

  // ============ 名称标签框 ============
  // NC22-0732 的粉色高亮外框
  R(524, 551, 644, 593, fill: rgb("#f9d8d8"), stroke: S(rgb("#f0b6b6"), 1.2pt), r: 8)
  label(575, 150, 82, [Ruddy])
  label(806, 150, 66, [03EL])
  label(1045, 150, 104, [Beauregard])
  label(520, 365, 86, [Monaco])
  label(112, 578, 96, [NC15-0650], fill: rgb("#fafafa"), edge: rgb("#e0c8c8"), ew: 1.6pt)
  label(583, 571, 108, [NC22-0732], fill: rgb("#fdeeee"), edge: rgb("#f0b6b6"), ew: 1.2pt)

  // ============ 底部 Pedigree string ============
  draw.line(P(8, 862), P(1434, 862), stroke: S(rgb("#e0e0e0"), 0.8pt))
  T(8, 874, [系谱字符串], size: 5.8pt, fill: rgb("#333333"), anchor: "west", weight: "bold")
  draw.line(P(8, 885), P(1434, 885), stroke: S(rgb("#e0e0e0"), 0.8pt))
  R(48, 888, 214, 912, fill: rgb("#f4f4f8"), stroke: S(rgb("#9999bb"), 1pt), r: 2)
  T(60, 900, [亲本], size: 6pt, fill: rgb("#333333"), anchor: "west")
  draw.line(P(198, 898), P(204, 904), P(210, 898), stroke: S(rgb("#555555"), 1.3pt))
  T(228, 900, [Beauregard/Monaco], size: 6pt, fill: rgb("#333333"), anchor: "west")
})
