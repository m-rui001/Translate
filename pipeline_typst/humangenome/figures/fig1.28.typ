// 图 1.28 —— 4 个个体的单倍型（两条同源染色体上的等位基因排列）
// 原图 3278×1489，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3278
#let H = 1489
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b34c9")
  let red = rgb("#d02a1e")
  // 6 个 SNP 列位置
  let xs = (850, 1140, 1245, 1630, 2010, 2220)
  // 4 个个体 × 上下两条单倍型
  let haps = (
    (("A","T","A","C","G","A"), ("A","A","C","C","G","C")),
    (("G","T","A","C","G","C"), ("A","A","A","C","T","C")),
    (("G","T","A","A","G","C"), ("A","T","A","A","T","C")),
    (("A","T","A","A","G","A"), ("G","T","A","C","G","A")),
  )
  for (ind, pair) in haps.enumerate() {
    let yb = 130 + ind * 300
    let yr = yb + 95
    // 蓝色（上）与红色（下）同源染色体线条
    pl(((560, yb + 10), (650, yb + 30), (820, yb), (3100, yb + 5), (3180, yb - 10)), stroke: st(blue, 3.2pt))
    pl(((560, yr + 25), (660, yr - 10), (830, yr + 5), (3100, yr), (3180, yr + 15)), stroke: st(red, 3.2pt))
    for j in range(6) {
      let x = xs.at(j)
      circle(x, yb, 13, fill: ink)
      txt(x, yb - 45, pair.at(0).at(j), size: 10pt, fill: ink)
      circle(x, yr, 13, fill: ink)
      txt(x, yr - 45, pair.at(1).at(j), size: 10pt, fill: ink)
    }
    // 个体编号与括号
    txt(3180, (yb + yr) / 2 - 10, str(ind + 1), size: 11pt, anchor: "west")
    pl(((3240, yb - 20), (3230, yb - 20), (3230, yr + 20), (3240, yr + 20)), stroke: st(ink, 2.4pt))
  }
  txt(220, 150, "单倍型", size: 11pt, anchor: "west")
  pl(((450, 110), (500, 130), (480, 400), (500, 1100), (450, 1130)), stroke: st(ink, 2.4pt))
  txt(2920, 60, "个体", size: 11pt, anchor: "west")
})
