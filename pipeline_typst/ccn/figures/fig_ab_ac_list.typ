// AB–AC 列表学习：人类 (a) 与模型 (b) 在两阶段的学习曲线
#set page(width: 15cm, height: 6.53cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1010
#let H = 440
#let K = kit(W, H, wcm: 15.0)
#let (P, arr, txt, pl, dash, ln, rect, circle) = (K.P, K.arr, K.txt, K.pl, K.dash, K.ln, K.rect, K.circle)
// 单个坐标面板：ox,oy 原点，sx,sy 数据像素尺度
#let panel(ox, oy, sx, sy, title) = {
  arr((ox, oy), (ox + 300, oy), scale: 0.45)
  arr((ox, oy), (ox, oy - 240), scale: 0.45)
  for v in (0, 25, 50, 75, 100) {
    let y = oy - v * sy
    ln((ox - 4, y), (ox, y), stroke: st(ink, 0.6pt))
    txt(ox - 10, y, [#v], size: 7pt, anchor: "end")
  }
  for v in (0, 10, 20) {
    let x = ox + v * 14.2
    ln((x, oy), (x, oy + 4), stroke: st(ink, 0.6pt))
    txt(x, oy + 14, [#v], size: 7pt)
  }
  txt(ox + 140, oy - 248, title, size: 9pt)
  txt(ox, oy + 36, [AC 列表学习试次], size: 9pt)
  txt(ox - 46, oy - 120, [正确率（%）], size: 9pt, angle: -90deg)
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // a) 人类数据：AB 曲线为方块上冲线，AC 曲线为空心圆下降线
  panel(86, 318, 1.05, 2.88, [a) 人类 AB–AC 列表学习])
  let ab = ((86, 318), (86 + 2.85 * 14.2, 318 - 92 * 2.88), (86 + 5 * 14.2, 318 - 80 * 2.88),
            (86 + 10 * 14.2, 318 - 90 * 2.88), (86 + 20 * 14.2, 318 - 90 * 2.88))
  pl(ab, stroke: st(ink, 1.0pt, dash: (4pt, 2pt)))
  for p in ab { circle(p.at(0), p.at(1), 3.2, fill: white, stroke: st(ink, 0.9pt)) }
  let ac = ((86, 318 - 95 * 2.88), (86 + 5 * 14.2, 318 - 68 * 2.88), (86 + 10 * 14.2, 318 - 59 * 2.88), (86 + 20 * 14.2, 318 - 52 * 2.88))
  pl(ac, stroke: st(rgb("#c62828"), 1.0pt))
  for p in ac { circle(p.at(0), p.at(1), 3.2, fill: white, stroke: st(rgb("#c62828"), 0.9pt)) }
  // 图例
  rect(176, 236, 282, 286, fill: white, stroke: st(ink, 0.6pt))
  circle(192, 250, 3, fill: white, stroke: st(ink, 0.9pt))
  dash((198, 250), (225, 250), d: (4pt, 2pt))
  txt(282, 250, [AB 列表], size: 8pt, anchor: "end")
  circle(192, 272, 3, fill: white, stroke: st(rgb("#c62828"), 0.9pt))
  ln((198, 272), (225, 272), stroke: st(rgb("#c62828"), 0.9pt))
  txt(282, 272, [AC 列表], size: 8pt, anchor: "end")
  // b) 模型数据：x 轴 0-50 trials
  let ox = 590.0
  let oy = 318.0
  arr((ox, oy), (ox + 380, oy), scale: 0.45)
  arr((ox, oy), (ox, oy - 240), scale: 0.45)
  for v in (0, 25, 50, 75, 100) {
    let y = oy - v * 2.88
    ln((ox - 4, y), (ox, y), stroke: st(ink, 0.6pt))
    txt(ox - 10, y, [#v], size: 7pt, anchor: "end")
  }
  for v in range(0, 51, step: 5) {
    let x = ox + v * 7.4
    ln((x, oy), (x, oy + 4), stroke: st(ink, 0.6pt))
    txt(x, oy + 14, [#v], size: 6pt)
  }
  txt(ox + 190, oy - 248, [b) 模型 AB–AC 列表学习], size: 9pt)
  txt(ox + 190, oy + 36, [AC 列表学习试次], size: 9pt)
  txt(ox - 46, oy - 120, [正确率（%）], size: 9pt, angle: -90deg)
  // AB：0 起点迅速升到 100%，AC：先降到 0 再回升
  let ab2 = ()
  let xs = (0, 1, 5, 10, 20, 30, 40, 50)
  let ys = (0, 60, 72, 95, 96, 97, 97, 98)
  for i in range(xs.len()) {
    let p = (ox + xs.at(i) * 7.4, oy - ys.at(i) * 2.88)
    ab2.push(p)
    rect(p.at(0) - 3, p.at(1) - 3, p.at(0) + 3, p.at(1) + 3, fill: white, stroke: st(ink, 0.9pt))
  }
  pl(ab2, stroke: st(ink, 1.0pt, dash: (4pt, 2pt)))
  let ac2 = ()
  let xa = (0, 1, 5, 10, 20, 30, 40, 50)
  let ya = (100, 0, 0, 0, 0, 0, 0, 0)
  for i in range(xa.len()) {
    let p = (ox + xa.at(i) * 7.4, oy - ya.at(i) * 2.88)
    ac2.push(p)
    circle(p.at(0), p.at(1), 3.2, fill: white, stroke: st(rgb("#c62828"), 0.9pt))
  }
  pl(ac2, stroke: st(rgb("#c62828"), 1.0pt))
  // 小图例
  rect(ox + 210, oy - 76, ox + 330, oy - 26, fill: white, stroke: st(ink, 0.6pt))
  circle(ox + 228, oy - 60, 3, fill: white, stroke: st(ink, 0.9pt))
  dash((ox + 235, oy - 60), (ox + 262, oy - 60), d: (4pt, 2pt))
  txt(ox + 325, oy - 60, [AB 列表], size: 8pt, anchor: "end")
  circle(ox + 228, oy - 40, 3, fill: white, stroke: st(rgb("#c62828"), 0.9pt))
  txt(ox + 325, oy - 40, [AC 列表], size: 8pt, anchor: "end")
})
