// =====================================================================
// 图 5.9 —— Hasegawa 等（2004）/ Proverbio 等：音乐演奏与脑活动
// 原图：fig5_9.png（691×408 px）
// (A) Random movements / Musical piece 两个钢琴键盘与双手照片（矢量示意）；
// (B) 三组被试（Controls / Little expertise / Musicians）在随机动作、
//     熟悉曲目、不熟悉曲目下的柱状图；
// (C) 音乐家左脑外侧面 fMRI 激活（MNS 与 STS，红黄激活簇，矢量示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 691
#let PH = 408
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 7.4pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// 钢琴键盘 + 双手（简化示意）
#let piano(x1, y1, x2, y2) = {
  // 白键
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#f2f2ee"), stroke: (paint: rgb("#888888"), thickness: 0.8pt))
  let n = 16
  for i in range(1, n) {
    let x = x1 + (x2 - x1) * i / n
    draw.line(P(x, y1), P(x, y2), stroke: (paint: rgb("#b0b0b0"), thickness: 0.7pt))
  }
  // 黑键
  for i in range(0, n - 1) {
    if calc.rem(i, 7) not in (2, 6) {
      let x = x1 + (x2 - x1) * (i + 0.68) / n
      draw.rect(P(x, y1), P(x + (x2 - x1) / n * 0.55, y1 + (y2 - y1) * 0.55), fill: rgb("#222222"), stroke: none)
    }
  }
  // 键盘外壳
  draw.rect(P(x1 - 3, y1 - 12), P(x2 + 3, y1), fill: rgb("#2b2b2b"), stroke: none)
}

