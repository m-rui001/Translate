// =====================================================================
// 图 8.12 —— 朊蛋白(prion)的致病机制：内源性 PrP^C 向 PrP^Sc 的转变、
//             模板扩增与 PrP^Sc 的蓄积
// 原图：8.12.jpg（616×346）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 616
#let H = 346
#let k = kit(W, H, wcm: 11.2)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 11.2cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let gcol = rgb("#8ab84a")
#let gd = rgb("#3a5a1a")
#let rcol = rgb("#c83848")
#let rd = rgb("#5a1018")
#let boxc = rgb("#fbe9cc")
#let boxd = rgb("#8a6a3a")

// 绿色球形 PrP^C
#let prpc(x, y, r: 9.5) = {
  circle(x, y, r, fill: gcol, stroke: st(gd, 1.6pt))
  circle(x - r * 0.3, y - r * 0.3, r * 0.32, fill: rgb("#c4e08a"), stroke: none)
}
// 红色带刺 PrP^Sc（11 个尖刺）
#let prpsc(x, y, r: 10.5) = {
  let pts = ()
  let n = 11
  for i in range(n * 2) {
    let a = i * 360 / (n * 2) * 1deg
    let rr = if calc.rem(i, 2) == 0 { r * 1.42 } else { r }
    pts.push((x + rr * calc.cos(a), y + rr * calc.sin(a)))
  }
  pl(pts, fill: rcol, stroke: st(rd, 1.4pt), close: true)
  circle(x - r * 0.28, y - r * 0.28, r * 0.3, fill: rgb("#f08890"), stroke: none)
}

// 粗黑箭头（弯折/直）
#let tarrow(pts, t: 3pt) = {
  for i in range(pts.len() - 2) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)),
              stroke: st(ink, t))
  }
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(ink, t),
            mark: (end: "stealth", fill: ink, scale: 1.4))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧机制框 =================
  draw.rect(P(6, 114), P(230, 268), fill: boxc, stroke: st(boxd, 1.8pt))
  txt(20, 132, [自发], size: 8.8pt, anchor: "west")
  txt(20, 148, [generation of PrP#super[Sc]], size: 8.8pt, anchor: "west")
  txt(20, 184, [突变型], size: 8.8pt, anchor: "west")
  txt(20, 200, [PrP into PrP#super[Sc]], size: 8.8pt, anchor: "west")
  txt(20, 240, [inoculation of PrP#super[Sc]], size: 8.8pt, anchor: "west")

  // 框 → 单个 PrP^Sc
  draw.line(P(238, 180), P(268, 180), stroke: st(ink, 3pt), mark: (end: "stealth", fill: ink, scale: 1.5))

  // ================= 上方：内源性 PrP^C 簇 =================
  txt(4, 50, [endogenous PrP#super[C]], size: 9pt, anchor: "west")
  for (gx, gy) in ((262, 16), (286, 12), (310, 18), (272, 36), (296, 34), (320, 38), (344, 46),
                   (262, 58), (286, 56), (310, 60), (336, 66)) {
    prpc(gx, gy)
  }

  // ================= 关键分子 =================
  // 单个 PrP^Sc（中央偏左）
  prpsc(294, 178)
  // 相互作用对：PrP^C + PrP^Sc（右上）
  prpc(456, 112)
  prpsc(478, 112)
  // 两个 PrP^Sc（中下）
  prpsc(384, 236)
  prpsc(406, 236)
  // 底部蓄积簇（多个 PrP^Sc）
  for (gx, gy) in ((300, 296), (328, 288), (354, 284), (310, 320), (340, 316), (364, 306),
                   (296, 330), (324, 338)) {
    prpsc(gx, gy, r: 9.6)
  }

  // ================= 箭头网络 =================
  // 内源 PrP^C 簇 → 单个 PrP^Sc（左弯箭头）
  curve(((250, 72), (222, 110), (232, 152), (274, 168)), stroke: st(ink, 3pt))
  draw.line(P(258, 164), P(278, 169), stroke: st(ink, 3pt), mark: (end: "stealth", fill: ink, scale: 1.5))
  // 内源 PrP^C 簇 → 相互作用对（右弯箭头）
  draw.line(P(328, 80), P(430, 104), stroke: st(ink, 3pt), mark: (end: "stealth", fill: ink, scale: 1.5))

  // 单个 PrP^Sc → 底部蓄积簇（向下弯箭头）
  curve(((284, 192), (270, 240), (288, 276), (292, 286)), stroke: st(ink, 3pt))
  draw.line(P(280, 278), P(293, 288), stroke: st(ink, 3pt), mark: (end: "stealth", fill: ink, scale: 1.5))
  // 底部蓄积簇 → 单个 PrP^Sc（向上回箭头，模板循环）
  curve(((352, 272), (340, 240), (318, 210), (304, 196)), stroke: st(ink, 3pt))
  draw.line(P(298, 198), P(305, 194), stroke: st(ink, 3pt), mark: (end: "stealth", fill: ink, scale: 1.5))

  // 相互作用对 → 两个 PrP^Sc（向下再向左弯箭头）
  curve(((486, 126), (494, 190), (452, 224), (420, 234)), stroke: st(ink, 3pt))
  draw.line(P(432, 229), P(418, 235), stroke: st(ink, 3pt), mark: (end: "stealth", fill: ink, scale: 1.5))

  // 两个 PrP^Sc → 单个 PrP^Sc（向左回弯箭头）
  curve(((376, 224), (350, 206), (326, 196), (310, 190)), stroke: st(ink, 3pt))
  draw.line(P(322, 190), P(308, 190), stroke: st(ink, 3pt), mark: (end: "stealth", fill: ink, scale: 1.5))

  // ================= 标注 =================
  txt(494, 130, [相互作用], size: 8.8pt, anchor: "west")
  txt(494, 146, [之间], size: 8.8pt, anchor: "west")
  txt(494, 162, [PrP#super[C] and], size: 8.8pt, anchor: "west")
  txt(494, 178, [PrP#super[Sc]], size: 8.8pt, anchor: "west")
  txt(380, 268, [conversion of PrP into PrP#super[Sc]], size: 8.8pt, anchor: "west")
  txt(404, 304, [accumulation of PrP#super[Sc]], size: 8.8pt, anchor: "west")
})
