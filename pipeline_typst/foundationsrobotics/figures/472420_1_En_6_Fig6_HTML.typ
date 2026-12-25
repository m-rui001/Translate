// 图 6.6  使用虚轴 i 的复平面表示
// 原图 887×499
#import "_kit.typ": *
#import "@preview/cetz:0.5.3": draw
#fig(887, 499, wcm: 11, h => {
  let (P, circle, txt, arr, ln, arc) = (h.P, h.circle, h.txt, h.arr, h.ln, h.arc)
  let blue = rgb("#1f3f9c")
  let redc = rgb("#e02020")
  let o = (450, 338)
  // 实轴
  arr((10, 338), (878, 338), col: ink, t: 1.6pt, scale: 0.45)
  // 虚轴短箭头
  arr((450, 338), (450, 68), col: blue, t: 3pt, scale: 0.55)
  txt(468, 22, [$i$], size: 13pt, fill: blue)
  txt(520, 136, [$i^2 = -1$], size: 13pt, fill: blue, anchor: "west")
  // 单位圆
  circle(450, 338, 145, fill: none, stroke: st(blue, 2.4pt))
  // 刻度：x = -2..2
  for k in range(-2, 3) {
    let x = 450 + k * 145
    ln((x, 320), (x, 356), stroke: st(ink, 1.4pt))
    let lab = if k == 0 { text(size: 12pt, [$0$]) } else if k < 0 { text(size: 12pt, [$-#(-k)$]) } else { text(size: 12pt, [$#k$]) }
    draw.content(P(x, 396), lab)
  }
  // 次刻度
  for k in (-1.5, -0.5, 0.5, 1.5) {
    let x = 450 + k * 145
    ln((x, 326), (x, 350), stroke: st(blue, 1.4pt))
  }
  // 红色向量与角 theta
  arr(o, (511, 207), col: redc, t: 2pt, scale: 0.5)
  arc(o.at(0), o.at(1), 92, -65, 0, stroke: st(redc, 1.6pt))
  txt(540, 250, [$theta$], size: 13pt, fill: redc)
})
