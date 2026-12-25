// =====================================================================
//  图 ch17_fig03 —— 海马模式分离与模式补全网络
//  (a) 输入 A 的 "in" 与 "out"：DG 模式分离、CA3 补全；
//  (b) 经典三突触环路：EC →(穿通纤维)→ DG →(苔藓纤维)→ CA3 → CA1
//      （CA3 有自联想循环，CA1 做比较）；含三角形代表层/区
//  原图：figures/ch17_fig03.png（685×246）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 246, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#let poly(pts, fill: none, stroke: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#set page(width: 14.0cm, height: 246 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f6fb0")
#let bluef = rgb("#dce8f4")

// 三角形（指代 DG/CA3/CA1 区）
#let tri(cx, cy, w: 70, h: 60) = {
  poly(((cx - w / 2, cy + h / 2), (cx - w / 2, cy - h / 2), (cx + w / 2, cy)), fill: bluef, stroke: st(bluec, 1pt))
}

#context canvas({
  draw.rect(P(0, 0), P(685, 246), fill: white, stroke: none)

  // ================= (a) 模式分离与补全 =================
  txt(4, 14, [(a)], size: 10pt)
  // 上方示意：整体输入 -> A_in / A_out -> 分离/补全
  txt(30, 44, [A_in], size: 8pt)
  draw.line(P(44, 44), P(58, 44), stroke: st(ink, 1pt), mark: (end: "stealth", scale: 0.35, fill: ink))
  txt(30, 84, [A_out], size: 8pt)
  draw.line(P(44, 84), P(58, 84), stroke: st(ink, 1pt), mark: (end: "stealth", scale: 0.35, fill: ink))
  // 两个绿色圆圈（分离/补全）
  circle(92, 54, 20, fill: rgb("#d8e8d8"), stroke: st(rgb("#5a8a5a"), 1pt))
  txt(92, 54, [输入], size: 8pt)
  circle(92, 94, 20, fill: rgb("#d8e8d8"), stroke: st(rgb("#5a8a5a"), 1pt))
  txt(92, 94, [输出], size: 8pt)
  // 分离与补全箭头
  arr((112, 54), (142, 54), col: ink, t: 0.8pt, scale: 0.35)
  arr((112, 94), (142, 94), col: ink, t: 0.8pt, scale: 0.35)
  txt(150, 32, [分离], size: 7.5pt)
  txt(150, 118, [补全], size: 7.5pt)

  // ================= (b) 三突触环路 =================
  txt(220, 14, [(b)], size: 10pt)
  // EC 方框
  rect(232, 44, 278, 74, fill: rgb("#f0f0f0"), stroke: st(ink, 1pt))
  txt(255, 59, [EC], size: 9pt)
  // DG 三角形
  poly(((300, 100), (300, 150), (338, 125)), fill: bluef, stroke: st(bluec, 1pt))
  txt(310, 125, [DG], size: 8pt)
  // CA3
  poly(((380, 100), (380, 150), (418, 125)), fill: bluef, stroke: st(bluec, 1pt))
  txt(390, 125, [CA3], size: 8pt)
  // CA1
  poly(((480, 100), (480, 150), (518, 125)), fill: bluef, stroke: st(bluec, 1pt))
  txt(490, 125, [CA1], size: 8pt)
  // 顶部 Perforant Path 方框与箭头
  txt(400, 20, [穿通通路], size: 8pt)
  draw.line(P(278, 54), P(320, 54), stroke: st(ink, 1pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  // EC -> DG 穿通纤维
  arr((278, 66), (298, 100), col: ink, t: 1pt, scale: 0.4)
  txt(236, 100, [穿通], size: 7pt)
  txt(236, 110, [路径], size: 7pt)
  // DG -> CA3 苔藓纤维
  arr((338, 125), (380, 125), col: ink, t: 1pt, scale: 0.4)
  txt(344, 140, [苔藓], size: 7pt)
  txt(344, 150, [纤维], size: 7pt)
  // CA3 -> CA1
  arr((418, 125), (480, 125), col: ink, t: 1pt, scale: 0.4)
  // CA3 自联想循环
  draw.line(P(400, 100), P(400, 72), P(440, 72), P(440, 100), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.35, fill: ink))
  txt(408, 66, [自], size: 7pt)
  txt(408, 56, [关联], size: 7pt)
  // CA1 比较
  txt(493, 170, [比较], size: 7.5pt)
  // 三角形中央的 5（原图 mnemonic 标记）
  txt(320, 125, [5], size: 9pt, style: "italic")
  txt(400, 125, [3], size: 9pt, style: "italic")
  txt(500, 125, [1], size: 9pt, style: "italic")
  // 底部说明
  txt(390, 210, [苔藓纤维 / 自联想], size: 7pt)
  txt(390, 222, [DG：分离，CA3：补全，CA1：比较], size: 7pt)
})