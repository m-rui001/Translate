// ============================================================
// 练习题图（p425 第 1 题）—— 投影交互系统：(a) 系统构成示意图（投影仪、桌面、
// 发射器、两个接收器、计算机与两人）；(b) 桌面/椅子电容耦合层结构 + 等效电路
// 人物为简化矢量插画（灰阶示意）；文字标注与连接关系逐一对应原图
// 原图：figures/fig_ex_p425_1.png（1381×904 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1381
#let H = 904
#let wcm = 17
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let gray = rgb("#8d8d8d")
#let lgray = rgb("#b5b5b5")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 12pt)

// 灰色圆头粗肢体（带黑色描边）
#let limb(pts, wpt: 8pt, fill: gray) = {
  draw.line(..pts.map(((x, y)) => P(x, y)),
    stroke: (paint: ink, thickness: wpt + 2.2pt, cap: "round"))
  draw.line(..pts.map(((x, y)) => P(x, y)),
    stroke: (paint: fill, thickness: wpt, cap: "round"))
}
// 实心小箭头（指向 dir 指定方向，tip 为尖端）
#let ari(tip-x, tip-y, dir-x, dir-y, len: 16, hw: 7) = {
  let l = calc.sqrt(dir-x * dir-x + dir-y * dir-y)
  let ux = dir-x / l
  let uy = dir-y / l
  let bx = tip-x - ux * len
  let by = tip-y - uy * len
  draw.line(P(tip-x, tip-y), P(bx - uy * hw, by + ux * hw), P(bx + uy * hw, by - ux * hw),
    fill: ink, stroke: none, close: true)
}
// 圆角矩形（4 条边 + 圆弧近似：用多段折线）
#let rrect(x0, y0, x1, y1, r, fill: white, stroke: (paint: ink, thickness: 1.2pt)) = {
  let pts = ()
  let cs = ((x1 - r, y0 + r, -90, 0), (x1 - r, y1 - r, 0, 90),
            (x0 + r, y1 - r, 90, 180), (x0 + r, y0 + r, 180, 270))
  for (cx, cy, a0, a1) in cs {
    for i in range(0, 9) {
      let a = (a0 + (a1 - a0) * i / 8) * 1deg
      pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
  }
  draw.line(..pts, fill: fill, stroke: stroke, close: true)
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== (a) 系统构成 =====================
  draw.content(P(33, 27), anchor: "center", text(size: 15pt, fill: ink)[(a)])
  draw.content(P(279, 64), anchor: "center", text(size: 12.5pt, fill: ink)[Projector])
  // 投影仪机身与镜头
  draw.rect(P(253, 87), P(292, 148), fill: lgray, stroke: (paint: ink, thickness: 1.4pt))
  draw.rect(P(262, 148), P(282, 160), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  // 投影光锥
  draw.line(P(265, 160), P(157, 365), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(281, 160), P(394, 365), stroke: (paint: ink, thickness: 1.0pt))

  // 左侧椅子（白底黑框）
  let cst = (paint: ink, thickness: 1.3pt)
  draw.rect(P(54, 378), P(68, 518), fill: white, stroke: cst)
  draw.rect(P(52, 515), P(162, 530), fill: white, stroke: cst)
  draw.rect(P(58, 530), P(70, 600), fill: white, stroke: cst)
  draw.rect(P(150, 530), P(163, 620), fill: white, stroke: cst)
  // 右侧椅子
  draw.rect(P(470, 378), P(484, 518), fill: white, stroke: cst)
  draw.rect(P(360, 515), P(484, 530), fill: white, stroke: cst)
  draw.rect(P(471, 530), P(484, 600), fill: white, stroke: cst)
  draw.rect(P(363, 530), P(377, 620), fill: white, stroke: cst)

  // 左人物（面向右）
  draw.circle(P(94, 315), radius: 27 * u, fill: gray, stroke: (paint: ink, thickness: 1.4pt))
  limb(((88, 350), (88, 492)), wpt: 15pt)                 // 躯干
  limb(((100, 362), (130, 392), (160, 400)), wpt: 7.5pt)   // 手臂
  limb(((88, 500), (168, 505)), wpt: 10pt)                 // 大腿
  limb(((168, 505), (222, 585)), wpt: 8.5pt)               // 小腿
  limb(((222, 588), (238, 600)), wpt: 5.5pt)               // 脚
  // 右人物（面向左）
  draw.circle(P(432, 315), radius: 27 * u, fill: gray, stroke: (paint: ink, thickness: 1.4pt))
  limb(((432, 350), (432, 492)), wpt: 15pt)
  limb(((420, 362), (390, 392), (358, 400)), wpt: 7.5pt)
  limb(((432, 500), (352, 505)), wpt: 10pt)
  limb(((352, 505), (300, 585)), wpt: 8.5pt)
  limb(((300, 588), (276, 600)), wpt: 5.5pt)

  // 桌面与桌腿
  draw.rect(P(125, 435), P(452, 447), fill: rgb("#9a9a9a"), stroke: (paint: ink, thickness: 1.3pt))
  draw.rect(P(137, 447), P(149, 540), fill: white, stroke: cst)
  draw.rect(P(392, 447), P(404, 540), fill: white, stroke: cst)

  // 发射器 / 接收器 / 计算机 方框
  let bst = (paint: ink, thickness: 1.4pt)
  draw.rect(P(197, 638), P(346, 701), fill: white, stroke: bst)
  draw.content(P(271.5, 670), anchor: "center", text(size: 12.5pt, fill: ink)[Transmitter])
  draw.rect(P(48, 719), P(170, 781), fill: white, stroke: bst)
  draw.content(P(109, 750), anchor: "center", text(size: 12.5pt, fill: ink)[Receiver])
  draw.rect(P(375, 719), P(497, 781), fill: white, stroke: bst)
  draw.content(P(436, 750), anchor: "center", text(size: 12.5pt, fill: ink)[Receiver])
  rrect(140, 809, 402, 883, 22, fill: white, stroke: bst)
  draw.content(P(271, 846), anchor: "center", text(size: 12.5pt, fill: ink)[Computer])

  // 连接线与箭头
  let wst = (paint: ink, thickness: 1.2pt)
  // 发射器 → 桌面（向上箭头）
  draw.line(P(273, 638), P(273, 456), stroke: wst)
  ari(273, 449, 0, -1)
  // 两把椅子 → 接收器（向下箭头）
  draw.line(P(104.5, 530), P(104.5, 715), stroke: wst)
  ari(104.5, 719, 0, 1)
  draw.line(P(434, 530), P(434, 715), stroke: wst)
  ari(434, 719, 0, 1)
  // 接收器 → 计算机
  draw.line(P(170, 750), P(207, 750), P(207, 803), stroke: wst)
  ari(207, 809, 0, 1)
  draw.line(P(374, 750), P(339, 750), P(339, 803), stroke: wst)
  ari(339, 809, 0, 1)
  // 计算机 → 投影仪（右侧长折线）
  draw.line(P(402, 846), P(573, 846), P(573, 121), P(303, 121), stroke: wst)
  ari(296, 121, -1, 0)

  // ===================== (b) 层结构与电路 =====================
  draw.content(P(634, 27), anchor: "center", text(size: 15pt, fill: ink)[(b)])
  // 绝缘层标注与箭头
  draw.content(P(686, 126), anchor: "center", text(size: 12.5pt, fill: ink)[Insulating])
  draw.content(P(686, 160), anchor: "center", text(size: 12.5pt, fill: ink)[Layer])
  draw.line(P(730, 193), P(760, 231), stroke: (paint: ink, thickness: 1.2pt))
  ari(762, 235, 0.75, 0.66)

  // 绝缘薄层
  draw.rect(P(738, 233), P(1336, 244), fill: rgb("#e2e5e7"), stroke: (paint: ink, thickness: 1.0pt))
  // 三段天线（深灰条）
  for (a, b) in ((768, 960), (1024, 1140), (1178, 1330)) {
    draw.rect(P(a, 244), P(b, 258), fill: rgb("#565656"), stroke: (paint: ink, thickness: 1.0pt))
  }
  // 基底：自白到黑的竖向渐变（用 40 条水平色带模拟）
  for i in range(0, 40) {
    let t = i / 39
    let v = 248 - 218 * t
    let y0 = 258 + i * (58 / 40)
    let y1 = 258 + (i + 1) * (58 / 40)
    let c = rgb(int(248 - 34 * t), int(248 - 34 * t), int(248 - 34 * t))
    draw.rect(P(738, y0), P(1336, y1), fill: c, stroke: none)
  }
  draw.rect(P(738, 258), P(1336, 316), stroke: (paint: ink, thickness: 1.2pt))

  // 基底与天线标注
  draw.content(P(806, 371), anchor: "center", text(size: 12.5pt, fill: ink)[Substrate])
  draw.line(P(817, 350), P(797, 320), stroke: (paint: ink, thickness: 1.2pt))
  ari(795, 316, -0.31, -0.95)
  draw.content(P(1078, 407), anchor: "center", text(size: 12.5pt, fill: ink)[Antennas])
  // 三根指向天线段的箭头
  draw.line(P(1055, 390), P(938, 275), stroke: (paint: ink, thickness: 1.2pt))
  ari(930, 267, -0.66, -0.75)
  draw.line(P(1080, 360), P(1080, 276), stroke: (paint: ink, thickness: 1.2pt))
  ari(1080, 268, 0, -1)
  draw.line(P(1097, 388), P(1218, 276), stroke: (paint: ink, thickness: 1.2pt))
  ari(1226, 268, 0.62, -0.78)

  // 手指轮廓（右上角，按压绝缘层）
  let fst = (paint: ink, thickness: 2.0pt)
  // 指尖 + 下缘 + 上缘（手绘近似）
  draw.line(..((1075, 200), (1063, 222), (1068, 244), (1105, 256), (1160, 250),
               (1225, 232), (1290, 205), (1360, 188)).map(((x, y)) => P(x, y)), stroke: fst)
  draw.line(..((1075, 200), (1120, 170), (1190, 135), (1270, 95), (1340, 55), (1368, 36)).map(((x, y)) => P(x, y)), stroke: fst)
  draw.line(P(1360, 188), P(1368, 36), stroke: (paint: ink, thickness: 1.6pt))
  // 指甲弧线
  draw.line(..((1088, 214), (1110, 205), (1128, 220), (1122, 238)).map(((x, y)) => P(x, y)), stroke: (paint: ink, thickness: 1.5pt))
  draw.line(..((1178, 196), (1196, 214), (1200, 232)).map(((x, y)) => P(x, y)), stroke: (paint: ink, thickness: 1.5pt))

  // ---------- 等效电路 ----------
  let cst2 = (paint: ink, thickness: 1.3pt)
  // 外圈导线
  draw.line(P(726.5, 553.5), P(866.5, 553.5), stroke: cst2)
  draw.line(P(895.5, 553.5), P(1072.5, 553.5), stroke: cst2)
  draw.line(P(1100.5, 553.5), P(1246.5, 553.5), stroke: cst2)
  draw.line(P(726.5, 553.5), P(726.5, 645), stroke: cst2)
  draw.line(P(726.5, 782), P(726.5, 881.5), stroke: cst2)
  draw.line(P(726.5, 881.5), P(1246.5, 881.5), stroke: cst2)
  draw.line(P(1246.5, 553.5), P(1246.5, 690), stroke: cst2)
  draw.line(P(1246.5, 772), P(1246.5, 881.5), stroke: cst2)
  // 电容极板
  for x in (866.5, 895.5, 1072.5, 1100.5) {
    draw.line(P(x, 509), P(x, 598), stroke: (paint: ink, thickness: 1.2pt))
  }
  draw.content(P(876, 480), anchor: "center", text(size: 14pt, fill: ink)[C#sub[table]])
  draw.content(P(1086, 480), anchor: "center", text(size: 14pt, fill: ink)[C#sub[chair]])
  // 电压源圆圈与 +/−
  draw.circle(P(726.5, 713.5), radius: 68.5 * u, fill: white, stroke: (paint: ink, thickness: 1.4pt))
  draw.content(P(727, 678), anchor: "center", text(size: 16pt, fill: ink)[+])
  draw.line(P(716, 747), P(737, 747), stroke: (paint: ink, thickness: 1.6pt))
  draw.content(P(882, 706), anchor: "center", text(size: 13pt, fill: ink)[Transmitter])
  // 接收器方框
  draw.rect(P(1154, 690), P(1346, 772), fill: white, stroke: bst)
  draw.content(P(1250, 730), anchor: "center", text(size: 13pt, fill: ink)[Receiver])
}, length: 1cm)
