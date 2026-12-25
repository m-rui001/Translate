// =====================================================================
// 图 32.1 —— 经典排序问题：帽子该放在展示架的哪个位置？
// 原图：figures/fig-32-1.png（533×528）
// 左侧为八种待摆放的物品（帽子、礼帽、巫师帽、帐篷等），
// 右侧为带上下两层的展示架（越靠上、越靠前，吸引的注意力越多）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 533
#let H = 528
#let WCM = 10.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe UI", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 牛仔帽
#let cowboy(x, y, s: 1) = {
  draw.line(P(x - 60 * s, y + 16 * s), P(x - 46 * s, y - 2 * s), P(x - 22 * s, y - 40 * s), P(x + 4 * s, y - 52 * s), P(x + 32 * s, y - 36 * s), P(x + 50 * s, y - 4 * s), P(x + 62 * s, y + 18 * s), P(x + 30 * s, y + 30 * s), P(x - 30 * s, y + 30 * s), fill: luma(200), stroke: st(ink, 3pt), close: true)
  draw.catmull(P(x - 38 * s, y - 6 * s), P(x, y - 26 * s), P(x + 38 * s, y - 6 * s), stroke: st(ink, 3pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左列物品 ----
  // 1. 牛仔帽
  cowboy(78, 92, s: 1.05)
  // 2. 高礼帽
  draw.line(P(52, 150), P(96, 150), P(96, 230), P(52, 230), fill: luma(190), stroke: st(ink, 3pt), close: true)
  draw.line(P(38, 232), P(112, 232), stroke: st(ink, 6pt))
  // 3. 另一顶带流苏的牛仔帽
  cowboy(82, 316, s: 1.15)
  for x in (24, 40, 56, 92, 108, 124) {
    draw.line(P(x, 340), P(x, 356), stroke: st(ink, 3pt))
  }
  // 4. 锥形帐篷
  draw.line(P(38, 460), P(80, 404), P(134, 460), fill: luma(230), stroke: st(ink, 3pt), close: true)
  for k in range(1, 6) {
    draw.line(P(80, 404), P(38 + k * 16, 460), stroke: st(ink, 1.4pt))
  }

  // ---- 右列物品 ----
  // 1. 长袜子/手套
  draw.line(P(188, 38), P(222, 34), P(232, 62), P(224, 82), P(238, 98), P(220, 112), P(198, 104), P(196, 82), P(184, 66), fill: luma(205), stroke: st(ink, 3pt), close: true)
  // 2. 学士帽
  draw.line(P(176, 156), P(238, 132), P(286, 152), P(240, 176), fill: luma(60), stroke: st(ink, 3pt), close: true)
  draw.line(P(202, 170), P(206, 214), P(256, 214), P(262, 168), fill: luma(60), stroke: st(ink, 3pt), close: true)
  draw.line(P(286, 152), P(286, 210), stroke: st(ink, 2.6pt))
  draw.circle(P(286, 214), radius: 4 * u, fill: ink, stroke: none)
  // 3. 黑色尖帽
  draw.line(P(186, 316), P(226, 232), P(264, 316), fill: luma(40), stroke: st(ink, 3pt), close: true)
  draw.line(P(166, 318), P(284, 318), stroke: st(ink, 4pt))
  // 4. 怪兽帽 / 玩偶
  draw.circle(P(236, 420), radius: 40 * u, fill: luma(190), stroke: st(ink, 3pt))
  draw.line(P(206, 398), P(212, 366), P(228, 386), fill: luma(190), stroke: st(ink, 3pt), close: true)
  draw.line(P(256, 396), P(270, 368), P(280, 396), fill: luma(190), stroke: st(ink, 3pt), close: true)
  for dx in (216, 256) {
    draw.line(P(dx, 412), P(dx + 12, 416), P(dx, 420), stroke: st(ink, 2.6pt))
  }
  draw.line(P(226, 436), P(240, 446), P(254, 436), stroke: st(ink, 2.6pt))
  // 衣架/挂钩
  draw.line(P(214, 470), P(250, 476), stroke: st(ink, 3pt))
  draw.line(P(226, 478), P(222, 496), stroke: st(ink, 3pt))
  draw.line(P(240, 480), P(244, 498), stroke: st(ink, 3pt))

  // ---- 右侧展示架 ----
  draw.line(P(396, 90), P(396, 486), stroke: st(ink, 4pt))
  // 顶部伞形架
  draw.catmull(P(336, 150), P(350, 104), P(396, 92), P(442, 104), P(456, 150), stroke: st(ink, 3pt))
  draw.catmull(P(348, 168), P(372, 140), P(396, 132), P(420, 140), P(444, 168), stroke: st(ink, 3pt))
  draw.line(P(356, 170), P(436, 170), stroke: st(ink, 3pt))
  draw.line(P(396, 92), P(396, 170), stroke: st(ink, 3pt))
  // 底座
  draw.catmull(P(336, 380), P(360, 420), P(396, 424), P(432, 420), P(456, 380), stroke: st(ink, 3pt))
  draw.catmull(P(348, 396), P(372, 428), P(396, 434), P(420, 428), P(444, 396), stroke: st(ink, 3pt))
  draw.line(P(354, 448), P(396, 490), P(438, 448), stroke: st(ink, 3pt))
})
