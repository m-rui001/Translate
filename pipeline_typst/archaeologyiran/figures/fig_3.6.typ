// =====================================================================
// 图 3.6 —— 青铜时代伊朗高原大型庄园/聚落遗址平面示意图
// 原图：figures/fig_3.6.jpg（538×382）
// 说明：外围为带圆形角堡的围墙，内部包含领主住宅、庭院、粮仓、
//       谷仓、代表住宅、农夫住宅、畜舍、浴室与主门等；
//       外围标注现代农田与现代工厂，附指北针与 0–20 m 比例尺。
//       坐标按原图像素量取（左上原点），y 轴翻转。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 538
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.8pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")
#let gray = rgb("#8f8f8f")
#let fillg = rgb("#c9c9c9")
#let th = (paint: ink, thickness: 0.55pt)
#let thin = (paint: ink, thickness: 0.4pt)

// 空心矩形
#let box(x0, y0, x1, y1, st: th, fl: none) = draw.rect(P(x0, y0), P(x1, y1), fill: fl, stroke: st)
// 实心墙线
#let ln(x0, y0, x1, y1, st: th) = draw.line(P(x0, y0), P(x1, y1), stroke: st)
// 带引线的文字标注
#let lab(x, y, s, tx, ty, anchor: "center") = {
  draw.content(P(x, y), text(size: 5.8pt)[#s], anchor: anchor)
  if tx != none {
    draw.line(P(tx, ty), P(x, y), stroke: (paint: ink, thickness: 0.35pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 图框 ----------------
  draw.rect(P(4, 2), P(534, 380), fill: none, stroke: (paint: ink, thickness: 0.8pt))

  // ---------------- 现代农田点纹（上方、左右边缘） ----------------
  // 用小的 V 形符号表现农田
  let vee(x, y) = {
    draw.line(P(x - 1.6, y - 1.2), P(x, y + 1.2), P(x + 1.6, y - 1.2), stroke: (paint: gray, thickness: 0.45pt))
  }
  for row in range(0, 9) {
    for col in range(0, 16) {
      let x = 14 + col * 14.6
      let y = 12 + row * 12.5
      // 顶部农田区域（避开标题）
      if y < 100 and not (x > 120 and x < 200 and y > 20 and y < 35) { vee(x, y) }
    }
  }
  for row in range(0, 12) {
    for col in range(0, 3) {
      let x = 8 + col * 11
      let y = 115 + row * 15
      if y < 330 { vee(x, y) }
    }
  }
  for row in range(0, 14) {
    for col in range(0, 4) {
      let x = 470 + col * 12
      let y = 35 + row * 14
      if y < 240 { vee(x, y) }
    }
  }

  // ---------------- 外围旧墙/旧堡垒曲线 ----------------
  draw.line(P(63, 72), P(52, 45), P(62, 20), P(90, 12), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(500, 115), P(510, 160), P(505, 215), P(488, 265), stroke: (paint: ink, thickness: 0.5pt))

  // ---------------- 现代工厂斜线区（右下角） ----------------
  let fac = ((200, 380), (430, 340), (534, 300), (534, 380))
  draw.line(..fac.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#ededed"), stroke: (paint: ink, thickness: 0.5pt))
  // 斜线填充
  for k in range(0, 60) {
    let a = k * 7.0
    let x1 = 210 + a
    let y1 = 380
    let x2 = x1 + 55
    let y2 = 310
    if x2 > 534 { break }
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: gray, thickness: 0.35pt))
  }

  // ---------------- 庄园外围墙与圆形角堡 ----------------
  // 外墙双线（上、左、下、右）
  let outer = ((80, 92), (150, 72), (280, 62), (460, 55), (474, 80), (478, 200), (476, 275),
               (400, 282), (290, 285), (180, 290), (70, 295), (58, 270), (56, 180), (58, 120))
  draw.line(..outer.map(p => P(p.at(0), p.at(1))), close: true, fill: none, stroke: (paint: ink, thickness: 0.9pt))
  // 角堡（圆环）
  for (cx, cy) in ((82, 95), (466, 58), (476, 282), (58, 294)) {
    draw.circle(P(cx, cy), radius: 7.5 * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))
    draw.circle(P(cx, cy), radius: 4.0 * u, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  }
  // 左侧中部小门/缺口
  draw.line(P(52, 180), P(65, 180), stroke: (paint: ink, thickness: 0.6pt))

  // ---------------- 领主花园与灌溉渠 ----------------
  draw.line(P(78, 155), P(88, 128), P(104, 108), P(120, 103), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(86, 186), P(94, 160), P(108, 135), stroke: (paint: ink, thickness: 0.5pt))
  // 花园边界点线
  draw.line(P(92, 104), P(92, 185), stroke: (paint: ink, thickness: 0.4pt, dash: (2pt, 2pt)))

  // ---------------- 领主住宅（左侧中上） ----------------
  box(131, 96, 153, 188, st: th)
  box(153, 100, 176, 185, st: th)
  // 内部房间分隔
  for yy in (110, 122, 134, 146, 158, 170) { ln(131, yy, 153, yy, st: thin) }
  box(155, 108, 172, 128, st: thin)
  box(155, 135, 172, 155, st: thin)
  box(155, 160, 172, 180, st: thin)
  // 主屋（2 号）与庭院
  box(136, 185, 176, 228, st: th)
  ln(136, 200, 176, 200, st: thin)
  ln(152, 200, 152, 228, st: thin)
  // 小房间与走廊
  box(180, 150, 236, 166, st: th)
  box(180, 166, 214, 180, st: th)
  box(214, 160, 250, 174, st: th)
  box(206, 174, 240, 192, st: th)
  ln(222, 174, 222, 192, st: thin)
  box(182, 196, 206, 216, st: th)
  box(206, 196, 226, 216, st: th)

  // ---------------- 浴室与院落（左下） ----------------
  box(146, 232, 178, 262, st: th)
  box(156, 240, 168, 252, st: thin)
  // 现代使用（灰色方块）
  box(174, 244, 196, 266, st: th, fl: fillg)
  // 小平台
  box(96, 240, 122, 248, st: thin)

  // ---------------- 领主畜舍（左下长建筑） ----------------
  box(139, 272, 290, 305, st: th)
  for k in range(0, 8) {
    let xx = 156 + k * 16
    ln(xx, 272, xx, 286, st: thin)
    ln(xx, 290, xx, 305, st: thin)
    // 小隔间柱墩
    draw.rect(P(xx - 3, 286), P(xx + 3, 290), fill: white, stroke: thin)
  }
  // 东侧附属畜舍
  box(290, 270, 318, 305, st: th)
  ln(304, 270, 304, 305, st: thin)
  ln(290, 286, 318, 286, st: thin)

  // ---------------- 主门 ----------------
  box(290, 282, 305, 310, st: th)
  box(305, 284, 316, 308, st: th)
  draw.circle(P(300, 296), radius: 5.5 * u, fill: none, stroke: (paint: ink, thickness: 0.8pt))
  ln(294, 296, 306, 296, st: thin)
  ln(300, 290, 300, 302, st: thin)

  // ---------------- 领主骆驼院（上中） ----------------
  draw.line(P(184, 96), P(184, 172), stroke: (paint: ink, thickness: 0.4pt, dash: (2pt, 2pt)))
  draw.line(P(184, 96), P(340, 96), stroke: (paint: ink, thickness: 0.4pt, dash: (2pt, 2pt)))
  draw.line(P(320, 96), P(320, 170), stroke: (paint: ink, thickness: 0.4pt, dash: (2pt, 2pt)))
  // 院内弧线（围栏/帐篷）
  draw.line(P(256, 170), P(252, 155), P(258, 142), P(270, 136), stroke: (paint: ink, thickness: 0.8pt))
  // 点上方的斜线阴影带
  for k in range(0, 14) {
    let xx = 258 + k * 5
    if xx < 330 { ln(xx, 88, xx + 5, 96, st: (paint: ink, thickness: 0.4pt)) }
  }

  // ---------------- 粮仓（Granary，中下） ----------------
  box(278, 200, 364, 262, st: th)
  // 内部通道与房间
  ln(296, 200, 296, 262, st: thin)
  ln(340, 200, 340, 262, st: thin)
  ln(278, 216, 296, 216, st: thin)
  ln(278, 232, 296, 232, st: thin)
  ln(278, 248, 296, 248, st: thin)
  box(302, 208, 326, 232, st: thin)
  box(302, 238, 330, 256, st: thin)
  box(342, 208, 360, 230, st: thin)
  box(342, 236, 360, 258, st: thin)
  // 南侧小附属
  box(280, 262, 302, 282, st: th)
  ln(290, 262, 290, 282, st: thin)
  ln(280, 272, 302, 272, st: thin)
  // 灰色现代使用小块
  box(356, 170, 372, 186, st: th, fl: fillg)
  box(278, 246, 298, 262, st: th, fl: fillg)

  // ---------------- 代表住宅 ----------------
  box(340, 160, 392, 200, st: th)
  ln(358, 160, 358, 200, st: thin)
  ln(372, 160, 372, 200, st: thin)
  ln(340, 178, 392, 178, st: thin)
  box(380, 200, 402, 232, st: th)
  ln(380, 216, 402, 216, st: thin)

  // ---------------- 农夫院与农夫住宅（右侧两列） ----------------
  // 西侧长条住宅
  box(390, 70, 410, 280, st: th)
  for k in range(0, 8) {
    let yy = 76 + k * 26
    box(394, yy, 406, yy + 16, st: thin)
    ln(400, yy, 400, yy + 16, st: thin)
  }
  // 东侧长条住宅
  box(430, 62, 452, 280, st: th)
  for k in range(0, 8) {
    let yy = 68 + k * 26
    box(434, yy, 448, yy + 16, st: thin)
    ln(441, yy, 441, yy + 16, st: thin)
  }
  // 农场主院落边界
  draw.line(P(410, 90), P(430, 90), stroke: (paint: ink, thickness: 0.4pt, dash: (2pt, 2pt)))
  // 底部农夫住宅
  box(320, 292, 390, 312, st: th)
  for k in range(0, 4) { box(330 + k * 14, 296, 340 + k * 14, 308, st: thin) }
  // 右侧小建筑（5 号）
  box(410, 232, 448, 270, st: th)
  ln(410, 250, 448, 250, st: thin)
  ln(430, 232, 430, 270, st: thin)
  // 圆弧小院
  draw.circle(P(371, 286), radius: 8 * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))

  // ---------------- 旧农夫住宅（顶部） ----------------
  draw.line(P(288, 76), P(390, 68), stroke: (paint: ink, thickness: 0.55pt))
  draw.line(P(288, 86), P(390, 80), stroke: (paint: ink, thickness: 0.55pt))
  for k in range(0, 9) {
    ln(296 + k * 10, 76 - k * 0.7, 304 + k * 10, 82 - k * 0.7, st: thin)
  }

  // ---------------- 文字标注 ----------------
  // 外围说明
  draw.content(P(165, 28), text(size: 6.2pt)[现代农田], anchor: "center")
  draw.content(P(352, 318), text(size: 6.2pt)[现代工厂], anchor: "center")
  lab(32, 70, "北", none, none)
  // 指北针
  ln(16, 85, 16, 55)
  draw.line(P(16, 55), P(12, 64), P(20, 64), close: true, fill: ink, stroke: none)
  // 主要建筑名称
  lab(120, 125, "领主 花园", 118, 162)
  lab(126, 158, "领主 房屋", 148, 190)
  lab(68, 196, "灌溉渠", 104, 180, anchor: "center")
  lab(112, 248, "浴室", 142, 245)
  lab(222, 106, "领主 院落", none, none)
  lab(222, 118, "(骆驼)", none, none)
  lab(330, 58, "旧 农人 houses", 342, 82)
  lab(420, 42, "农人 houses", 424, 70)
  lab(468, 140, "农人 院落", 450, 160)
  lab(476, 226, "旧棱堡与墙", 478, 262)
  lab(332, 148, "房屋 为 representative", 372, 190)
  draw.content(P(298, 178), text(size: 6.0pt)[小巷], anchor: "center")
  draw.content(P(258, 214), text(size: 6.0pt, rotate(-90deg, reflow: true)[小巷]), anchor: "center")
  draw.content(P(292, 220), text(size: 6.2pt)[Granary], anchor: "center")
  lab(226, 182, "领主 院落", none, none)
  lab(214, 300, "领主 动物 房屋", none, none)
  lab(270, 318, "主门", 300, 306)
  lab(220, 332, "Guard 与 骆驼 herder's 房间", 270, 312)
  lab(312, 330, "农人 动物 院落", 326, 310)
  lab(370, 300, "农人 房屋", 358, 294)
  // 编号
  draw.content(P(160, 168), text(size: 6.0pt)[2], anchor: "center")
  draw.content(P(372, 222), text(size: 6.0pt)[3], anchor: "center")
  draw.content(P(420, 236), text(size: 6.0pt)[5], anchor: "center")

  // ---------------- 图例：现代使用 ----------------
  box(14, 344, 34, 356, st: (paint: ink, thickness: 0.6pt), fl: fillg)
  draw.content(P(38, 350), text(size: 6.0pt)[现代用途], anchor: "west")

  // ---------------- 比例尺 ----------------
  let sx = 455
  let sy = 362
  let sw = 65
  draw.line(P(sx, sy), P(sx + sw, sy), stroke: (paint: ink, thickness: 1.2pt))
  for k in range(0, 3) {
    draw.line(P(sx + k * sw / 2, sy - 4), P(sx + k * sw / 2, sy + 4), stroke: (paint: ink, thickness: 0.6pt))
  }
  draw.rect(P(sx, sy - 2), P(sx + sw / 2, sy + 2), fill: ink, stroke: none)
  draw.content(P(sx, sy - 9), text(size: 5.6pt)[0], anchor: "center")
  draw.content(P(sx + sw / 2, sy - 9), text(size: 5.6pt)[10], anchor: "center")
  draw.content(P(sx + sw, sy - 9), text(size: 5.6pt)[20 m], anchor: "center")
})
