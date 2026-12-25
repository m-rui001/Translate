// =====================================================================
// 图 12.23  G4 束流线外壳（透视示意）：束流从左下角到右上角
//            上游前四个四极 Q21–Q24，Q21 位于左下屏蔽墙旁
// 原图：fig_12_22.png（591×975 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(591, 975, wcm: 10.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 591, 975, fill: white, stroke: none)
  // 房间透视墙（灰）
  pl(((40, 120), (520, 180), (540, 930), (30, 900)), fill: rgb("#e8e8e8"), stroke: st(rgb("#999999"), 1pt), close: true)
  // 地平面网格
  for i in range(0, 9) {
    ln((70 + i * 55, 520), (40 + i * 60, 930), stroke: st(rgb("#cccccc"), 0.5pt))
  }
  for j in range(0, 6) {
    ln((50 + j * 12, 560 + j * 62), (530 - j * 12, 540 + j * 62), stroke: st(rgb("#cccccc"), 0.5pt))
  }
  // 屏蔽墙（左侧）
  pl(((60, 620), (150, 610), (150, 720), (60, 735)), fill: rgb("#9aa8b8"), stroke: st(rgb("#4a5a6a"), 1pt), close: true)
  pl(((150, 610), (190, 640), (190, 748), (150, 720)), fill: rgb("#7a8898"), stroke: st(rgb("#4a5a6a"), 1pt), close: true)
  pl(((60, 620), (100, 640), (100, 748), (60, 735)), fill: rgb("#b0bcc8"), stroke: st(rgb("#4a5a6a"), 1pt), close: true)

  // 束流管道（从左下到右上斜线）
  let path = ((120, 700), (250, 540), (380, 360), (520, 190))
  pl(path, stroke: st(rgb("#666666"), 12pt))
  pl(path, stroke: st(rgb("#d8d8d8"), 8pt))
  pl(path, stroke: st(rgb("#1a8a3a"), 1.2pt))

  // 沿途四极磁铁（蓝灰块）与标签 Q21..Q24 等
  let quads = ((170, 640, [Q21]), (235, 560, [Q22]), (300, 475, [Q23]), (365, 392, [Q24]),
               (410, 330, [Q25]), (450, 278, [Q26]), (485, 232, [Q27]))
  for q in quads {
    let x = q.at(0)
    let y = q.at(1)
    pl(((x - 22, y + 12), (x + 22, y - 18), (x + 30, y - 6), (x - 14, y + 24)),
       fill: rgb("#5a7ab0"), stroke: st(rgb("#2a3a5a"), 0.8pt), close: true)
    txt(x + 26, y + 8, q.at(2), size: 7.5pt, anchor: "left")
  }
  // 标题与光束标注
  txt(60, 60, [G4 束流线 围护结构], size: 13pt, anchor: "left")
  txt(110, 760, [束流], size: 9pt, fill: rgb("#1a8a3a"))
  arr((110, 735), (170, 660), col: rgb("#1a8a3a"), t: 0.8pt)
  txt(40, 940, [Q21 紧邻屏蔽体], size: 8pt, anchor: "left")
})
