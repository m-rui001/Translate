// =====================================================================
//  图 ch17_fig04 —— 场景编码与再认测试示意
//  左：Encoding Phase（Indoor / Outdoor?）—— 依次呈现篮子、三叶草、鸟、海马
//  右：Test Phase（Old / Similar / New?）—— 旧图/相似图/新图的再认判断
//  图像以简笔矢量图标近似；原图：figures/ch17_fig04.png（685×463）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 463, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#let poly(pts, fill: none, stroke: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#set page(width: 14.0cm, height: 463 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let brown = rgb("#8a5a2a")
#let green = rgb("#3a8a3a")
#let cream = rgb("#f4f0e8")

// ---------- 简笔图标 ----------
#let basket(cx, cy, s: 1.0) = {
  // 提篮
  draw.arc(P(cx, cy - 14 * s), start: 20deg, stop: 160deg, radius: 26 * s * u, stroke: st(brown, 2.2pt))
  draw.line(P(cx - 30 * s, cy - 8 * s), P(cx + 30 * s, cy - 8 * s), P(cx + 22 * s, cy + 22 * s), P(cx - 22 * s, cy + 22 * s), close: true, fill: rgb("#c89a5a"), stroke: st(brown, 1.6pt))
  for i in range(4) {
    draw.line(P(cx - 20 * s + i * 12 * s, cy - 6 * s), P(cx - 16 * s + i * 12 * s, cy + 20 * s), stroke: st(brown, 1pt))
  }
}
#let clover(cx, cy, s: 1.0) = {
  // 三叶草：三片心形叶 + 茎
  for a in (-90deg, 30deg, 150deg) {
    let lx = cx + 16 * s * calc.cos(a)
    let ly = cy + 16 * s * calc.sin(a)
    circle(lx, ly, 13 * s, fill: green, stroke: st(rgb("#1e5e1e"), 1pt))
  }
  draw.line(P(cx, cy), P(cx + 2 * s, cy + 30 * s), stroke: st(rgb("#1e5e1e"), 2pt))
}
#let bird(cx, cy, s: 1.0) = {
  // 简笔小鸟
  draw.line(P(cx - 26 * s, cy + 2 * s), P(cx - 4 * s, cy - 14 * s), P(cx + 16 * s, cy - 6 * s), P(cx + 24 * s, cy + 10 * s), P(cx + 2 * s, cy + 18 * s), close: true, fill: brown, stroke: st(rgb("#4a2e12"), 1.4pt))
  circle(cx - 18 * s, cy - 10 * s, 9 * s, fill: brown, stroke: st(rgb("#4a2e12"), 1.2pt))
  poly(((cx - 27 * s, cy - 9 * s), (cx - 36 * s, cy - 6 * s), (cx - 26 * s, cy - 4 * s)), fill: rgb("#d0a020"), stroke: st(rgb("#8a6a10"), 0.8pt))
  draw.line(P(cx + 4 * s, cy + 4 * s), P(cx + 14 * s, cy + 20 * s), stroke: st(rgb("#4a2e12"), 1.6pt))
  circle(cx - 21 * s, cy - 12 * s, 1.8 * s, fill: white, stroke: none)
}
#let seahorse(cx, cy, s: 1.0) = {
  // 海马：弯曲身体 + 卷尾
  let pts = ((cx - 8 * s, cy - 26 * s), (cx + 10 * s, cy - 30 * s), (cx + 20 * s, cy - 16 * s), (cx + 12 * s, cy + 2 * s), (cx + 22 * s, cy + 18 * s), (cx + 10 * s, cy + 30 * s), (cx - 6 * s, cy + 26 * s), (cx - 4 * s, cy + 14 * s))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(brown, 6 * s), smooth: true)
  draw.line(P(cx - 14 * s, cy - 14 * s), P(cx - 4 * s, cy - 24 * s), stroke: st(rgb("#6a3e1a"), 3.5 * s))
  circle(cx - 6 * s, cy - 16 * s, 2 * s, fill: white, stroke: none)
}
// 卡片框
#let card(cx, cy, w, h, col: ink, dash: none) = {
  rect(cx - w / 2, cy - h / 2, cx + w / 2, cy + h / 2, fill: white, stroke: if dash == none { st(col, 1.4pt) } else { st(col, 1.4pt, dash: dash) }, radius: 6pt)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 463), fill: white, stroke: none)

  // ================= 标题 =================
  txt(220, 26, [编码阶段], size: 14pt, weight: "bold")
  txt(222, 48, [室内/室外？], size: 13pt, weight: "bold", style: "italic")
  txt(540, 26, [测试阶段], size: 14pt, weight: "bold")
  txt(542, 48, [旧/相似/新？], size: 13pt, weight: "bold", style: "italic")

  // ================= 左侧编码序列（沿斜向阶梯） =================
  let lcards = ((110, 130, rgb("#c04040")), (170, 220, rgb("#c04040")), (225, 310, rgb("#c04040")), (290, 400, rgb("#c04040")))
  // 虚线引导
  draw.line(P(70, 80), P(150, 200), P(210, 290), P(278, 380), P(350, 450), stroke: st(ink, 1.2pt, dash: (5pt, 4pt)))
  // 图标位置与卡片
  card(110, 130, 92, 92, col: rgb("#8a8a8a"))
  basket(110, 130, s: 1.0)
  card(170, 220, 92, 92, col: rgb("#8a8a8a"))
  clover(170, 220, s: 0.85)
  card(225, 310, 92, 92, col: rgb("#8a8a8a"))
  bird(225, 310, s: 0.95)
  card(290, 400, 92, 92, col: rgb("#8a8a8a"))
  seahorse(290, 400, s: 0.9)

  // 省略号
  txt(380, 440, [...], size: 20pt)

  // ================= 右侧测试序列 =================
  // 右列三张卡片（上中下叠放）
  // 1) 旧图（篮子，红色框）
  card(500, 140, 84, 84, col: rgb("#c04040"))
  basket(500, 140, s: 0.85)
  // 2) 相似图（雨伞/植物，蓝色框）
  card(500, 240, 84, 84, col: rgb("#2f6fb0"))
  // 简笔伞
  draw.arc(P(500, 236), start: 0deg, stop: 180deg, radius: 28 * u, stroke: st(rgb("#2f6fb0"), 2pt))
  draw.line(P(500, 236), P(500, 266), stroke: st(rgb("#2f6fb0"), 1.8pt))
  draw.line(P(486, 266), P(500, 274), P(514, 266), stroke: st(rgb("#2f6fb0"), 1.8pt))
  // 3) 新图（海马，绿色框）
  card(500, 340, 84, 84, col: rgb("#2f9a4a"))
  seahorse(500, 345, s: 0.75)
  // 下方再一张（篮子变体/相似）
  card(585, 270, 84, 84, col: rgb("#c04040"))
  clover(585, 270, s: 0.8)
  card(585, 380, 84, 84, col: rgb("#c04040"))
  bird(585, 380, s: 0.85)

  // 虚线箭头指向测试序列
  draw.line(P(360, 380), P(450, 200), stroke: st(rgb("#555555"), 1.2pt, dash: (4pt, 3pt)), mark: (end: "stealth", scale: 0.45, fill: rgb("#555555")))
  draw.line(P(350, 420), P(445, 360), stroke: st(rgb("#555555"), 1.2pt, dash: (4pt, 3pt)), mark: (end: "stealth", scale: 0.45, fill: rgb("#555555")))
})