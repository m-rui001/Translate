// =====================================================================
// 图 2.64 —— 接合菌门(Zygomycete)生活史：
//   无性生殖：菌丝 → 孢子囊孢子 → 萌发 → 菌丝；
//   有性生殖：+ / − 配型菌丝形成配子囊(质配) → 接合孢子囊 → 核配 → 二倍体接合子
//   → 减数分裂与萌发 → 孢子囊(单倍体孢子) → 萌发
// 原图：2.64.jpg（864×930）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 864
#let H = 930
#let k = kit(W, H, wcm: 12.6)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 12.6cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let hfill = rgb("#f8f0d8")
#let hd = rgb("#3a3228")
#let arrc = rgb("#8a7858")
#let maroon = rgb("#8a2a3a")
#let teal = rgb("#1a8a7a")
#let notebg = rgb("#fbe8cc")
#let noteedge = rgb("#e0c090")

// 菌丝管（两条平行线 + 端点圆弧，内散布细胞核点）
// 用粗描边法：外深色细线 + 内浅色填充
#let hyph(pts, w: 26pt, dots: true, nuc: "black") = {
  curve(pts, stroke: st(hd, w + 3.4pt))
  curve(pts, stroke: st(hfill, w))
  if dots {
    for i in range(pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      let n = 3
      for j in range(n) {
        let t = (j + 0.5) / n
        let x = a.at(0) + (b.at(0) - a.at(0)) * t
        let y = a.at(1) + (b.at(1) - a.at(1)) * t
        let col = if nuc == "mix" { if (i + j) * 1.0 < 0.0 { rgb("#2a8a3a") } else if calc.rem(i + j, 2) == 0 { rgb("#b83a3a") } else { rgb("#2a8a3a") } } else { rgb("#2a2420") }
        circle(x, y, 3.2, fill: col, stroke: none)
      }
    }
  }
}

// 孢子（白色小椭圆，黑色描边）
#let spore(cx, cy, rx: 13, ry: 8, ang: 0deg) = {
  let pts = ()
  for i in range(16) {
    let a = i * 22.5deg
    let x = rx * calc.cos(a)
    let y = ry * calc.sin(a)
    pts.push((cx + x * calc.cos(ang) - y * calc.sin(ang), cy + x * calc.sin(ang) + y * calc.cos(ang)))
  }
  curve(pts, fill: white, stroke: st(hd, 1.8pt), close: true)
}

// 粗棕色箭头（弧线折线 + 箭头）
#let barrow(pts, t: 9pt, scale: 1.7, dash: none) = {
  for i in range(pts.len() - 2) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: st(arrc, t, dash: dash))
  }
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(arrc, t, dash: dash),
            mark: (end: "triangle", fill: arrc, scale: scale))
}

