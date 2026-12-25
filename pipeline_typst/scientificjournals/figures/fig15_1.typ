// 图 15.1：1989 年为《汇刊》A 辑提出的审稿流程图（含布鲁斯·戈特利与弗兰克·史密斯的手写批注）。
// 重绘：印刷流程图（打字机体）+ 红/蓝手写批注（手写体用 Brush Script MT / Lucida Handwriting 近似）。
// 坐标沿用原图像素（1418 × 1431，左上原点、y 向下）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let H = W * 1431 / 1418
#let u = W / 1418
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

#let ink = rgb("#28261f")
#let paper = rgb("#efede5")
#let red = rgb("#ad3a34")
#let blue = rgb("#2b3f9d")
#let type = ("Courier New", "Noto Sans SC")
#let hand = ("Brush Script MT", "Lucida Handwriting", "Times New Roman")

// 箭头
#let arrow(a, b, col: ink, th: 1.1pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: col, thickness: th), mark: (end: "stealth", scale: 0.62, fill: col))

// 双线圆角框
#let dbox(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 8 * u * 1cm, fill: paper, stroke: (paint: ink, thickness: 1.2pt))
  draw.rect(P(x0 + 5, y0 + 5), P(x1 - 5, y1 - 5), radius: 6 * u * 1cm, stroke: (paint: ink, thickness: 1.2pt))
}

// 印刷体文字
#let lab(x, y, s, size: 11pt, col: ink, weight: "bold") = draw.content(P(x, y), text(font: type, size: size, fill: col, weight: weight)[#s], anchor: "center")
// 手写体文字
#let hw(x, y, s, size: 15pt, col: red) = draw.content(P(x, y), text(font: hand, size: size * 0.78, fill: col)[#s], anchor: "center")
// 圆圈 / 椭圆
#let circle(x, y, rx, ry, col: red, th: 1.1pt) = draw.circle(P(x, y), radius: (rx * u * 1cm, ry * u * 1cm), stroke: (paint: col, thickness: th), fill: none)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#context canvas({
  // 纸底 + 扫描黑边
  draw.rect(P(0, 0), P(1418, 1431), fill: rgb("#0f0e0c"), stroke: none)
  draw.rect(P(14, 12), P(1398, 1408), fill: paper, stroke: none)
  // 左上打孔
  draw.circle(P(100, 130), radius: 25 * u * 1cm, fill: rgb("#100f0d"), stroke: none)

  // ---------- 印刷标题 ----------
  draw.content(P(712, 122), text(font: ("Courier New", "Noto Sans SC"), size: 18pt, weight: "bold", fill: ink)[英国皇家学会], anchor: "north")
  draw.content(P(706, 198), text(font: type, size: 9.2pt, weight: "bold", fill: ink)[拟议审稿流程], anchor: "north")
  draw.content(P(716, 228), text(font: ("Times New Roman", "Noto Sans SC"), size: 9.6pt, weight: "bold", style: "italic", fill: ink)[《学报 A》], anchor: "north")

  // ---------- 顶部三个 Author ----------
  lab(368, 322, [作者])
  lab(700, 322, [作者])
  lab(1027, 322, [作者])
  // 中列 Author → FRS → 编辑部
  arrow((700, 340), (700, 386))
  lab(700, 405, [FRS])
  arrow((700, 428), (700, 508))
  // 右列 Author → Ed. Bd member → 编辑部
  arrow((1027, 342), (1027, 382))
  lab(1030, 402, [编委会])
  lab(1012, 432, [成员])
  arrow((990, 448), (832, 508))
  // 左列 Author → 编辑部（斜线）
  arrow((378, 342), (628, 508))

  // ---------- 上方“RS editorial dept” ----------
  dbox(559, 512, 876, 578)
  lab(716, 545, [皇家学会编辑部], size: 8.2pt)

  // 编辑部 → Editor / Ed. Bd member
  arrow((662, 580), (566, 636))
  arrow((770, 580), (846, 638))
  lab(537, 654, [编辑])
  lab(855, 660, [编委会])
  lab(855, 690, [成员])

  // Editor / Ed. Bd → Referees
  arrow((556, 672), (668, 728))
  arrow((852, 700), (754, 728))
  lab(707, 738, [审稿人])

  // Referees → 下方编辑部 / Ed. Bd member
  arrow((707, 756), (707, 850))
  arrow((742, 756), (838, 786))
  lab(835, 800, [编委会])
  lab(822, 828, [成员])
  arrow((812, 842), (742, 884))

  // ---------- 下方“RS editorial dept” ----------
  dbox(559, 956, 876, 1019)
  lab(716, 986, [皇家学会编辑部], size: 8.2pt)

  // → Editor → decision
  arrow((716, 1021), (716, 1048))
  lab(716, 1068, [编辑])
  arrow((716, 1092), (716, 1136))
  lab(716, 1172, [决定])

  // ---------- 红色手写批注 ----------
  hw(1235, 82, [→ F.T.S.], size: 15pt)
  // 圈 A / 圈 B 与红圈
  circle(365, 250, 24, 24)
  draw.content(P(365, 250), text(font: hand, size: 10pt, fill: red)[A], anchor: "center")
  circle(1065, 250, 24, 24)
  draw.content(P(1065, 250), text(font: hand, size: 10pt, fill: red)[B], anchor: "center")
  circle(357, 357, 99, 66)
  circle(995, 400, 134, 113)
  // 左侧红字
  hw(138, 392, [弗兰克：我], size: 14pt)
  hw(130, 450, [希望这些], size: 14pt)
  hw(128, 510, [路径可行], size: 14pt)
  hw(110, 572, [（尤其], size: 14pt)
  circle(212, 570, 17, 17)
  draw.content(P(212, 570), text(font: hand, size: 10pt, fill: red)[B], anchor: "center")
  hw(250, 572, [对], size: 14pt)
  hw(125, 634, [海外作者，], size: 14pt)
  hw(88, 696, [并], size: 14pt)
  circle(140, 690, 17, 17)
  draw.content(P(140, 690), text(font: hand, size: 10pt, fill: red)[A], anchor: "center")
  hw(235, 696, [与其他], size: 14pt)
  hw(168, 758, [期刊一致？], size: 14pt)
  hw(190, 816, [——好，其余呢？], size: 14pt)
  hw(352, 782, [布鲁斯], size: 14pt)
  draw.line(P(300, 800), P(388, 800), stroke: (paint: red, thickness: 1.0pt))
  hw(385, 830, [24/1], size: 13pt)

  // ---------- 蓝色手写批注 ----------
  arrow((200, 690), (185, 822), col: blue, th: 1.3pt)
  arrow((432, 790), (396, 822), col: blue, th: 1.3pt)
  hw(140, 862, [好。], size: 20pt, col: blue)
  draw.line(P(100, 890), P(215, 890), stroke: (paint: blue, thickness: 1.2pt))
  hw(325, 862, [好。], size: 20pt, col: blue)
  draw.line(P(280, 890), P(388, 890), stroke: (paint: blue, thickness: 1.2pt))
  hw(240, 926, [可以。], size: 18pt, col: blue)
  hw(205, 1012, [谢谢，弗兰克。（89/1/26）], size: 18pt, col: blue)
  draw.line(P(60, 1038), P(250, 1038), stroke: (paint: blue, thickness: 1.2pt))
})
