// =====================================================================
// 图 29.1 —— 对抗性与随机性之间的棘手关系
// 原图：figures/fig-29-1.png（310×212）
// 两颗手拉手的心：左边长角的"对抗性（Adversarial）"之心带着恶魔尾巴，
// 右边顶着光环的"随机性（Stochastic）"之心；二者难以分割。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 310
#let H = 212
#let WCM = 8.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Segoe Print", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

// 心形轮廓：以 (cx, cy) 为心形中心，宽约 112、高约 108
#let heart(cx, cy) = {
  draw.catmull(
    P(cx, cy + 52),
    P(cx - 54, cy + 4),
    P(cx - 54, cy - 36),
    P(cx - 26, cy - 52),
    P(cx, cy - 28),
    P(cx + 26, cy - 52),
    P(cx + 54, cy - 36),
    P(cx + 54, cy + 4),
    P(cx, cy + 52),
    fill: white, stroke: st(ink, 2.8pt), close: true,
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左侧之心（对抗性）----
  heart(78, 88)
  // 两只恶魔角
  draw.line(P(52, 48), P(62, 16), P(72, 42), fill: ink, stroke: st(ink, 1.6pt), close: true)
  draw.line(P(98, 44), P(108, 12), P(116, 46), fill: ink, stroke: st(ink, 1.6pt), close: true)
  // 左手
  draw.line(P(24, 116), P(12, 120), P(16, 128), stroke: st(ink, 2.2pt))
  // 右手
  draw.line(P(132, 106), P(142, 102), stroke: st(ink, 2.2pt))
  // 恶魔尾巴（自心尖蜿蜒而下并带箭头）
  draw.catmull(P(104, 140), P(118, 156), P(132, 166), P(156, 168), P(162, 180), P(148, 192), stroke: st(ink, 2.6pt))
  draw.line(P(148, 192), P(136, 186), P(144, 178), fill: ink, stroke: none, close: true)
  txt(78, 84, [对抗型], size: 9.5pt)

  // ---- 右侧之心（随机性）----
  heart(228, 88)
  // 光环
  let halo = ()
  for i in range(40) {
    let t = i / 40 * 2 * calc.pi
    halo.push((228 + 38 * calc.cos(t), 16 + 9 * calc.sin(t)))
  }
  draw.line(..halo.map(p => P(p.at(0), p.at(1))), fill: white, stroke: st(ink, 2.4pt), close: true)
  // 左手
  draw.line(P(164, 106), P(174, 102), stroke: st(ink, 2.2pt))
  // 右手
  draw.line(P(262, 124), P(270, 128), P(266, 136), stroke: st(ink, 2.2pt))
  // 底部心尖
  draw.circle(P(228, 140), radius: 4 * u, fill: white, stroke: st(ink, 2.4pt))
  txt(228, 84, [随机型], size: 9.5pt)

  // ---- 中间相握的双手 ----
  draw.circle(P(142, 106), radius: 5 * u, fill: white, stroke: st(ink, 2.2pt))
  draw.circle(P(150, 106), radius: 5 * u, fill: white, stroke: st(ink, 2.2pt))
})
