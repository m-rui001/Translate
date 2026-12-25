// =====================================================================
// 图 11.1 —— 你会玩这个多臂赌博机吗？
// 原图：figures/fig-11-1.png（395×363）
// 披斗篷的怪物伸出六条手臂，各举着不同的奖金额（$4、$3、$7 与
// $6、$8、$666），中央是散发光芒的宝球，底部一排金币符号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 395
#let H = 363
#let WCM = 9.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 奖金额小牌
#let tag(x, y, label) = {
  rect(x - 24, y - 14, x + 24, y + 14, fill: white, stroke: st(ink, 2.6pt))
  txt(x, y, label, size: 12.5pt, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 怪物与斗篷 ----
  // 斗篷（外层）
  draw.line(P(196, 116), P(148, 178), P(112, 270), P(150, 258), P(196, 232), P(242, 258), P(280, 270), P(244, 178), fill: luma(60), stroke: st(ink, 2.6pt), close: true)
  // 高领与头
  draw.line(P(160, 130), P(150, 82), P(174, 56), P(196, 64), P(218, 56), P(242, 82), P(232, 130), fill: luma(60), stroke: st(ink, 2.6pt), close: true)
  // 脸
  draw.circle(P(196, 108), radius: 24 * u, fill: white, stroke: st(ink, 2.6pt))
  for (dx, dy) in ((184, 102), (208, 102)) {
    draw.line(P(dx - 5, dy - 4), P(dx + 5, dy + 4), stroke: st(ink, 2.4pt))
    draw.line(P(dx + 5, dy - 4), P(dx - 5, dy + 4), stroke: st(ink, 2.4pt))
  }
  // 尖牙
  draw.line(P(186, 118), P(190, 128), P(194, 119), fill: white, stroke: st(ink, 1.8pt), close: true)
  draw.line(P(198, 119), P(202, 128), P(206, 118), fill: white, stroke: st(ink, 1.8pt), close: true)

  // ---- 六条手臂与奖金额牌 ----
  let arms = (
    ((160, 150), (70, 128)), ((158, 170), (44, 172)), ((156, 190), (54, 222)),
    ((232, 150), (322, 132)), ((234, 170), (350, 176)), ((236, 190), (342, 224)),
  )
  for (a, b) in arms {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(ink, 4pt))
  }
  tag(60, 112, [\$4])
  tag(37, 174, [\$3])
  tag(44, 232, [\$7])
  tag(332, 116, [\$6])
  tag(357, 178, [\$8])
  tag(350, 236, [\$666])

  // ---- 宝球（中央发光符号）----
  draw.circle(P(196, 198), radius: 26 * u, fill: white, stroke: st(ink, 2.6pt))
  draw.line(P(196, 174), P(196, 222), stroke: st(ink, 2pt))
  draw.line(P(172, 198), P(220, 198), stroke: st(ink, 2pt))
  draw.line(P(180, 182), P(212, 214), stroke: st(ink, 1.8pt))
  draw.line(P(212, 182), P(180, 214), stroke: st(ink, 1.8pt))
  for k in range(8) {
    let a = k * 45deg
    draw.line(P(196 + calc.cos(a) * 31, 198 + calc.sin(a) * 31), P(196 + calc.cos(a) * 44, 198 + calc.sin(a) * 44), stroke: st(ink, 2pt))
  }

  // ---- 底部一排金币符号 ----
  for i in range(9) {
    txt(40 + i * 40, 332, [\$], size: 17pt, weight: "bold")
  }
})
