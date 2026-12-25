// =====================================================================
// 图 6.22 —— MYN 遗址出土陶片组合与代表性陶器
// 原图：figures/fig_6.22.jpg（579×758）
// 说明：上半为两栏陶片线图（多种黑绘纹样：横带、锯齿、网格、圆点、折线），
//       栏下标注 MYN.2018 / TR.4；下半为四件完整陶器线图与照片（灰阶示意），
//       含高足杯、人面纹高足碗、三角纹杯与碗底墨书 H017；
//       底部标注 MYN.2019 / TR.4 / RN:4017 及黑白比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 579
#let H = 758
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#131313")
#let ln = (paint: ink, thickness: 0.7pt)
#let ln2 = (paint: ink, thickness: 0.45pt)

// 陶片小图：给定矩形，按图案编号画不同纹样（1 横带 2 锯齿 3 网格 4 点列 5 折线 6 竖条纹）
#let sherd(x, y, w, h, pat) = {
  // 残片外形（略不规则四边形）
  draw.line(P(x, y + 2), P(x + w, y), P(x + w - 2, y + h), P(x + 3, y + h - 1), close: true,
    fill: white, stroke: ln2)
  if pat == 1 {
    draw.rect(P(x + 4, y + h * 0.35), P(x + w - 5, y + h * 0.7), fill: ink, stroke: none)
  } else if pat == 2 {
    for k in range(3) {
      let xx = x + 5 + k * (w - 10) / 2.4
      draw.line(P(xx, y + h * 0.75), P(xx + (w - 10) / 5, y + h * 0.35), P(xx + (w - 10) / 2.4, y + h * 0.75),
        stroke: (paint: ink, thickness: 1pt))
    }
  } else if pat == 3 {
    for k in range(3) {
      draw.line(P(x + 4 + k * 7, y + 4), P(x + 4 + k * 7 - 4, y + h - 4), stroke: ln2)
      draw.line(P(x + w - 4 - k * 7, y + 4), P(x + w - 4 - k * 7 + 4, y + h - 4), stroke: ln2)
    }
  } else if pat == 4 {
    for k in range(4) { draw.circle(P(x + 8 + k * (w - 16) / 3, y + h / 2), radius: 2.2 * u, fill: ink, stroke: none) }
  } else if pat == 5 {
    draw.line(P(x + 4, y + h * 0.7), P(x + w * 0.35, y + h * 0.3), P(x + w * 0.6, y + h * 0.7),
      P(x + w - 4, y + h * 0.3), stroke: (paint: ink, thickness: 1pt))
  } else {
    for k in range(4) { draw.line(P(x + 5 + k * (w - 10) / 3, y + 4), P(x + 5 + k * (w - 10) / 3, y + h * 0.6), stroke: ln2) }
  }
}

