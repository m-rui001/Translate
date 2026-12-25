// 图 2.3 —— 等位基因的随机抽样（皮特凯恩岛示例：G 频率由 55% 漂变到 65%）
// 原图 850×416，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 850
#let H = 416
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b46c9")
  let red = rgb("#d02a1e")
  let hand = ("Segoe Print", "Comic Sans MS", "Arial")
  let tx(x, y, t, size: 9pt, fill: blue, font: hand, anchor: "center", angle: 0deg) = txt(x, y, t, size: size, fill: fill, anchor: anchor, angle: angle)
  // 标题
  tx(20, 30, "G 的频率：", size: 9pt, anchor: "west")
  tx(20, 62, "G =", size: 9pt, anchor: "west")
  tx(155, 88, "55%", size: 10pt)
  arr((105, 76), (172, 76), col: blue, t: 1pt, scale: 0.45)
  tx(775, 100, "亲本", size: 9pt, anchor: "west")
  arr((760, 88), (730, 88), col: ink, t: 1pt, scale: 0.45)
  tx(770, 195, "子女", size: 9pt, anchor: "west")
  arr((755, 183), (725, 183), col: ink, t: 1pt, scale: 0.45)
  tx(20, 190, "65%", size: 10pt)
  arr((75, 178), (165, 178), col: blue, t: 1pt, scale: 0.45)
  // 父母个体方框/圆圈
  let par(x, y, g, isbox) = {
    if isbox { rect(x - 18, y - 20, x + 18, y + 20, stroke: st(ink, 1.2pt)) } else { circle(x, y, 20, stroke: st(ink, 1.2pt)) }
    let c1 = if g.at(0) == "G" { blue } else { red }
    let c2 = if g.at(1) == "G" { blue } else { red }
    tx(x - 8, y, g.at(0), size: 8pt, fill: c1)
    tx(x + 8, y, g.at(1), size: 8pt, fill: c2)
  }
  // 第一对
  par(225, 100, "AG", true)
  tx(277, 100, "GG", size: 8pt, fill: blue)
  circle(277, 100, 20, stroke: st(ink, 1.2pt))
  par(277, 100, "GG", false)
  ln((225, 120), (225, 145), stroke: st(ink, 0.8pt))
  ln((277, 120), (277, 145), stroke: st(ink, 0.8pt))
  ln((225, 145), (277, 145), stroke: st(ink, 0.8pt))
  // 第二组
  // 重画：中间三对
  circle(345, 100, 20, stroke: st(ink, 1.2pt))
  tx(345, 100, "AA", size: 8pt, fill: red)
  par(430, 100, "GG", true)
  par(487, 100, "AG", false)
  par(567, 100, "AG", true)
  par(635, 100, "GG", false)
  circle(635, 100, 20, stroke: st(ink, 1.2pt))
  tx(630, 100, "GG", size: 8pt, fill: blue)
  // 第三组（带 arrow label Parents）
  // 已含
  // 孩子
  par(225, 195, "AG", false)
  par(277, 195, "GG", false)
  ln((225, 145), (225, 175), stroke: st(ink, 0.8pt))
  ln((277, 145), (277, 175), stroke: st(ink, 0.8pt))
  // 第二组孩子 4 个
  let cy = 195
  for (x, g, box) in ((405, "GG", false), (470, "AG", false), (535, "AG", false), (608, "GG", false)) {
    if box { rect(x - 18, cy - 20, x + 18, cy + 20, stroke: st(ink, 1.2pt)) } else { circle(x, cy, 20, stroke: st(ink, 1.2pt)) }
    let c1 = if g.at(0) == "G" { blue } else { red }
    let c2 = if g.at(1) == "G" { blue } else { red }
    tx(x - 8, cy, g.at(0), size: 8pt, fill: c1)
    tx(x + 8, cy, g.at(1), size: 8pt, fill: c2)
  }
  // 第三组孩子
  circle(635, 195, 20, stroke: st(ink, 1.2pt))
  tx(628, 195, "GG", size: 8pt, fill: blue)
  // 下层：468 / AA / AG / AG
  for (x, g, box) in ((655, "AA", true), (712, "AG", false), (770, "AG", false)) {
    if box { rect(x - 18, cy - 20, x + 18, cy + 20, stroke: st(ink, 1.2pt)) } else { circle(x, cy, 20, stroke: st(ink, 1.2pt)) }
    let c1 = if g.at(0) == "G" { blue } else { red }
    let c2 = if g.at(1) == "G" { blue } else { red }
    tx(x - 8, cy, g.at(0), size: 8pt, fill: c1)
    tx(x + 8, cy, g.at(1), size: 8pt, fill: c2)
  }
  // 连接线
  ln((430, 120), (430, 150), stroke: st(ink, 0.8pt))
  ln((487, 120), (487, 150), stroke: st(ink, 0.8pt))
  ln((430, 150), (487, 150), stroke: st(ink, 0.8pt))
  for x in (405, 470, 535, 608) { ln((x, 150), (x, 175), stroke: st(ink, 0.8pt)) }
  ln((567, 120), (567, 150), stroke: st(ink, 0.8pt))
  ln((635, 120), (635, 150), stroke: st(ink, 0.8pt))
  ln((567, 150), (635, 150), stroke: st(ink, 0.8pt))
  for x in (635, 655, 712, 770) { ln((x, 150), (x, 175), stroke: st(ink, 0.8pt)) }
  // 第二组父母是 3 个：AA/GG-AG? 简化处理
  // 正文
  let body1 = "尽管大多数人类群体看起来与"
  let body2 = "皮特凯恩岛的群体截然不同，但"
  let body3 = "遗传漂变在所有群体中都会发生，只是通常慢得多。"
  txt(5, 278, body1, size: 8.6pt, anchor: "west")
  txt(5, 316, body2, size: 8.6pt, anchor: "west")
  txt(5, 354, body3, size: 8.6pt, anchor: "west")
})
