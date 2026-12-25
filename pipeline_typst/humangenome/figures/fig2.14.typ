// 图 2.14 —— 二代堂表亲（2nd cousins）之间的共同祖先与 IBD 片段
// 原图 3730×1310，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3730
#let H = 1310
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#d02a1e")
  let o = rgb("#333333")
  // 个体：方框/圆圈/菱形，内部两竖线染色体（其中一条红色片段）
  let ind(x, y, shape, red: false) = {
    if shape == "box" { rect(x - 28, y - 35, x + 28, y + 35, stroke: st(o, 2.4pt)) }
    else if shape == "circle" { circle(x, y, 35, stroke: st(o, 2.4pt)) }
    else if shape == "diamond" { pl(((x, y - 42), (x + 42, y), (x, y + 42), (x - 42, y)), stroke: st(o, 2.4pt), close: true) }
    // 两条染色体
    ln((x - 10, y - 22), (x - 10, y - 4), stroke: st(if red { rd } else { o }, 3.2pt))
    ln((x - 10, y - 4), (x - 10, y + 22), stroke: st(o, 3.2pt))
    ln((x + 10, y - 22), (x + 10, y - 4), stroke: st(o, 3.2pt))
    ln((x + 10, y - 4), (x + 10, y + 22), stroke: st(o, 3.2pt))
  }
  // 4 代
  // 曾祖父母
  ind(1050, 90, "box", red: true)
  ind(1370, 90, "circle")
  ln((1078, 90), (1335, 90), stroke: st(o, 2pt))
  txt(180, 80, "曾祖父母", size: 10pt, anchor: "west")
  
  ln((1210, 125), (1210, 250), stroke: st(o, 2pt))
  ln((1040, 250), (1450, 250), stroke: st(o, 2pt))
  // 祖父母辈
  ind(720, 360, "box")
  ind(1000, 360, "circle", red: true)
  ln((720, 325), (720, 250), stroke: st(o, 2pt))
  ln((720, 250), (1040, 250), stroke: st(o, 2pt))
  ln((748, 360), (965, 360), stroke: st(o, 2pt))
  ind(1510, 380, "box", red: true)
  ind(1810, 380, "circle")
  ln((1450, 250), (1450, 250), stroke: st(o, 2pt))
  ln((1510, 345), (1510, 260), stroke: st(o, 2pt))
  ln((1450, 260), (1510, 260), stroke: st(o, 2pt))
  ln((1538, 380), (1775, 380), stroke: st(o, 2pt))
  txt(180, 380, "祖父母", size: 10pt, anchor: "west")
  
  txt(1950, 90, "来自曾祖父母的", size: 9.5pt, anchor: "west")
  txt(1950, 200, "一条同源染色体，", size: 9.5pt, anchor: "west")
  txt(1950, 310, "在图中以红色显示。", size: 9.5pt, anchor: "west")
  
  
  // 父母辈
  ind(480, 660, "circle")
  ind(770, 660, "box", red: true)
  ln((515, 660), (735, 660), stroke: st(o, 2pt))
  ln((770, 625), (770, 500), stroke: st(o, 2pt))
  ln((720, 430), (720, 500), stroke: st(o, 2pt))
  ln((1000, 395), (1000, 500), stroke: st(o, 2pt))
  ln((1000, 500), (720, 500), stroke: st(o, 2pt))
  ind(1700, 680, "circle", red: true)
  ind(2010, 680, "box")
  ln((1735, 680), (1975, 680), stroke: st(o, 2pt))
  ln((1510, 415), (1510, 500), stroke: st(o, 2pt))
  ln((1510, 500), (1670, 500), stroke: st(o, 2pt))
  ln((1670, 500), (1670, 645), stroke: st(o, 2pt))
  txt(180, 660, "亲本", size: 12pt, anchor: "west")
  // 我（左）与二代表亲（右）
  ind(410, 1050, "diamond", red: true)
  ln((480, 695), (480, 830), stroke: st(o, 2pt))
  ln((480, 830), (410, 830), stroke: st(o, 2pt))
  ln((410, 830), (410, 1000), stroke: st(o, 2pt))
  txt(680, 1180, "你！", size: 13pt)
  ind(1850, 1110, "box", red: true)
  ln((2010, 715), (2010, 880), stroke: st(o, 2pt))
  ln((2010, 880), (1850, 880), stroke: st(o, 2pt))
  ln((1850, 880), (1850, 1070), stroke: st(o, 2pt))
  txt(2290, 1040, "你的", size: 9.5pt, anchor: "west")
  txt(2190, 1130, "二代表亲", size: 9.5pt, anchor: "west")
  // IBD 弧线
  curve(((460, 1070), (800, 900), (1300, 930), (1750, 1060), (1900, 1110)), stroke: st(rd, 2pt))
  txt(1100, 1020, "IBD", size: 14pt, fill: rd)
  txt(2300, 520, "该片段的一部分", size: 9.5pt, anchor: "west")
  txt(2300, 630, "在两位二代表亲中", size: 9.5pt, anchor: "west")
  txt(2300, 740, "相互重叠。", size: 9.5pt, anchor: "west")
})