// 手（简化：手掌 + 手指）
#let hand(cx, cy, s: 1, col: rgb("#d8b29a")) = {
  draw.line(P(cx - 18 * s, cy + 14 * s), P(cx + 18 * s, cy + 14 * s), P(cx + 24 * s, cy - 20 * s),
    P(cx + 12 * s, cy - 34 * s), P(cx - 12 * s, cy - 34 * s), P(cx - 24 * s, cy - 20 * s),
    close: true, fill: col, stroke: (paint: rgb("#8a6a56"), thickness: 0.8pt))
  for i in range(0, 4) {
    let fx = cx - 14 * s + i * 9 * s
    draw.line(P(fx, cy - 32 * s), P(fx, cy - 62 * s), stroke: (paint: col, thickness: 5.5pt * s))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- (A) 两幅钢琴照片（矢量示意） ----------
  draw.content(P(8, 12), text(size: 8.4pt, weight: "bold")[#strong[(A)]], anchor: "west")
  draw.content(P(135, 18), text(size: 9pt)[随机动作], anchor: "center")
  draw.content(P(372, 18), text(size: 9pt)[音乐片段], anchor: "center")
  // 照片1
  draw.rect(P(36, 36), P(232, 175), fill: rgb("#8a8a88"), stroke: none)
  piano(42, 92, 226, 160)
  hand(105, 112, s: 0.82)
  hand(172, 112, s: 0.82)
  // 随机动作双向箭头
  draw.line(P(70, 146), P(200, 146), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(70, 146), P(82, 140), P(82, 152), fill: black, stroke: none, close: true)
  draw.line(P(200, 146), P(188, 140), P(188, 152), fill: black, stroke: none, close: true)
  // 照片2
  draw.rect(P(256, 36), P(455, 175), fill: rgb("#8a8a88"), stroke: none)
  piano(262, 92, 448, 160)
  hand(322, 108, s: 0.85)
  hand(394, 110, s: 0.85)

  // ---------- (B) 柱状图 ----------
  draw.content(P(478, 10), text(size: 8.4pt, weight: "bold")[#strong[(B)]], anchor: "west")
  // 图例
  draw.rect(P(505, 8), P(522, 18), fill: white, stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(526, 13), text(size: 6.2pt)[随机动作], anchor: "west")
  draw.rect(P(505, 22), P(522, 32), fill: white, stroke: (paint: black, thickness: 0.8pt))
  for i in range(0, 4) { draw.line(P(507 + i * 4, 22), P(507 + i * 4, 32), stroke: (paint: black, thickness: 0.6pt)) }
  draw.content(P(526, 27), text(size: 6.2pt)[熟悉片段], anchor: "west")
  draw.rect(P(505, 36), P(522, 46), fill: black, stroke: none)
  draw.content(P(526, 41), text(size: 6.2pt)[陌生片段], anchor: "west")

  // 坐标轴：y = 195 - v*145（1.0→50，0→195，-0.5→267）
  let vy(v) = 195 - v * 145
  draw.line(P(490, 48), P(490, 292), stroke: (paint: black, thickness: 1.1pt))
  draw.line(P(490, vy(-0.5)), P(678, vy(-0.5)), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(490, 195), P(678, 195), stroke: (paint: black, thickness: 0.9pt))
  for (v, lab) in ((1.0, "1.0"), (0.5, "0.5"), (0.0, "0.0"), (-0.5, "-0.5")) {
    let y = vy(v)
    draw.line(P(486, y), P(490, y), stroke: (paint: black, thickness: 0.9pt))
    draw.content(P(482, y), text(size: 6.6pt)[#lab], anchor: "east")
  }
  // 柱子：每组三根（白、条纹、黑）
  let group(cx, vals, errs) = {
    let xs = (cx - 12, cx, cx + 12)
    for j in range(0, 3) {
      let x = xs.at(j)
      let v = vals.at(j)
      let e = errs.at(j)
      let fill = if j == 0 { white } else if j == 1 { rgb("#efefef") } else { black }
      let y0 = 195
      let y1 = vy(v)
      let top = calc.min(y0, y1)
      let bot = calc.max(y0, y1)
      draw.rect(P(x - 5, top), P(x + 5, bot), fill: fill, stroke: (paint: black, thickness: 0.8pt))
      if j == 1 {
        for k in range(0, 6) {
          draw.line(P(x - 5 + k * 1.8, top + 2), P(x - 5 + k * 1.8, bot - 2), stroke: (paint: black, thickness: 0.5pt))
        }
      }
      // 误差棒
      draw.line(P(x, vy(v + e)), P(x, vy(v - e)), stroke: (paint: black, thickness: 0.8pt))
      draw.line(P(x - 3, vy(v + e)), P(x + 3, vy(v + e)), stroke: (paint: black, thickness: 0.8pt))
      draw.line(P(x - 3, vy(v - e)), P(x + 3, vy(v - e)), stroke: (paint: black, thickness: 0.8pt))
    }
  }
  group(520, (-0.07, -0.07, -0.09), (0.06, 0.06, 0.06))
  group(585, (0.02, 0.14, 0.11), (0.08, 0.10, 0.08))
  group(650, (0.53, 0.75, 0.48), (0.15, 0.20, 0.18))
  draw.content(P(520, 300), text(size: 6.4pt)[对照组], anchor: "center")
  draw.content(P(585, 300), text(size: 6.4pt)[低专业度], anchor: "center")
  draw.content(P(650, 300), text(size: 6.4pt)[音乐家], anchor: "center")

  // ---------- (C) 音乐家左脑 fMRI（矢量示意） ----------
  draw.content(P(10, 222), text(size: 8.4pt, weight: "bold")[#strong[(C)]], anchor: "west")
  draw.rect(P(78, 214), P(330, 392), fill: black, stroke: none)
  // 大脑外侧面轮廓（左半球，额叶朝左）
  draw.line(P(105, 300), P(108, 260), P(132, 236), P(178, 226), P(232, 228), P(278, 244), P(305, 270),
    P(316, 302), P(306, 334), P(276, 360), P(230, 376), P(178, 378), P(132, 364), P(106, 336),
    close: true, fill: rgb("#bdbdbd"), stroke: (paint: rgb("#dddddd"), thickness: 1.2pt))
  // 脑沟纹理
  for (pts) in (
    ((140, 266), (160, 272), (178, 266)),
    ((190, 248), (212, 260), (236, 256)),
    ((250, 268), (268, 286), (262, 306)),
    ((150, 314), (172, 326), (196, 322)),
    ((210, 334), (232, 344), (256, 338)),
    ((132, 292), (150, 300), (162, 294)),
  ) {
    let path = ()
    for (x, y) in pts { path.push(P(x, y)) }
    draw.catmull(..path, stroke: (paint: rgb("#8a8a8a"), thickness: 1pt))
  }
  // 激活簇（红/橙/黄）
  let blob(x, y, rx, ry, col) = draw.circle(P(x, y), radius: (rx * u, ry * u), fill: col, stroke: none)
  blob(160, 250, 16, 9, rgb("#e02020"))
  blob(166, 248, 8, 5, rgb("#ffd020"))
  blob(190, 240, 14, 8, rgb("#e02020"))
  blob(194, 238, 7, 4, rgb("#ffd020"))
  blob(212, 254, 12, 8, rgb("#e02020"))
  blob(210, 252, 6, 4, rgb("#ffd020"))
  blob(248, 270, 10, 7, rgb("#e02020"))
  blob(250, 316, 13, 8, rgb("#e02020"))
  blob(253, 314, 7, 4, rgb("#ffd020"))
  blob(286, 302, 7, 5, rgb("#e02020"))
  // 标签与箭头
  draw.content(P(190, 234), text(fill: white, size: 8pt)[MNS], anchor: "center")
  draw.line(P(302, 382), P(255, 332), stroke: (paint: rgb("#ffe000"), thickness: 2pt))
  draw.line(P(255, 332), P(266, 344), P(258, 350), fill: rgb("#ffe000"), stroke: none, close: true)
  draw.content(P(302, 384), text(fill: white, size: 8pt)[STS], anchor: "center")
  draw.content(P(200, 400), text(size: 9pt)[音乐家], anchor: "center")
})
