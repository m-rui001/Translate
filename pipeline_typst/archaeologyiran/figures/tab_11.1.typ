// =====================================================================
// 表 11.1 —— 伊朗中央高原青铜时代晚期与铁器时代的对比年表
// 原图：figures/tab_11.1.jpg（1890×1201）
// 说明：左列为 Period 与 BC 年代刻度，右侧 N/NW/NE/C/S 五栏以虚线双向
//       箭头标示各遗址/分期的起止范围；年代轴按原图比例（y 向下）换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1890
#let H = 1201
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.6pt, lang: "zh", region: "cn")

// 年代 → 像素 y（500 BC 位于 y=210，每百年约 82 px）
#let Y(bc) = 210 + (bc - 500) * 0.82

// 居中文字
#let ct(x, y, s, s1: 4.3pt, w: "regular") = {
  draw.content(P(x, y), text(size: s1, weight: w)[#s], anchor: "center")
}
// 多行居中文字
#let ml(x, y, lines, s1: 4.3pt, w: "regular", dy: 19) = {
  let n = lines.len()
  for (i, l) in lines.enumerate() {
    draw.content(P(x, y + (i - (n - 1) / 2.0) * dy), text(size: s1, weight: w)[#l], anchor: "center")
  }
}
// 竖向虚线双向箭头（两个小箭头翼 + 虚线），自 y1（上，较小年代）到 y2（下）
#let arrow_v(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2), stroke: (paint: black, thickness: 0.45pt, dash: (1.2pt, 2pt)))
  // 上下箭头翼（y 向下坐标系）
  draw.line(P(x - 4, y1 + 9), P(x, y1), stroke: (paint: black, thickness: 0.5pt))
  draw.line(P(x + 4, y1 + 9), P(x, y1), stroke: (paint: black, thickness: 0.5pt))
  draw.line(P(x - 4, y2 - 9), P(x, y2), stroke: (paint: black, thickness: 0.5pt))
  draw.line(P(x + 4, y2 - 9), P(x, y2), stroke: (paint: black, thickness: 0.5pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题与表头 ----------------
  draw.content(P(22, 40), text(size: 5.0pt, style: "italic")[Table 11.1  Comparative chronology of the Late Bronze Age and Iron Age of the central plateau of Iran (after Fahimi 2019: Figure 5)], anchor: "west")
  draw.line(P(22, 66), P(1868, 66), stroke: (paint: black, thickness: 0.7pt))
  draw.content(P(22, 100), text(size: 4.8pt, style: "italic")[Region  Central Iranian Plateau], anchor: "west")
  draw.line(P(22, 122), P(1868, 122), stroke: (paint: black, thickness: 0.5pt))

  // 表头：Period / BC / N / NW / NE / C / S
  draw.content(P(22, 150), text(size: 4.8pt, style: "italic")[Period], anchor: "west")
  draw.content(P(190, 150), text(size: 4.8pt)[BC], anchor: "center")
  for (x, lab) in ((280, "N"), (455, "NW"), (790, "NE"), (1090, "C"), (1580, "S")) {
    draw.content(P(x, 150), text(size: 4.8pt, style: "italic")[#lab], anchor: "center")
  }
  draw.line(P(22, 168), P(1868, 168), stroke: (paint: black, thickness: 0.5pt))

  // ---------------- 左侧 Period 文字 ----------------
  ml(55, 245, ("Late Iron", "Age (III)"), s1: 4.7pt)
  ml(55, 430, ("Middle Iron", "Age (II)"), s1: 4.7pt)
  ml(55, 660, ("Early Iron", "Age (I)"), s1: 4.7pt)
  ml(55, 935, ("Late Bronze", "Age"), s1: 4.7pt)

  // ---------------- BC 刻度（500–1500，每 100） ----------------
  for bc in range(500, 1501, step: 100) {
    draw.content(P(190, Y(bc) - 2), text(size: 4.8pt)[#bc], anchor: "center")
  }

  // ---------------- N 栏 ----------------
  arrow_v(268, Y(1100), Y(1235))
  ct(320, Y(1115), "Qeytariyeh", s1: 4.3pt)
  ct(320, Y(1150), "Kahrizak", s1: 4.3pt)
  ct(320, Y(1205), "Ma'murin", s1: 4.3pt)
  ct(320, Y(1245), "Pardis", s1: 4.3pt)
  arrow_v(268, Y(1400), Y(1465))
  ct(320, Y(1410), "Pishva", s1: 4.3pt)

  // ---------------- NW 栏 ----------------
  arrow_v(430, Y(700), Y(990))
  ct(510, Y(805), "Tepe Ozbaki", s1: 4.3pt)
  ct(510, Y(865), "Qabrestan", s1: 4.3pt)
  arrow_v(430, Y(1100), Y(1250))
  ml(510, Y(1120), ("Khorvin", "Geyran Tepe"), s1: 4.3pt, dy: 19)
  ct(510, Y(1205), "Maral Tepe", s1: 4.3pt)
  ml(510, Y(1270), ("Dushan", "Tepe"), s1: 4.3pt, dy: 19)

  // ---------------- NE 栏 ----------------
  arrow_v(632, Y(700), Y(775))
  ml(700, Y(740), ("Sagzabad", "X"), s1: 4.3pt, dy: 18)
  arrow_v(632, Y(800), Y(880))
  ml(700, Y(855), ("Sagzabad", "VIII"), s1: 4.3pt, dy: 18)
  arrow_v(632, Y(900), Y(1000))
  arrow_v(632, Y(1090), Y(1290))
  ml(700, Y(1055), ("Sagzabad", "VII"), s1: 4.3pt, dy: 18)
  ml(700, Y(1135), ("Sagzabad", "VI"), s1: 4.3pt, dy: 18)
  arrow_v(788, Y(1100), Y(1205))
  ml(845, Y(1115), ("Shahrud", "Gandan-e"), s1: 4.1pt, dy: 18)
  ct(845, Y(1200), "Kharand", s1: 4.1pt)
  ml(700, Y(1315), ("Sagzabad", "V"), s1: 4.3pt, dy: 18)
  ml(700, Y(1410), ("Sagzabad", "IV"), s1: 4.3pt, dy: 18)

  // ---------------- C 栏 ----------------
  arrow_v(1020, Y(620), Y(710))
  arrow_v(1010, Y(720), Y(830))
  ct(1075, Y(765), "Shamshirgah", s1: 4.3pt)
  ct(1080, Y(625), "Zarboq", s1: 4.3pt)
  ct(1080, Y(690), "Wasun", s1: 4.3pt)
  arrow_v(1020, Y(845), Y(950))
  ct(1080, Y(850), "Sialk B", s1: 4.3pt)
  ct(1080, Y(935), "Sarm", s1: 4.3pt)
  arrow_v(1020, Y(1035), Y(1135))
  ml(1080, Y(1055), ("Hesar", "(V?)"), s1: 4.3pt, dy: 18)
  arrow_v(1080, Y(1100), Y(1210))
  ct(1140, Y(1140), "Sialk V", s1: 4.3pt)
  arrow_v(1020, Y(1245), Y(1360))
  ml(1080, Y(1280), ("Hesar", "(IV?)"), s1: 4.3pt, dy: 18)
  arrow_v(950, Y(1000), Y(1495))
  ml(1020, Y(1470), ("Hesar", "(IIIC)"), s1: 4.3pt, dy: 18)

  // ---------------- S 栏 ----------------
  arrow_v(1160, Y(500), Y(1495))
  ct(1240, Y(505), "Sialk VII", s1: 4.3pt)
  ct(1240, Y(865), "Sialk VI", s1: 4.3pt)
  ml(1240, Y(945), ("Qoli Darvish", "(A1)"), s1: 4.3pt, dy: 18)
  ct(1240, Y(1155), "Sialk V", s1: 4.3pt)
  ml(1240, Y(1210), ("Qoli Darvish", "(A2)"), s1: 4.3pt, dy: 18)
  ml(1240, Y(1325), ("Qoli Darvish", "(A3a)"), s1: 4.3pt, dy: 18)
  ct(1240, Y(1410), "Sialk IV", s1: 4.3pt)
  ml(1240, Y(1490), ("Qoli Darvish", "(A3b)"), s1: 4.3pt, dy: 18)
  arrow_v(1320, Y(645), Y(730))
  ct(1380, Y(670), "Gurtan", s1: 4.3pt)
  arrow_v(1320, Y(1105), Y(1215))
  ct(1380, Y(1180), "Milajerd", s1: 4.3pt)
  arrow_v(1440, Y(500), Y(1495))
  ct(1535, Y(505), "Veshnov eh", s1: 4.3pt)

  // 底部横线
  draw.line(P(22, 1075), P(1868, 1075), stroke: (paint: black, thickness: 0.8pt))
})