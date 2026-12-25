// =====================================================================
// 表 11.2 —— 普什特-伊库赫、伊朗西北部、埃兰与两河流域的年代对照表
// 原图：figures/tab_11.2.jpg（1206×1590）
// 说明：按原图像素坐标量取各栏分隔线与文字位置；左侧为 BC 年代刻度，
//       中灰色带表示 Pusht-i Kuh 的 Iron Age 分期；各栏用细线框出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1206
#let H = 1590
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

// 居中文字
#let ct(x, y, s, s1: 4.7pt, w: "regular") = {
  draw.content(P(x, y), text(size: s1, weight: w)[#s], anchor: "center")
}
// 多行居中文字（lines 为字符串数组，dy 为行距像素）
#let ml(x, y, lines, s1: 4.7pt, w: "regular", dy: 14) = {
  let n = lines.len()
  for (i, l) in lines.enumerate() {
    draw.content(P(x, y + (i - (n - 1) / 2.0) * dy), text(size: s1, weight: w)[#l], anchor: "center")
  }
}
// 实线线段
#let ln(x1, y1, x2, y2, th: 0.5pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 表头 ----------------
  draw.content(P(38, 55), text(size: 8.4pt)[BC], anchor: "center")
  ml(172, 58, ("Pusht-i", "Kuh"), s1: 5.6pt)
  ct(338, 50, "NW Iran", s1: 5.6pt)
  ct(338, 88, "Dyson 1989", s1: 6pt)
  ct(552, 52, "Elam", s1: 5.6pt)
  ct(850, 48, "Mesopotamia", s1: 5.6pt)
  ct(770, 82, "Assyria", s1: 5.4pt)
  ct(1058, 82, "Babylonia", s1: 5.4pt)

  // ---------------- 框线与分隔线 ----------------
  ln(0, 112, 1195, 112)             // 表头下横线
  ln(88, 18, 88, 1575)              // 左外框
  ln(88, 18, 1195, 18)              // 顶框
  ln(88, 1575, 1195, 1575)          // 底框
  ln(1195, 18, 1195, 1575)          // 右外框
  ln(252, 18, 252, 1575)            // Pusht-i Kuh / NW Iran
  ln(429, 112, 429, 1575)           // NW Iran / Elam
  ln(680, 18, 680, 1575)            // Elam / Assyria
  ln(938, 104, 938, 1575)           // Assyria / Babylonia

  // 各栏内部阶段分隔横线
  ln(88, 388, 252, 388)             // 1300（斜线起点）
  ln(88, 388, 252, 432)             // Late Bronze / Iron IA 的斜线
  ln(88, 628, 252, 628)             // Iron IA / Iron IB
  ln(88, 1270, 252, 1322)           // Iron IIB / Iron III 的斜线
  ln(252, 1420, 429, 1420)          // NW Iran 栏 Iron III 上部
  ln(252, 1285, 429, 1285)          // Has. IVA 下界
  ln(252, 1120, 429, 1120)          // Has. IVB 下界
  ln(252, 880, 429, 880)            // Has. IVC 附近
  ln(252, 430, 429, 430)            // Hasanlu V 下界
  ln(429, 885, 680, 885)            // Elam：Middle Elamite / Neo-Elamite
  ln(429, 480, 680, 480)            // Elam：Shutruk 组下界
  ln(680, 1115, 938, 1115)          // Assyria：Middle Assyrian 上部
  ln(680, 1310, 938, 1310)          // Assyria：Neo-Assyrian 与 Iron II 分界
  ln(938, 1040, 1195, 1040)         // Babylonia：Kassite 下界

  // Pusht-i Kuh 灰色分期带
  draw.rect(P(92, 115), P(248, 387), fill: rgb("#b5b5b5"), stroke: none)
  draw.rect(P(92, 390), P(248, 626), fill: rgb("#d9d9d9"), stroke: none)
  draw.rect(P(92, 630), P(248, 1275), fill: rgb("#bfbfbf"), stroke: none)
  draw.rect(P(92, 1276), P(248, 1570), fill: rgb("#b5b5b5"), stroke: none)

  // Pusht-i Kuh 分期文字
  ml(170, 235, ("Late", "Bronze", "Age"), s1: 5.6pt)
  ct(170, 510, "Iron IA", s1: 5.6pt)
  ct(170, 730, "Iron IB", s1: 5.6pt)
  ct(170, 960, "Iron IIA", s1: 5.6pt)
  ct(170, 1130, "Iron IIB", s1: 5.6pt)
  ct(170, 1420, "Iron III", s1: 5.6pt)

  // NW Iran 栏
  ct(340, 238, "Iron I", s1: 5.6pt)
  ct(340, 282, "Hasanlu V", s1: 5.0pt)
  ct(340, 400, "Has. IVC", s1: 5.0pt)
  ct(340, 525, "Iron II", s1: 5.6pt)
  ct(340, 738, "Has. IVB", s1: 5.0pt)
  ct(340, 1035, "Has. IVA", s1: 5.0pt)
  ct(340, 1330, "Has. IIIB", s1: 5.0pt)
  ct(340, 1372, "Iron III", s1: 5.6pt)

  // Elam 栏
  ml(554, 150, ("Middle Elamite", "period"), s1: 5.0pt)
  ct(554, 212, "Ige Halki 1400-1380", s1: 5.8pt)
  ct(554, 300, "Untash-Napirisha 1340-1300", s1: 5.8pt)
  ml(554, 580, ("Shutruk-Nahhunte 1190-1155", "Kutir-Nahhunte 1155-1150", "Shilhak-Inshushinak 1150-1120"), s1: 5.6pt, dy: 14)
  ml(554, 1000, ("Neo-Elamite", "period"), s1: 5.0pt)
  ct(554, 1300, "Shutruk-Nahhunte II 716-699", s1: 5.8pt)

  // Assyria 栏
  ct(770, 225, "Mittani period", s1: 5.0pt)
  ml(770, 335, ("Middle Assyrian", "period"), s1: 5.0pt)
  ct(770, 390, "Adad-Nirari I 1305-1274", s1: 5.6pt)
  ct(770, 455, "Salmanasar I 1273-1244", s1: 5.6pt)
  ct(770, 500, "Tukulti-Ninurta I 1243-1207", s1: 5.6pt)
  ct(770, 605, "Assur-Dan I 1178-1133", s1: 5.8pt)
  ct(770, 715, "Tiglat-Pileser I 1114-1076", s1: 5.8pt)
  ml(770, 930, ("Neo-Assyrian", "period"), s1: 6.3pt)
  ct(770, 975, "Assurnasipal II 883-859", s1: 5.4pt)
  ct(770, 1035, "Salmanasar III 858-824", s1: 5.4pt)
  ct(770, 1135, "Adad-Nirari III 810-783", s1: 5.4pt)
  ct(770, 1235, "Tiglath-Pileser III 744-727", s1: 5.4pt)
  ct(770, 1270, "Sargon II 721-705", s1: 5.4pt)
  ct(770, 1305, "Sennacherib 704-681", s1: 5.4pt)
  ct(770, 1335, "Esarhaddon 680-669", s1: 5.4pt)
  ct(770, 1380, "Assurbanipal 668-627", s1: 5.4pt)

  // Babylonia 栏
  ct(1065, 225, "Kassite period", s1: 5.0pt)
  ct(1065, 330, "Burnaburiash I 1359-1333", s1: 5.2pt)
  ct(1065, 375, "Kurigalzu II 1332-1308", s1: 5.2pt)
  ct(1065, 455, "Kudur-Ellil 1254-1246", s1: 5.2pt)
  ct(1065, 490, "Shagarakti-Shuriash 1245-1233", s1: 4.8pt)
  ct(1065, 520, "Kastiliash IV 1232-1225", s1: 5.0pt)
  ct(1065, 595, "Enlil-nadin-ahhe 1156-1154", s1: 5.0pt)
  ml(1065, 680, ("2nd Isin dynasty",), s1: 4.8pt)
  ct(1065, 745, "Nebuchadnezzar I 1125-1104", s1: 5.0pt)
  ct(1065, 775, "Marduk-nadian-ahhe 1099-1082", s1: 4.7pt)
  ct(1065, 970, "Nabu-Mukin-apli", s1: 5.8pt)
  ml(1065, 1160, ("Neo-Babylonian", "period"), s1: 5.0pt)
  ct(1065, 1470, "Neo-Babylonian", s1: 4.8pt)
  ct(1065, 1508, "dynasty", s1: 4.8pt)

  // ---------------- 左侧年代刻度 ----------------
  // 原图为手绘非等距时间轴，按原图测得位置逐项标注
  draw.content(P(18, 200), text(size: 6.2pt)[1400], anchor: "east")
  draw.content(P(18, 372), text(size: 6.2pt)[1300], anchor: "east")
  draw.content(P(18, 538), text(size: 6.2pt)[1200], anchor: "east")
  draw.content(P(18, 705), text(size: 6.2pt)[1100], anchor: "east")
  draw.content(P(18, 935), text(size: 6.2pt)[900], anchor: "east")
  draw.content(P(18, 1105), text(size: 6.2pt)[800], anchor: "east")
  draw.content(P(18, 1290), text(size: 6.2pt)[700], anchor: "east")
  draw.content(P(18, 1500), text(size: 6.2pt)[600], anchor: "east")
})