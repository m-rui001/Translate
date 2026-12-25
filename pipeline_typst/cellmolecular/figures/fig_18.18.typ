// 图 18.18 肌节体外重组装
#import "_kit.typ": *

#fig(1195, 620, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5116
  txt(P(595, 35), "肌节重建", size: fs(56), weight: "bold")
  // 顶部：细丝 + 粗丝 + 加号
  let wavy(y, x0, x1) = {
    let q = ()
    for k in range(14) {
      let t = k / 13
      q.push(P(x0 + (x1 - x0) * t, y + 5 * calc.sin(t * 3 * 3.1416)))
    }
    draw.line(..q, stroke: (paint: black, thickness: 2pt))
  }
  wavy(75, 370, 505)
  wavy(100, 365, 500)
  wavy(125, 375, 505)
  wavy(147, 365, 505)
  seg(P(452, 65), P(462, 160), lw: 4pt, color: black)
  txt(P(575, 112), "+", size: fs(60), weight: "bold")
  // 粗丝（几条粗弯线）
  poly(((620, 85), (700, 80), (770, 95), (830, 110)), lw: 5pt, color: black)
  poly(((630, 120), (710, 115), (780, 130), (835, 145)), lw: 5pt, color: black)
  poly(((640, 160), (700, 130), (760, 110), (810, 75)), lw: 5pt, color: black)
  poly(((650, 150), (720, 150), (790, 170), (840, 180)), lw: 5pt, color: black)
  // 向下箭头与说明
  seg(P(590, 190), P(590, 390), lw: 5pt, color: black)
  poly((P(590, 430), P(574, 392), P(606, 392)), close: true, fill: black, color: black, lw: 0.5pt)
  txt(P(710, 255), "自组装：结合", size: fs(44), weight: "bold", style: "italic", anchor: "left")
  txt(P(710, 310), "粗丝和细丝", size: fs(44), weight: "bold", style: "italic", anchor: "left")
  txt(P(180, 370), "EM", size: fs(46), weight: "bold")
  // 肌节结构（多行水平线 + 竖 Z 线）
  // Z 线
  for x in (390, 860) {
    seg(P(x, 410), P(x, 585), lw: 5pt, color: black)
  }
  // 细丝（左侧伸向中间）
  let thin(y, x0, x1) = {
    let q = ()
    for k in range(9) {
      let t = k / 8
      q.push(P(x0 + (x1 - x0) * t, y + 5 * calc.sin(t * 3.1416)))
    }
    draw.line(..q, stroke: (paint: black, thickness: 5pt))
  }
  thin(438, 85, 390)
  thin(485, 80, 392)
  thin(535, 85, 390)
  thin(570, 85, 392)
  thin(438, 392, 545)
  thin(485, 392, 545)
  thin(535, 392, 545)
  thin(570, 392, 545)
  thin(438, 860, 1085)
  thin(485, 858, 1090)
  thin(535, 860, 1085)
  thin(570, 860, 1090)
  // 细灰色连线（跨越）
  let greys = (430, 462, 498, 520, 555, 580)
  for y in greys {
    seg(P(405, y), P(890, y), lw: 0.8pt, color: rgb(160, 160, 160))
  }
  // 粗丝（中间红色区，粗黑线，带小弯）
  let thick2(y, x0, x1) = {
    let q = ()
    for k in range(8) {
      let t = k / 7
      q.push(P(x0 + (x1 - x0) * t, y + 4 * calc.sin(t * 3.1416)))
    }
    draw.line(..q, stroke: (paint: black, thickness: 6pt))
  }
  thick2(445, 510, 760)
  thick2(490, 500, 800)
  thick2(535, 515, 790)
  thick2(570, 520, 780)
  // 底部说明
  txtl(P(595, 600), (
    "这些孤立的肌节成分结合......并表现",
    "在很多方面就像在完整的肌肉中一样！",
  ), size: fs(46), lh: 1.12, weight: "bold")
})
