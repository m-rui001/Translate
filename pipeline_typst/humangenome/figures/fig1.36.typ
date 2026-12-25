// 图 1.36 —— 转录因子与 DNA 结合（同图 1.11 的另一幅三维分子渲染）
// 原图 1660×1303，以矢量丝带/螺旋示意近似
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1660
#let H = 1303
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#e01e1e")
  let dkred = rgb("#a01010")
  let pur = rgb("#a56fce")
  let dpur = rgb("#7a45a8")
  let grey = rgb("#c4c4ca")
  let dgrey = rgb("#7a7a84")
  let yel = rgb("#e8d21a")
  let blu = rgb("#2b2bc8")
  // 红色 DNA 双螺旋（左侧竖向，稍偏左）
  let ax = 330
  let pts1 = ()
  let pts2 = ()
  for i in range(70) {
    let t = i / 69
    let y = 30 + t * 1240
    let amp = 200 - 30 * calc.sin(t * 6)
    pts1.push((ax + amp * calc.sin(t * 6.28 * 2.1), y))
    pts2.push((ax - amp * calc.sin(t * 6.28 * 2.1), y))
  }
  curve(pts1, stroke: st(red, 12pt))
  curve(pts2, stroke: st(dkred, 12pt))
  for i in range(36) {
    let t = (i + 0.5) / 36
    let y = 30 + t * 1240
    let s = calc.sin(t * 6.28 * 2.1)
    ln((ax + 200 * s + 15, y), (ax - 200 * s - 15, y), stroke: st(red, 4.2pt))
  }
  // 紫色结合结构域
  for (x, y, w, h) in ((160, 380, 130, 150), (320, 490, 160, 130), (450, 470, 120, 140), (360, 700, 140, 130), (180, 720, 120, 130)) {
    curve(((x, y + h), (x + 30, y + 20), (x + w * 0.6, y), (x + w, y + 40), (x + w * 0.7, y + h * 0.7), (x + w * 0.2, y + h * 0.9)), stroke: st(pur, 17pt))
    curve(((x + 10, y + h * 0.9), (x + 40, y + h * 0.3), (x + w * 0.6, y + 10), (x + w * 0.9, y + 50)), stroke: st(dpur, 5pt))
  }
  // 右侧长灰色螺旋（两条平行螺旋束）
  let xs = 600
  for j in range(2) {
    let yb = 590 + j * 120
    for i in range(9) {
      let x = xs + i * 108
      curve(((x, yb), (x + 30, yb - 52), (x + 70, yb - 58), (x + 95, yb - 14), (x + 60, yb - 4), (x + 25, yb - 8)), stroke: st(if j == 0 { grey } else { rgb("#d8d8dc") }, 20pt))
      curve(((x + 16, yb - 4), (x + 40, yb - 48), (x + 70, yb - 52), (x + 86, yb - 18)), stroke: st(dgrey, 4pt))
    }
  }
  // 侧链小棒
  for i in range(18) {
    let x = 690 + i * 55
    let y = 560 + 38 * calc.rem(i, 3)
    ln((x, y), (x + 22, y - 40), stroke: st(if calc.rem(i, 2) == 0 { yel } else { blu }, 5.5pt))
    ln((x + 22, y - 40), (x + 38, y - 26), stroke: st(if calc.rem(i, 3) == 0 { blu } else { yel }, 4.2pt))
  }
  for i in range(12) {
    let x = 700 + i * 75
    let y = 680 + 26 * calc.rem(i, 2)
    ln((x, y), (x - 18, y + 38), stroke: st(if calc.rem(i, 2) == 0 { blu } else { yel }, 5.5pt))
  }
})
