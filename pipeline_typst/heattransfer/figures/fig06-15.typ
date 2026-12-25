// 图 6.15 低 Pr 液体中的层流边界层（热边界层远厚于速度边界层）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 7.41cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1147
#let ph = 630
#let u = 13.5 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 公共平板（略倾斜）
  let py(x) = 545 - 0.0065 * (x - 80)
  let pl = ()
  for i in range(0, 61) {
    let x = 78 + (960 - 78) * i / 60.0
    pl = pl + (P(x, py(x)),)
  }
  draw.line(..pl, stroke: 3.2pt)
  for k in range(0, 58) {
    let x = 88 + k * 15.1
    draw.line(P(x, py(x) + 2), P(x - 14, py(x) + 18), stroke: 1.2pt)
  }
  // 平板延伸 x 箭头
  arrow((960, py(960)), (1070, py(960) + 14), stroke: 2.0pt)
  L(1090, 590, [x], size: 13pt)

  // ============ 左图：热边界层 ============
  // y 轴
  arrow((215, 540), (215, 42), stroke: 3.0pt)
  L(198, 45, [y], size: 13pt)
  // 温度剖面曲线
  let tp = ()
  for i in range(0, 61) {
    let s = i / 60.0
    let yy = 530 - 265 * s
    let xx = 215 - 15 * s + 200 * (1 - s) * calc.exp(-3.2 * s) * 1.9
    tp = tp + (P(xx, yy),)
  }
  // 以壁面 Tw 为起点绘制：底部接到 (415, 530) 向上弯向左
  let tp2 = ()
  for i in range(0, 61) {
    let s = i / 60.0
    let yy = 530 - 270 * s
    let xx = 415 - 200 * (1 - calc.exp(-5.5 * s)) / (1 - calc.exp(-5.5))
    tp2 = tp2 + (P(xx, yy),)
  }
  draw.line(..tp2, stroke: 3.4pt)
  // 外缘直线（热边界层外）
  draw.line(P(70, 300), P(1050, 180), stroke: 2.2pt)
  // δt 标注
  draw.line(P(90, 300), P(215, 290), stroke: 2.0pt)
  draw.line(P(162, 290), P(300, 290), stroke: 2.0pt)
  L(65, 300, $delta_t$, size: 15pt)
  // T 轴与标注
  arrow((175, 568), (490, 568), stroke: 2.4pt)
  L(510, 568, [T], size: 13pt)
  L(198, 595, $T_infinity$, size: 14pt)
  L(398, 595, $T_w$, size: 14pt)
  // 两处竖向引线到 T 轴
  draw.line(P(215, 540), P(215, 568), stroke: 2.0pt)
  draw.line(P(415, 532), P(415, 568), stroke: 2.0pt)

  // ============ 右图：速度边界层（极薄） ============
  arrow((670, 540), (670, 42), stroke: 3.0pt)
  L(653, 45, [y], size: 13pt)
  // 速度剖面：贴壁极薄然后迅速达到 u∞
  let vp = ()
  for i in range(0, 41) {
    let s = i / 40.0
    let yy = 532 - 420 * s
    // 在很小的 y 内由 0 增至 u∞
    let xx = 875 - 205 * (1 - calc.exp(-14 * s)) / (1 - calc.exp(-14))
    vp = vp + (P(xx, yy),)
  }
  draw.line(..vp, stroke: 2.8pt)
  // u∞ 竖直参考线
  draw.line(P(875, 95), P(875, 470), stroke: 2.4pt)
  // δ 标注（极小厚度，放大示意）
  draw.line(P(765, 392), P(875, 392), stroke: 2.0pt, dash: (14pt, 8pt))
  L(740, 392, $delta$, size: 15pt)
  // u 轴与标注
  arrow((655, 568), (975, 568), stroke: 2.4pt)
  L(995, 568, [u], size: 13pt)
  L(665, 595, [0], size: 12pt)
  L(870, 595, $u_infinity$, size: 14pt)
  draw.line(P(670, 540), P(670, 568), stroke: 2.0pt)
  draw.line(P(875, 532), P(875, 568), stroke: 2.0pt)
})
