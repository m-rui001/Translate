// =====================================================================
// 图 11.17 —— 肾素–血管紧张素–醛固酮系统（RAAS）通路及其放射/生理
// 效应：血管紧张素原 → 血管紧张素 I →（ACE）血管紧张素 II →
// AT1 / AT2 / MAS 受体；ACE 抑制剂（ACEIs）、ACE2、NEP/TOP 分支；
// 下方列出病理生理反应（血管通透性、氧化应激、高血压、炎症、纤维化）
// 与生理反应（血管收缩、ADH、水钠重吸收、醛固酮分泌）。
// 原图：fig_11.17.png（1248×942 px）
// 纯 CeTZ：器官图标（肾、肺、肝、肾上腺等）为简化示意，连线/箭头/
// 括号/文字逐项重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 942
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.58pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 5.58pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ink = rgb("#1a1a1a")
#let purple = rgb("#5a1a6a")
#let lpurple = rgb("#e6dcf2")
#let red = rgb("#c03030")
#let organ = rgb("#9a6a9a")

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let arw(x1, y1, x2, y2, fill: ink, th: 1.4pt, s: 10) = {
  L(x1, y1, x2, y2, fill: fill, th: th)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  L(x2, y2, x2 - ux * s - uy * s * 0.55, y2 - uy * s + ux * s * 0.55, fill: fill, th: th)
  L(x2, y2, x2 - ux * s + uy * s * 0.55, y2 - uy * s - ux * s * 0.55, fill: fill, th: th)
}
// 左向/右向/下向/上向小箭头
#let aleft(x, y, len: 40, fill: ink, th: 1.4pt) = arw(x, y, x - len, y, fill: fill, th: th, s: 10)
#let aright(x, y, len: 40, fill: ink, th: 1.4pt) = arw(x, y, x + len, y, fill: fill, th: th, s: 10)
#let aup(x, y, len: 40, fill: ink, th: 1.4pt) = arw(x, y, x, y - len, fill: fill, th: th, s: 10)
#let adown(x, y, len: 40, fill: ink, th: 1.4pt) = arw(x, y, x, y + len, fill: fill, th: th, s: 10)
// 蕾丝样小图标：红色圆泡
#let ring_icon(cx, cy, r, fill: rgb("#e8b0a8"), rim: rgb("#c07a70")) = {
  disc(cx, cy, r, fill: fill, stroke: rim, th: 1.6pt)
  disc(cx, cy, r * 0.72, fill: rgb("#f4d8d4"))
  disc(cx, cy, r * 0.5, fill: fill)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =====================================================
  // 左上：血压/血容量下降提示（粉底红字）
  // =====================================================
  draw.rect(P(195, 25), P(375, 95), fill: rgb("#f8e0e4"), stroke: none)
  // 两个红色向下箭头
  for yy in (43, 77) {
    L(212, yy - 10, 212, yy + 10, fill: red, th: 4pt)
    L(202, yy + 1, 212, yy + 10, fill: red, th: 3pt)
    L(222, yy + 1, 212, yy + 10, fill: red, th: 3pt)
  }
  T(300, 43, [血压], size: 6.48pt, fill: red, weight: "bold")
  T(300, 77, [体液量], size: 6.48pt, fill: red, weight: "bold")

  // =====================================================
  // 肾（左中）：肾脏图标 + Renin
  // =====================================================
  // 肾外形（豆形）
  disc(275, 150, 38, fill: organ)
  disc(295, 148, 26, fill: rgb("#f4eef4"))
  L(300, 150, 330, 150, fill: rgb("#b0704a"), th: 5pt)
  // 收集管/输尿管
  L(330, 150, 310, 200, fill: rgb("#d8b070"), th: 6pt)
  disc(310, 124, 9, fill: rgb("#c04a4a"))
  // 虚线弧：肾 → Renin
  let prev = P(312, 196)
  for i in range(1, 15) {
    let t = i / 14
    let x = 312 + 95 * t
    let y = 196 - 10 * calc.sin(t * 2 * calc.pi) - 15 * t
    draw.line(prev, P(x, y), stroke: (paint: ink, thickness: 1.2pt, dash: (array: (2pt, 2pt), phase: 0pt)))
    prev = P(x, y)
  }
  T(408, 186, [肾素], size: 6.48pt)
  L(438, 183, 596, 183, fill: ink, th: 1.6pt)

  // =====================================================
  // 肝（上中）：肝脏图标 + Angiotensinogen
  // =====================================================
  fpg(P(550, 30), P(580, 8), P(630, 6), P(650, 30), P(645, 60), P(600, 76), P(565, 60), fill: rgb("#b07a8a"))
  L(650, 30, 656, 60, fill: rgb("#8a5a6a"), th: 3pt)
  T(600, 100, [血管紧张素原], size: 6.66pt, fill: purple, weight: "bold", style: "italic")
  // 主竖线：血管紧张素原 → 血管紧张素 I
  adown(597, 108, len: 150)
  // 肾素水平线汇入主竖线（箭头汇合点）
  L(597, 183, 597, 186, fill: ink, th: 1.6pt)

  // =====================================================
  // 血管紧张素 I
  // =====================================================
  T(598, 270, [血管紧张素 I], size: 6.66pt, fill: purple, weight: "bold", style: "italic")

  // =====================================================
  // 右上分支：NEP / TOP → Angiotensin (1-7)
  // =====================================================
  L(690, 270, 1055, 270, fill: ink, th: 1.6pt)
  adown(1058, 270, len: 52)
  T(965, 223, [脑啡肽酶（NEP）], size: 6.48pt)
  T(965, 255, [硫代寡肽酶（TOP）], size: 6.48pt)
  T(1082, 350, [血管紧张素（1-7）], size: 6.66pt, fill: purple, weight: "bold", style: "italic")
  T(1090, 376, [（研究尚不充分）], size: 6.3pt)

  // =====================================================
  // 肺（左中）：肺图标 + ACE
  // =====================================================
  // 气管
  L(248, 270, 248, 300, fill: rgb("#c8b0a0"), th: 6pt)
  L(236, 272, 260, 272, fill: rgb("#a89080"), th: 3pt)
  // 左右肺叶（淡粉）
  fpg(P(240, 290), P(212, 320), P(206, 360), P(230, 380), P(245, 350), P(248, 310), fill: rgb("#e0b0b0"))
  fpg(P(256, 290), P(282, 320), P(292, 360), P(268, 380), P(255, 350), P(250, 310), fill: rgb("#e0b0b0"))
  // 支气管（蓝灰分支）
  for (x1, y1, x2, y2) in ((248, 300, 228, 345), (248, 300, 250, 350), (248, 300, 272, 340), (228, 345, 216, 365), (272, 340, 282, 362)) {
    L(x1, y1, x2, y2, fill: rgb("#8aa0c0"), th: 2pt)
  }
  T(350, 330, [血管紧张素转化酶], size: 6.48pt, weight: "bold")
  T(435, 361, [（ACE）], size: 6.48pt, weight: "bold")
  // 虚线弧：肺 → ACE
  let prev2 = P(290, 372)
  for i in range(1, 15) {
    let t = i / 14
    let x = 290 + 100 * t
    let y = 372 + 30 * calc.sin(t * calc.pi) - 10 * t
    draw.line(prev2, P(x, y), stroke: (paint: ink, thickness: 1.2pt, dash: (array: (2pt, 2pt), phase: 0pt)))
    prev2 = P(x, y)
  }
  arw(380, 395, 400, 380, fill: ink, th: 1.2pt, s: 7)

  // =====================================================
  // ACE 主竖线与 ACE 抑制剂
  // =====================================================
  adown(597, 298, len: 132)
  // 蓝色 X（ACE 被抑制）
  L(570, 340, 622, 384, fill: rgb("#1a3a9a"), th: 4pt)
  L(622, 340, 570, 384, fill: rgb("#1a3a9a"), th: 4pt)
  // 渐变蓝底条 + ACE inhibitors (ACEIs)
  draw.rect(P(640, 337), P(902, 382), fill: rgb("#cfe4f4"), stroke: none)
  draw.rect(P(690, 337), P(860, 382), fill: rgb("#8ab8d8"), stroke: none)
  T(780, 358, [ACE 抑制剂（ACEIs）], size: 5.59pt, fill: rgb("#0a2a5a"), weight: "bold", style: "italic")
  // ACE 指向抑制剂条的小横线
  L(560, 356, 540, 356, fill: ink, th: 1.6pt)
  L(630, 356, 640, 356, fill: ink, th: 1.6pt)

  // =====================================================
  // Angiotensin II 与下游受体
  // =====================================================
  T(598, 450, [血管紧张素 II], size: 6.66pt, fill: purple, weight: "bold", style: "italic")
  // 到 AT1、AT2 的分支箭头
  arw(598, 462, 400, 505, fill: ink, th: 1.6pt, s: 10)
  arw(660, 462, 800, 505, fill: ink, th: 1.6pt, s: 10)
  // ACE2 分支（右）
  L(690, 458, 1058, 458, fill: ink, th: 1.6pt)
  aup(1058, 458, len: 72)
  T(1035, 470, [ACE2], size: 6.48pt)
  // Ang (1-7) → MAS 受体
  adown(1085, 392, len: 118)

  // 三个受体标签框
  let rbox(x1, x2, name) = {
    draw.rect(P(x1, 508), P(x2, 548), fill: white, stroke: (paint: purple, thickness: 1.6pt))
    T((x1 + x2) / 2, 528, name, size: 6.48pt, fill: purple)
  }
  rbox(205, 430, [I 型受体（AT#sub[1]）])
  rbox(690, 912, [II 型受体（AT#sub[2]）])
  rbox(1015, 1240, [MAS 受体])

  // =====================================================
  // AT1 下方：病理/生理反应括号与列表
  // =====================================================
  // 外括号：上横线 y 556（45..600），斜边下收，再竖边
  L(45, 540, 45, 556, fill: purple, th: 1.4pt)
  L(45, 556, 600, 556, fill: purple, th: 1.4pt)
  L(600, 540, 600, 556, fill: purple, th: 1.4pt)
  L(45, 556, 60, 600, fill: purple, th: 1.4pt)
  L(600, 556, 585, 600, fill: purple, th: 1.4pt)
  L(60, 600, 60, 900, fill: purple, th: 1.4pt)
  L(585, 600, 585, 900, fill: purple, th: 1.4pt)
  // 列标题
  T(150, 583, [病理反应], size: 6.48pt, fill: purple, style: "italic", weight: "bold")
  T(480, 583, [生理反应], size: 6.48pt, fill: purple, style: "italic", weight: "bold")

  // --- 左列：病理反应（图标 + 上升箭头 + 文本） ---
  ring_icon(42, 632, 18)
  L(90, 632, 78, 632, fill: ink, th: 1.4pt)
  T(105, 632, [↑ 血管通透性], size: 6.3pt, anchor: "west")
  // 氧化应激：几个棕色小圆 + 图标
  ring_icon(42, 690, 14, fill: rgb("#e8c8a0"), rim: rgb("#b08a50"))
  for (dx, dy) in ((-18, -4), (-12, 10), (4, 14), (18, 6), (14, -10)) {
    disc(42 + dx, 690 + dy, 4, fill: rgb("#b8862a"))
  }
  L(90, 688, 78, 688, fill: ink, th: 1.4pt)
  T(105, 688, [↑ 氧化应激], size: 6.3pt, anchor: "west")
  // 高血压：粉色厚环
  ring_icon(42, 747, 18, fill: rgb("#e8a8a8"), rim: rgb("#c07a7a"))
  T(78, 747, [高血压], size: 6.3pt, style: "italic", anchor: "west")
  // 炎症：粉团
  disc(42, 788, 18, fill: rgb("#e8b0c0"))
  for i in range(8) {
    let a = i * 45deg
    disc(42 + 18 * calc.cos(a), 788 + 18 * calc.sin(a), 5, fill: rgb("#e8b0c0"))
  }
  T(105, 790, [↑ 炎症], size: 6.3pt, anchor: "west")
  // 淡紫框：粘附分子/细胞因子/信号通路
  draw.rect(P(90, 818), P(375, 896), fill: rgb("#ece4f4"), stroke: none)
  T(105, 836, [↑ 黏附介质：ICAM-1、VCAM-1], size: 5.58pt, anchor: "west")
  T(105, 859, [↑ 细胞因子：IL-6、IL-8、IL-12], size: 5.58pt, anchor: "west")
  T(105, 882, [↑ 信号通路：AP-1、NF-κB], size: 5.58pt, anchor: "west")
  // 纤维化
  disc(42, 915, 17, fill: rgb("#d8ccd8"))
  for (dx, dy) in ((-8, -4), (6, -6), (0, 6), (8, 4)) { disc(42 + dx, 915 + dy, 4, fill: rgb("#b09ab0")) }
  T(78, 917, [纤维化], size: 6.3pt, style: "italic", anchor: "west")

  // --- 右列：生理反应 ---
  ring_icon(345, 632, 18)
  L(370, 632, 383, 632, fill: ink, th: 1.4pt)
  T(392, 632, [血管收缩], size: 6.3pt, anchor: "west")
  // ADH：肾上腺/垂体小图标（灰）
  disc(345, 688, 12, fill: rgb("#c8c8c8"))
  fpg(P(338, 696), P(330, 716), P(342, 716), P(348, 700), fill: rgb("#c8c8c8"))
  fpg(P(352, 696), P(360, 716), P(348, 716), P(342, 700), fill: rgb("#d8d8d8"))
  T(392, 690, [↑ ADH 分泌], size: 6.3pt, anchor: "west")
  // 肾图标
  fpg(P(332, 730), P(345, 722), P(360, 735), P(360, 758), P(345, 770), P(332, 760), fill: rgb("#c89a8a"))
  disc(348, 746, 9, fill: rgb("#f4e4dc"))
  T(392, 745, [#"↑ H"#sub[2]#"O 与 Na"#super[+]#" 重吸收"], size: 6.3pt, anchor: "west")
  // 肾上腺图标（黄褐）
  fpg(P(332, 790), P(348, 776), P(364, 786), P(360, 802), P(340, 806), fill: rgb("#d8b06a"))
  T(392, 793, [↑ 醛固酮分泌], size: 6.3pt, anchor: "west")

  // =====================================================
  // AT2 下方：释放 NO / 血管舒张 / 抑制细胞生长（紫色括号）
  // =====================================================
  L(690, 540, 690, 556, fill: purple, th: 1.4pt)
  L(690, 556, 918, 556, fill: purple, th: 1.4pt)
  L(918, 540, 918, 556, fill: purple, th: 1.4pt)
  L(690, 556, 700, 590, fill: purple, th: 1.4pt)
  L(918, 556, 908, 590, fill: purple, th: 1.4pt)
  L(700, 590, 700, 650, fill: purple, th: 1.4pt)
  L(908, 590, 908, 650, fill: purple, th: 1.4pt)
  for (yy, s, it) in ((588, "NO 释放", true), (610, "血管舒张", true), (632, "细胞生长抑制", true)) {
    disc(712, yy, 3, fill: ink)
    T(722, yy, s, size: 6.3pt, style: "italic", anchor: "west")
  }

  // =====================================================
  // MAS 下方：抗氧化/抗炎/抗纤维化/抗癌（紫色括号）
  // =====================================================
  L(1015, 540, 1015, 556, fill: purple, th: 1.4pt)
  L(1015, 556, 1240, 556, fill: purple, th: 1.4pt)
  L(1240, 540, 1240, 556, fill: purple, th: 1.4pt)
  L(1015, 556, 1025, 590, fill: purple, th: 1.4pt)
  L(1240, 556, 1230, 590, fill: purple, th: 1.4pt)
  L(1025, 590, 1025, 672, fill: purple, th: 1.4pt)
  L(1230, 590, 1230, 672, fill: purple, th: 1.4pt)
  for (yy, s) in ((588, "抗氧化"), (610, "抗炎"), (632, "抗纤维化"), (654, "抗癌")) {
    disc(1037, yy, 3, fill: ink)
    T(1047, yy, s, size: 6.3pt, style: "italic", anchor: "west")
  }
})