// 陶片带（含弧形口沿线）
#let sherdband(x, y, w, pat) = {
  let h = 42
  draw.line(P(x, y + 6), P(x + w * 0.5, y), P(x + w, y + 8), stroke: ln2)
  draw.line(P(x + 4, y + 10), P(x + w - 4, y + 10), stroke: ln2)
  sherd(x + 6, y + 12, w - 12, h - 14, pat)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上半：两栏陶片线图 =================
  let pats = (1, 2, 3, 4, 5, 6, 2, 1, 4, 3, 6, 5)
  let idx = 0
  for col in (0, 1) {
    let x0 = if col == 0 { 8 } else { 290 }
    for r in range(8) {
      let y = 6 + r * 42
      for c in range(4) {
        let x = x0 + c * 68
        let pat = pats.at(calc.rem(idx + r * 3 + c * 5, pats.len()))
        if calc.rem(r + c, 3) == 0 {
          sherdband(x, y, 62, pat)
        } else {
          sherd(x, y, 62, 36, pat)
        }
        idx += 1
      }
    }
  }
  // 残留弧线（器底/口沿剖面）
  draw.line(P(200, 18), P(214, 60), P(210, 120), P(190, 180), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(470, 10), P(486, 90), P(480, 170), P(456, 230), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(548, 60), P(560, 140), P(554, 210), P(540, 300), stroke: (paint: ink, thickness: 1.2pt))

  // 栏下标注
  draw.rect(P(240, 352), P(246, 358), fill: ink, stroke: none)
  draw.content(P(250, 355), text(size: 6pt)[MYN.2018], anchor: "west")
  draw.rect(P(420, 352), P(426, 358), fill: ink, stroke: none)
  draw.content(P(430, 355), text(size: 6pt)[MYN.2018], anchor: "west")
  draw.content(P(250, 366), text(size: 5.6pt)[TR.4], anchor: "west")
  draw.content(P(430, 366), text(size: 5.6pt)[TR.4], anchor: "west")

  // ================= 下半：陶器线图与照片 =================
  // 左上：高足杯（黑绘兽纹带）
  let g1 = ((34, 382), (176, 380), (180, 400), (160, 420), (150, 440), (144, 500),
    (150, 526), (176, 530), (176, 544), (128, 548), (98, 544), (96, 532), (112, 520),
    (120, 490), (124, 440), (112, 420), (96, 410), (92, 398), (110, 384))
  draw.line(..g1.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  draw.rect(P(98, 396), P(172, 424), fill: ink, stroke: none)
  draw.line(P(102, 400), P(166, 400), stroke: (paint: white, thickness: 1pt))
  draw.line(P(102, 420), P(166, 420), stroke: (paint: white, thickness: 1pt))
  // 兽形（黑底白线）
  draw.line(P(116, 410), P(130, 402), P(146, 408), P(154, 414), P(140, 416), P(128, 414),
    close: true, fill: white, stroke: none)
  draw.line(P(126, 414), P(124, 420), stroke: (paint: rgb("#ffffff"), thickness: 1.4pt))
  draw.line(P(140, 414), P(142, 420), stroke: rgb("#ffffff"), thickness: 1.4pt)
  // 竖条纹区
  for k in range(5) { draw.line(P(102 + k * 4, 398), P(102 + k * 4, 424), stroke: rgb("#ffffff"), thickness: 0.8pt) }
  // 高足
  draw.line(P(134, 456), P(134, 520), stroke: ln2)
  draw.line(P(110, 386), P(176, 384), stroke: ln)

  // 左下：人面纹高足碗
  let g2 = ((18, 598), (170, 596), (176, 618), (158, 638), (148, 662), (146, 694),
    (166, 702), (166, 718), (120, 722), (86, 718), (86, 704), (108, 696), (112, 660),
    (108, 640), (84, 622), (78, 604), (98, 600))
  draw.line(..g2.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  // 黑口沿带
  draw.rect(P(82, 598), P(172, 618), fill: ink, stroke: none)
  // 两"人面"眼纹（白底黑线椭圆 + 圆眼 + 鼻梁）
  for ex in (112, 148) {
    draw.circle(P(ex, 634), radius: 12 * u, fill: white, stroke: (paint: ink, thickness: 1.4pt))
    draw.circle(P(ex, 634), radius: 5 * u, fill: white, stroke: ln)
    draw.line(P(ex, 618), P(ex, 628), stroke: ln)
  }
  draw.line(P(130, 622), P(130, 650), stroke: (paint: ink, thickness: 2pt))
  draw.line(P(84, 618), P(170, 616), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(92, 650), P(166, 648), stroke: ln)
  // 高足黑块
  draw.line(P(112, 660), P(146, 660), stroke: ln2)
  for k in range(4) { draw.line(P(110 + k * 8, 700), P(110 + k * 8, 716), stroke: ink, paint: ink, thickness: 2.4pt) }

  // 中上：乳白色碗残片（照片示意）
  let bowlph = ((210, 398), (260, 386), (320, 388), (372, 404), (386, 432), (370, 468),
    (330, 492), (300, 490), (288, 520), (250, 512), (236, 480), (222, 440))
  draw.line(..bowlph.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e8e2d0"), stroke: rgb("#8a8474"))
  // 黑口沿弧带
  draw.line(P(212, 400), P(256, 388), P(318, 390), P(370, 404), P(386, 430),
    stroke: (paint: rgb("#2a2a2a"), thickness: 4pt))
  // 内壁阴影与裂线
  draw.line(P(240, 440), P(262, 470), P(290, 492), stroke: rgb("#bcb49c"))
  draw.line(P(252, 406), P(258, 470), stroke: rgb("#9a9484"))
  draw.line(P(326, 400), P(310, 480), stroke: rgb("#9a9484"))
  draw.line(P(282, 402), P(290, 446), stroke: rgb("#9a9484"))
  draw.line(P(300, 412), P(320, 440), P(312, 466), stroke: rgb("#b0a88c"))

  // 右上：米黄锥形杯（照片示意）
  let cup2 = ((396, 396), (470, 392), (540, 396), (544, 420), (512, 492), (488, 520),
    (462, 526), (440, 518), (424, 470), (406, 424))
  draw.line(..cup2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e3d2b2"), stroke: rgb("#8f7a54"))
  draw.line(P(396, 396), P(470, 392), P(540, 396), stroke: (paint: rgb("#6b5a3c"), thickness: 1.6pt))
  draw.line(P(412, 400), P(470, 396), P(536, 400), stroke: rgb("#c7b48a"))
  // 足
  draw.line(P(448, 520), P(446, 538), P(470, 546), P(500, 538), P(494, 520), stroke: rgb("#8f7a54"))
  draw.line(P(448, 538), P(470, 546), P(498, 538), stroke: rgb("#6b5a3c"), thickness: 2pt)
  // 裂纹
  draw.line(P(470, 398), P(466, 470), stroke: rgb("#a08a60"))
  draw.line(P(510, 402), P(490, 470), stroke: rgb("#a08a60"))

  // 中下：黑三角纹彩陶罐（照片示意）
  let jar2 = ((204, 568), (264, 560), (330, 560), (386, 568), (392, 588), (380, 630),
    (360, 676), (340, 700), (318, 704), (300, 700), (282, 704), (262, 696), (228, 660),
    (210, 610))
  draw.line(..jar2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e6d9bd"), stroke: rgb("#8f7a54"))
  // 上下黑带
  draw.line(P(206, 574), P(264, 568), P(330, 568), P(388, 574), stroke: (paint: rgb("#1f1c18"), thickness: 6pt))
  draw.line(P(214, 618), P(262, 626), P(330, 626), P(386, 616), stroke: (paint: rgb("#1f1c18"), thickness: 5pt))
  draw.line(P(230, 682), P(270, 694), P(310, 696), P(350, 690), P(378, 664), stroke: (paint: rgb("#1f1c18"), thickness: 4pt))
  // 三角纹带（黑黄相间）
  for k in range(9) {
    let tx = 214 + k * 20
    let ty = 590
    if calc.even(k) {
      draw.line(P(tx, ty + 24), P(tx + 10, ty), P(tx + 20, ty + 24), close: true, fill: rgb("#1f1c18"), stroke: none)
    } else {
      draw.line(P(tx, ty), P(tx + 10, ty + 24), P(tx + 20, ty), close: true, fill: rgb("#1f1c18"), stroke: none)
    }
  }
  draw.line(P(240, 566), P(210, 620), stroke: rgb("#a08a60"))
  draw.line(P(336, 566), P(376, 620), stroke: rgb("#a08a60"))
  // 足
  draw.line(P(284, 700), P(286, 722), P(302, 732), P(322, 722), P(320, 700), stroke: rgb("#8f7a54"))

  // 右下：碗底内壁，墨书 H017（照片示意）
  draw.circle(P(478, 668), radius: 76 * u, fill: rgb("#e2dcc8"), stroke: rgb("#8a8474"))
  draw.circle(P(478, 668), radius: 68 * u, fill: rgb("#c9c0a4"), stroke: none)
  draw.circle(P(478, 668), radius: 26 * u, fill: rgb("#7e7664"), stroke: none)
  draw.line(P(420, 628), P(478, 668), stroke: rgb("#9a927e"))
  draw.line(P(478, 668), P(534, 716), stroke: rgb("#9a927e"))
  draw.content(P(470, 652), text(size: 8pt, rotate(-70deg, reflow: true)[H017]), anchor: "center")

  // 文字 RN 信息与比例尺
  draw.content(P(234, 706), text(size: 7pt)[MYN.2019], anchor: "west")
  draw.content(P(234, 720), text(size: 7pt)[TR.4], anchor: "west")
  draw.content(P(234, 734), text(size: 7pt)[RN:4017], anchor: "west")
  let sx0 = 350
  let sy = 742
  for k in range(8) {
    draw.rect(P(sx0 + k * 11, sy), P(sx0 + (k + 1) * 11, sy + 8),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.4pt))
  }
})