// 编号说明框
#let notebox(x0, y0, x1, y1, num, title, lines) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: notebg, stroke: st(noteedge, 1.4pt))
  draw.circle(P(x0 + 22, y0 + 26), radius: 15 * k.u, fill: rgb("#fbe8cc"), stroke: st(hd, 1.8pt))
  txt(x0 + 22, y0 + 26, text(size: 10pt, weight: "bold")[#num])
  txt(x0 + 42, y0 + 26, text(size: 9.2pt, weight: "bold")[#title], anchor: "west")
  for (i, ln) in lines.enumerate() {
    txt(x0 + 10, y0 + 48 + i * 22, text(size: 8.4pt, ln), anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 标题 =================
  txt(440, 24, text(size: 12.4pt, weight: "bold")[接合菌生活史])

  // ================= 顶部：菌丝体 =================
  txt(490, 66, text(size: 10.2pt, fill: maroon, weight: "bold")[菌丝体])
  hyph(((362, 94), (420, 86), (500, 82), (570, 84), (614, 78)), nuc: "black")
  hyph(((360, 146), (430, 140), (510, 136), (580, 138), (620, 148)), nuc: "black")
  // 菌丝内部细胞核（黑点）已由 hyph 提供

  // ================= 无性生殖（中上部环）=================
  txt(448, 210, text(size: 11pt, fill: teal, weight: "bold")[无性])
  txt(448, 228, text(size: 11pt, fill: teal, weight: "bold")[繁殖])
  // 左侧向下弧箭头（菌丝 → 孢子）
  barrow(((392, 120), (380, 170), (388, 220), (418, 250)), t: 9pt)
  txt(332, 196, text(size: 10.2pt, weight: "bold")[萌发])
  // 右侧向上弧箭头（孢子 → 菌丝）
  barrow(((540, 278), (590, 240), (610, 180), (608, 122)), t: 9pt)
  txt(630, 196, text(size: 10.2pt, weight: "bold")[有丝分裂])

  // 孢子簇
  for (sx, sy, rx, ry, ang) in ((440, 272, 13, 8, 20deg), (466, 264, 13, 8, -20deg), (490, 272, 13, 8, 30deg),
                                (438, 296, 13, 8, -30deg), (464, 288, 14, 8, 10deg), (492, 294, 13, 8, -10deg),
                                (514, 280, 13, 8, 40deg), (450, 318, 13, 8, 0deg), (478, 310, 13, 8, 20deg),
                                (504, 312, 13, 8, -20deg)) {
    spore(sx, sy, rx: rx, ry: ry, ang: ang)
  }
  txt(470, 340, text(size: 10.2pt, fill: maroon)[孢子])

  // ================= 孢子的两条萌发箭头 =================
  // 左下 → + 配型菌丝
  barrow(((444, 348), (410, 372), (360, 386), (318, 400)), t: 9pt)
  // 右下 → − 配型菌丝（右侧）
  barrow(((560, 336), (610, 350), (652, 380), (680, 410)), t: 9pt)
  txt(668, 310, text(size: 10.2pt, weight: "bold")[萌发])

  // ================= 左侧：+ / − 配型菌丝与配子囊 =================
  txt(292, 356, text(size: 9.8pt)[$+$ 交配型])
  txt(540, 405, text(size: 10.2pt, fill: maroon)[菌丝体])
  txt(540, 421, text(size: 10.2pt, fill: maroon)[(1n)])
  hyph(((276, 424), (340, 418), (400, 430), (452, 424), (486, 430)), w: 24pt, nuc: "mix", dots: false)
  // 菌丝内的彩色核（绿/红）
  for (nx, ny, col) in ((300, 420, rgb("#2a8a3a")), (330, 424, rgb("#b83a3a")), (390, 428, rgb("#2a8a3a")),
                        (420, 426, rgb("#b83a3a")), (452, 426, rgb("#2a8a3a")), (364, 440, rgb("#b83a3a"))) {
    circle(nx, ny, 4, fill: col, stroke: none)
  }
  // 配子囊（两菌丝相向凸起的膨大部分）
  curve(((352, 424), (362, 408), (380, 408), (388, 420), (378, 426), (358, 432)),
        fill: hfill, stroke: st(hd, 2pt), close: true)
  curve(((360, 470), (372, 452), (392, 452), (398, 464), (386, 470), (366, 474)),
        fill: hfill, stroke: st(hd, 2pt), close: true)
  hyph(((270, 484), (330, 478), (390, 486), (446, 480), (490, 486)), w: 24pt, nuc: "mix", dots: false)
  for (nx, ny, col) in ((300, 482, rgb("#b83a3a")), (336, 480, rgb("#2a8a3a")), (410, 484, rgb("#2a8a3a")),
                        (440, 482, rgb("#b83a3a")), (470, 484, rgb("#2a8a3a"))) {
    circle(nx, ny, 4, fill: col, stroke: none)
  }
  txt(545, 456, text(size: 9.8pt)[$-$ 交配型])
  // gametangia 标注（两行引线指向配子囊）
  txt(440, 520, text(size: 10.2pt, fill: maroon)[配子囊])
  draw.line(P(424, 510), P(388, 416), stroke: st(hd, 1.4pt))
  draw.line(P(414, 510), P(390, 462), stroke: st(hd, 1.4pt))

  // 中央：有性生殖（标题）
  txt(560, 528, text(size: 11pt, fill: teal, weight: "bold")[有性])
  txt(560, 546, text(size: 11pt, fill: teal, weight: "bold")[繁殖])

  // ================= ② 质配：配子囊融合 → 接合孢子囊 =================
  barrow(((354, 500), (358, 530), (362, 560), (358, 586)), t: 9pt)
  txt(452, 338+26, text(size: 0pt)[x]) // 占位（无）
  txt(390, 586, text(size: 10.2pt, fill: maroon)[接合孢子囊])
  hyph(((252, 650), (310, 640), (360, 648), (420, 640), (476, 646)), w: 24pt, nuc: "mix", dots: false)
  for (nx, ny, col) in ((282, 646, rgb("#2a8a3a")), (314, 646, rgb("#b83a3a")), (418, 644, rgb("#2a8a3a")),
                        (448, 644, rgb("#b83a3a"))) {
    circle(nx, ny, 4, fill: col, stroke: none)
  }
  hyph(((256, 690), (320, 682), (370, 688), (430, 682), (478, 688)), w: 24pt, nuc: "mix", dots: false)
  for (nx, ny, col) in ((286, 686, rgb("#b83a3a")), (316, 684, rgb("#2a8a3a")), (426, 684, rgb("#2a8a3a")),
                        (452, 686, rgb("#b83a3a"))) {
    circle(nx, ny, 4, fill: col, stroke: none)
  }
  // 接合孢子囊（圆球：浅黄底 + 深色小刺点 + 中央核）
  circle(358, 668, 26, fill: hfill, stroke: st(hd, 2.4pt))
  for i in range(10) {
    let a = i * 36deg
    draw.line(P(358 + 27 * calc.cos(a), 668 + 27 * calc.sin(a)),
              P(358 + 33 * calc.cos(a), 668 + 33 * calc.sin(a)), stroke: st(hd, 2pt))
  }
  circle(354, 666, 5, fill: rgb("#b83a3a"), stroke: none)
  circle(364, 672, 5, fill: rgb("#2a8a3a"), stroke: none)
  draw.line(P(378, 604), P(366, 646), stroke: st(hd, 1.4pt))

  // ================= ③ 核配 → 接合子（二倍体）=================
  barrow(((418, 660), (470, 676), (524, 712), (568, 730)), t: 9pt)
  hyph(((592, 752), (640, 744), (700, 752), (760, 744), (820, 750)), w: 24pt, nuc: "mix", dots: false)
  for (nx, ny, col) in ((620, 748, rgb("#2a8a3a")), (648, 748, rgb("#b83a3a")), (750, 748, rgb("#2a8a3a")),
                        (790, 748, rgb("#b83a3a"))) {
    circle(nx, ny, 4, fill: col, stroke: none)
  }
  hyph(((590, 794), (650, 786), (710, 792), (770, 786), (818, 792)), w: 24pt, nuc: "mix", dots: false)
  for (nx, ny, col) in ((620, 790, rgb("#b83a3a")), (652, 788, rgb("#2a8a3a")), (752, 788, rgb("#b83a3a")),
                        (786, 790, rgb("#2a8a3a"))) {
    circle(nx, ny, 4, fill: col, stroke: none)
  }
  // 接合子（圆球，紫灰色，中央大核）
  circle(672, 770, 24, fill: rgb("#e8e0f0"), stroke: st(hd, 2.4pt))
  circle(672, 770, 10, fill: rgb("#7a5aa0"), stroke: st(rgb("#4a2a70"), 1.4pt))
  txt(672, 838, text(size: 10.2pt, fill: maroon)[合子])
  txt(672, 854, text(size: 10.2pt, fill: maroon)[(2n)])

  // ================= ④ 减数分裂与萌发 → 孢子囊 =================
  barrow(((632, 738), (620, 700), (608, 650), (604, 600)), t: 9pt)
  // 孢子囊：基部菌丝 + 短柄 + 球状孢子囊
  hyph(((590, 510), (640, 502), (700, 510), (760, 502), (816, 508)), w: 24pt, nuc: "mix", dots: false)
  for (nx, ny, col) in ((620, 506, rgb("#2a8a3a")), (650, 506, rgb("#b83a3a")), (760, 506, rgb("#2a8a3a")),
                        (790, 506, rgb("#b83a3a"))) {
    circle(nx, ny, 4, fill: col, stroke: none)
  }
  // 基部膨大（孢子囊柄基）
  circle(646, 512, 20, fill: rgb("#e8e0f0"), stroke: st(hd, 2.2pt))
  circle(646, 512, 8, fill: rgb("#7a5aa0"), stroke: st(rgb("#4a2a70"), 1.2pt))
  // 柄
  draw.line(P(646, 494), P(648, 452), stroke: st(hd, 12pt))
  draw.line(P(646, 494), P(648, 452), stroke: st(hfill, 8pt))
  // 孢子囊球（白色，内部有小孢子点）
  circle(648, 426, 30, fill: rgb("#fbf8f0"), stroke: st(hd, 2.4pt))
  for (sx, sy) in ((636, 414), (654, 412), (644, 428), (660, 428), (632, 434), (648, 442), (664, 438)) {
    circle(sx, sy, 3.6, fill: rgb("#d8d0c0"), stroke: none)
  }
  // sporangium (1n) 标注
  txt(730, 398, text(size: 10.2pt, fill: maroon)[孢子囊])
  txt(724, 414, text(size: 10.2pt, fill: maroon)[(1n)])
  draw.line(P(724, 404), P(680, 420), stroke: st(hd, 1.4pt))
  draw.line(P(722, 420), P(666, 508), stroke: st(hd, 1.4pt))

  // 孢子囊 → 孢子（向上向左的弧箭头）
  barrow(((576, 440), (548, 400), (528, 360), (516, 330)), t: 9pt)

  // ================= 说明框 ①—④ =================
  notebox(30, 156, 226, 300, 1, "萌发：",
    ([菌丝体形成。若两种], [交配型（+ 和 −）], [彼此靠近，则形成], [配子囊。]))
  notebox(0, 536, 232, 690, 2, "质配：",
    ([$+$ 与 $-$ 型融合形成], [含多个单倍体核的], [接合孢子囊，并形成], [厚保护性外壳。]))
  notebox(246, 826, 522, 926, 3, "核配：",
    ([细胞核融合形成], [含多个二倍体核的合子。]))
  notebox(662, 570, 862, 716, 4, "减数分裂与萌发",
    ([接合孢子囊在], [短柄上生长。], [其内部形成], [单倍体孢子。]))
})
