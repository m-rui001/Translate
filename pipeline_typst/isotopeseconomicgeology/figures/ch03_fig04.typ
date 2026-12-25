// 图 3.4 初始 230Th 不平衡引起的 206Pb/238U 与 207Pb/206Pb 年龄偏差
#import "iso_lib.typ": *
#set page(width: 12cm, height: 12cm * 2200 / 891, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 891
#let H = 2200
#let u = 12cm / W

// 对数年龄坐标轴绘制（像素坐标由给定范围标定）
#let ycurve(pts) = { for i in range(pts.len()-1) { ln(u, pts.at(i).at(0), pts.at(i).at(1), pts.at(i+1).at(0), pts.at(i+1).at(1), c: black, w: 1.2pt) } }

#context canvas({
  bg(u, W, H)
  // 三个面板
  let panels = ((60, 120, 780, 520, [A], [excess $""^(206)"Pb"$/$""^(238)"U"$ date], [金红石], [磷灰石], [锆石 / 斜锆石], [榍石], [钙钛矿], [独居石]),
                (60, 730, 780, 530, [B], [excess $""^(207)"Pb"$/$""^(206)"Pb"$ date], [], [], [], [], [], []),
                (60, 1370, 780, 560, [C], [excess $""^(207)"Pb"$/$""^(235)"U"$ date], [金红石], [锆石], [], [], [], []))
  for (x, y, w, h, lab, yl, t1, t2, t3, t4, t5, t6) in panels {
    frame(u, x, y, w, h, sw: 1pt)
    txt(u, x + 18, y + 24, lab, size: 15pt, weight: "bold")
    txt(u, x - 42, y + h/2, yl, size: 8pt, rot: -90deg)
    // 0.1, 1, 10 对数刻度（各面板同比例）
    for (v, xx) in (("0.1", x + 62), ("1", x + 330), ("10", x + 600)) {
      ln(u, xx, y + h, xx, y + h - 10, w: 0.8pt)
      txt(u, xx, y + h + 16, v, size: 8pt)
      ln(u, xx, y, xx, y + h, c: rgb("#bbbbbb"), w: 0.5pt, dash: "dotted")
    }
    // 纵轴刻度（对数）
    for i in range(9) {
      let yy = y + 40 + i * (h - 60) / 8
      ln(u, x, yy, x + 10, yy, w: 0.6pt)
      ln(u, x, yy, x + w, yy, c: rgb("#cccccc"), w: 0.4pt, dash: "dotted")
    }
  }
  // 面板 A：单条 S 形曲线（Th/U 比）
  ycurve(((122, 600), (200, 580), (300, 560), (318, 530), (322, 480), (330, 430), (345, 370), (380, 310), (435, 245), (520, 190), (650, 145), (780, 112)))
  txt(u, 142, 590, [最小 −109.1 ka], size: 8pt, anchor: "west")
  // 矿物顶部标注
  txt(u, 60, 60, [金红石], size: 9pt); ln(u, 20, 78, 160, 78, w: 2pt)
  txt(u, 500, 24, [磷灰石], size: 9pt); ln(u, 360, 38, 470, 38, w: 2pt)
  txt(u, 670, 18, [钙钛矿], size: 9pt); ln(u, 560, 30, 740, 30, w: 2pt)
  txt(u, 125, 80, [锆石 / 斜锆石], size: 9pt); ln(u, 60, 92, 310, 92, w: 2pt)
  txt(u, 400, 82, [榍石], size: 9pt); ln(u, 340, 94, 500, 94, w: 2pt)
  txt(u, 565, 80, [独居石], size: 9pt); ln(u, 530, 92, 720, 92, w: 2pt)
  // 面板 B：多条曲线（0.5–4 Ga）
  for (i, age) in (0.5, 1, 1.5, 2, 2.5, 3, 3.5, 4).enumerate() {
    let off = i * 12
    let pts = ((120, 790 + off*1.5), (220, 800 + off*2), (300, 815 + off*1.8), (325, 850 + off), (335, 900 + off*0.8),
      (345, 960 + off*1.5), (365, 1010 + off*2.5), (420, 1040 + off*3.2), (520, 1070 + off*3.8), (650, 1095 + off*4.2), (780, 1115 + off*4.5))
    ycurve(pts)
    txt(u, 380 + i * 12, 800 + i * 28, [#age Ga], size: 7pt, anchor: "west")
  }
  txt(u, 560, 1130, [0.5 Ga], size: 7pt)
  txt(u, 585, 1152, [4 Ga], size: 7pt)
  // 面板 C
  ycurve(((122, 1905), (220, 1870), (300, 1835), (322, 1780), (332, 1710), (345, 1630), (370, 1560), (420, 1500), (520, 1450), (650, 1410), (780, 1380)))
  txt(u, 142, 1870, [最小 −47.3 ka], size: 8pt, anchor: "west")
  txt(u, 60, 1340, [金红石], size: 9pt); ln(u, 20, 1358, 160, 1358, w: 2pt)
  txt(u, 360, 1340, [锆石], size: 9pt); ln(u, 300, 1358, 500, 1358, w: 2pt)
  // 底部横轴标签
  txt(u, 450, 640, [(Th/U)_("mineral") / (Th/U)_("liquid")], size: 10pt)
  txt(u, 450, 1290, [(Th/U)_("mineral") / (Th/U)_("liquid")], size: 10pt)
  txt(u, 450, 1970, [(Pa/U)_("mineral") / (Pa/U)_("liquid")], size: 10pt)
})
