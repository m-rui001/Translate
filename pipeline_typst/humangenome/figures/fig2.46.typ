// 图 2.46 —— 重组可以为两个 SNP 产生全部四种单倍型
// 原图 3939×1199，手绘风格；坐标沿用原图像素（左上原点、y 向下）。
// 注意：文字字号与线宽按 14cm 画布换算（1pt ≈ 9.9px），避免标题与标签互相压字。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3939
#let H = 1199
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e04a3a")
  let bl = rgb("#3050d8")
  let o = rgb("#222222")
  let tt = 1.4pt
  let h = 8pt
  txt(20, 80, "A. ARG", size: h, anchor: "west")
  txt(1000, 80, "B. TREE (0—0.5)", size: h, anchor: "west")
  txt(2160, 80, "C. TREE (0.5—1.0)", size: h, anchor: "west")
  txt(3230, 80, "D. HAPLOTYPES", size: h, anchor: "west")
  // A. ARG
  ln((220, 260), (220, 1100), stroke: st(o, tt))
  ln((440, 260), (440, 1100), stroke: st(o, tt))
  ln((220, 260), (700, 260), stroke: st(o, tt)); ln((700, 260), (700, 690), stroke: st(o, tt))
  ln((220, 460), (520, 460), stroke: st(o, tt)); ln((520, 460), (520, 720), stroke: st(o, tt))
  ln((700, 690), (520, 690), stroke: st(o, tt)); ln((520, 690), (520, 780), stroke: st(o, tt))
  ln((520, 780), (700, 780), stroke: st(o, tt)); ln((700, 780), (700, 1100), stroke: st(o, tt))
  ln((220, 500), (520, 500), stroke: st(o, tt))
  ln((220, 700), (400, 700), stroke: st(o, tt)); ln((400, 700), (400, 1100), stroke: st(o, tt))
  ln((220, 700), (220, 1100), stroke: st(o, tt))
  ln((520, 690), (400, 690), stroke: st(o, tt))
  for (x, lab) in ((220, "1"), (400, "2"), (520, "3"), (700, "4")) { txt(x, 1150, lab, size: 8pt) }
  // 突变刻度
  ln((360, 260), (360, 310), stroke: st(o, 1.2pt))    // 0.7
  ln((220, 480), (270, 480), stroke: st(o, 1.2pt))    // 0.2
  txt(360, 340, "0.7", size: 6pt)
  txt(130, 525, "0.2", size: 6pt)
  circle(360, 250, 12, fill: bl); txt(390, 240, "B→b", size: 7pt, fill: bl, anchor: "west")
  circle(190, 460, 12, fill: bl); txt(160, 440, "A→a", size: 7pt, fill: bl, anchor: "east")
  // B. 树 0-0.5
  ln((1000, 400), (1000, 850), stroke: st(rd, tt))
  ln((1240, 400), (1240, 900), stroke: st(rd, tt))
  ln((1000, 400), (1240, 400), stroke: st(rd, tt)); ln((1120, 400), (1120, 320), stroke: st(rd, tt))
  ln((1120, 320), (1420, 320), stroke: st(rd, tt)); ln((1420, 320), (1420, 620), stroke: st(rd, tt))
  ln((1120, 400), (1120, 660), stroke: st(rd, tt))
  ln((1420, 620), (1760, 620), stroke: st(rd, tt)); ln((1760, 620), (1760, 400), stroke: st(rd, tt))
  ln((1420, 620), (1420, 850), stroke: st(rd, tt)); ln((1760, 400), (1760, 850), stroke: st(rd, tt))
  ln((1000, 400), (1000, 900), stroke: st(rd, tt))
  ln((1000, 660), (1120, 660), stroke: st(rd, tt))
  circle(1000, 320, 11, fill: bl); txt(1050, 290, "A→a", size: 7pt, fill: bl, anchor: "west")
  for (x, lab) in ((1000, "1"), (1240, "3"), (1420, "2"), (1760, "4")) { txt(x, 1010, lab, size: 8pt, fill: rd) }
  // C. 树 0.5-1.0
  ln((2200, 400), (2200, 850), stroke: st(rd, tt))
  ln((2440, 400), (2440, 900), stroke: st(rd, tt))
  ln((2200, 400), (2440, 400), stroke: st(rd, tt)); ln((2320, 400), (2320, 250), stroke: st(rd, tt))
  ln((2320, 250), (2700, 250), stroke: st(rd, tt)); ln((2700, 250), (2700, 600), stroke: st(rd, tt))
  ln((2700, 600), (2900, 600), stroke: st(rd, tt)); ln((2900, 600), (2900, 850), stroke: st(rd, tt))
  ln((2700, 600), (2700, 850), stroke: st(rd, tt))
  ln((2320, 400), (2320, 900), stroke: st(rd, tt)); ln((2320, 250), (2320, 400), stroke: st(rd, tt))
  circle(2320, 360, 11, fill: bl); txt(2370, 330, "B→b", size: 7pt, fill: bl, anchor: "west")
  for (x, lab) in ((2200, "1"), (2440, "2"), (2700, "3"), (2900, "4")) { txt(x, 1010, lab, size: 8pt, fill: rd) }
  // D. 单倍型
  let hy = (240, 430, 620, 820)
  let haps = (("a", "b"), ("A", "b"), ("a", "B"), ("A", "B"))
  for (i, (a, b)) in haps.enumerate() {
    let y = hy.at(i)
    txt(3300, y, str(i + 1), size: 9pt)
    txt(3440, y, a, size: 9pt, fill: if i == 0 or i == 2 { rd } else { o })
    txt(3600, y, b, size: 9pt, fill: if i == 0 or i == 1 { rd } else { o })
    ln((3490, y), (3550, y), stroke: st(o, 1.2pt))
  }
  txt(3440, 150, "a — b", size: 8pt)
})
