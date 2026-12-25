// =====================================================================
// 图 18.2 —— 基于专家建议的预测（袜子推荐）
// 原图：figures/fig-18-2.png（915×427）
// 两个人各自想到一种袜子；中间是一只脚与问号，表示要根据脚的特征
// （脚的大小/形状）由专家建议选择最合适的袜子。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 915
#let H = 427
#let WCM = 13.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe UI", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 简笔人物头像
#let person(x, y) = {
  draw.circle(P(x, y), radius: 46 * u, fill: white, stroke: st(ink, 4pt))
  draw.circle(P(x - 14, y - 8), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(x + 14, y - 8), radius: 5 * u, fill: ink, stroke: none)
  draw.catmull(P(x - 14, y + 16), P(x, y + 26), P(x + 14, y + 16), stroke: st(ink, 3pt))
  // 肩膀
  draw.catmull(P(x - 58, y + 92), P(x - 46, y + 58), P(x, y + 50), P(x + 46, y + 58), P(x + 58, y + 92), stroke: st(ink, 4pt))
}

// 简笔袜子
#let sock(x, y, s: 1) = {
  draw.line(P(x - 14 * s, y - 30 * s), P(x - 14 * s, y + 10 * s), P(x + 10 * s, y + 26 * s), P(x + 30 * s, y + 18 * s), P(x + 12 * s, y + 2 * s), P(x + 12 * s, y - 30 * s), fill: luma(215), stroke: st(ink, 3pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左侧人物 ----
  person(120, 300)
  // 思考气泡
  draw.circle(P(170, 214), radius: 10 * u, fill: white, stroke: st(ink, 3pt))
  draw.circle(P(200, 190), radius: 14 * u, fill: white, stroke: st(ink, 3pt))
  draw.circle(P(160, 125), radius: 62 * u, fill: white, stroke: st(ink, 3pt))
  sock(150, 128, s: 1.1)

  // ---- 右侧人物 ----
  person(800, 300)
  draw.circle(P(752, 214), radius: 10 * u, fill: white, stroke: st(ink, 3pt))
  draw.circle(P(724, 190), radius: 14 * u, fill: white, stroke: st(ink, 3pt))
  draw.circle(P(764, 125), radius: 62 * u, fill: white, stroke: st(ink, 3pt))
  sock(760, 128, s: 1.1)

  // ---- 中央的脚 ----
  draw.catmull(P(360, 392), P(356, 300), P(380, 262), P(420, 256), P(450, 290), P(462, 340), P(500, 360), P(548, 366), P(574, 388), P(540, 400), P(420, 400), stroke: st(ink, 4pt))
  // 脚趾
  for i in range(5) {
    draw.circle(P(512 + i * 12, 384 - i * 2), radius: (7 - i * 0.7) * u, fill: white, stroke: st(ink, 2.4pt))
  }
  // 问号
  txt(640, 220, [?], size: 40pt, weight: "bold")
  txt(680, 320, [?], size: 30pt, weight: "bold")
  txt(600, 130, [?], size: 26pt, weight: "bold")

  // 顶部文字
  txt(455, 40, [袜子推荐], size: 17pt)
})
