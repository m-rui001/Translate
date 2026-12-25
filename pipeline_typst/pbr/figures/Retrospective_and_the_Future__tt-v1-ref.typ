// =====================================================================
// 图 Retrospective_and_the_Future__tt-v1-ref —— 银色跑车（Audi TT 风格）三点光照渲染参考（v1 参考图（高光较亮、银色轮毂））
// 原图：figures/Retrospective_and_the_Future__tt-v1-ref.jpg（1000×560 px）
// 语义：浅蓝灰渐变背景与柔和地面阴影；车身左前/右后 3/4 视角，银灰
//   金属漆（亮银灰金属漆）、深色车窗、五辐轮毂（银色五辐轮毂）、右后红色尾灯、
//   左前大灯；以下为保留造型、配色与布局的简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 560
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1a1c20")
#let bodyc = rgb("#c8ccd4")
#let body-l = rgb("#eef1f5")
#let body-d = rgb("#8f95a0")
#let glass = rgb("#2a3444")
#let glass-l = rgb("#5a6a80")
#let rimc = rgb("#c8ccd0")
#let tire = rgb("#15171a")

#let poly(pts, fill: none, s: (paint: ink, thickness: 1.2pt)) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: s)
#let ell(cx, cy, rx, ry, fill: none, stroke: none, t: 1.0pt) = {
  let pts = ()
  for k in range(40) {
    let a = k * 360deg / 40
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: t) })
}
// 车轮
#let wheel(cx, cy, r, darkrim: false) = {
  // 轮胎
  draw.circle(P(cx, cy), radius: r * u, fill: tire, stroke: (paint: rgb("#0a0b0c"), thickness: 1.5pt))
  draw.circle(P(cx, cy), radius: r * 0.80 * u, fill: rgb("#2a2d31"), stroke: none)
  // 轮毂
  draw.circle(P(cx, cy), radius: r * 0.68 * u, fill: rimc, stroke: (paint: rgb("#44484c"), thickness: 1.2pt))
  draw.circle(P(cx, cy), radius: r * 0.60 * u, fill: if darkrim { rgb("#3a3e44") } else { body-l }, stroke: none)
  // 五辐（深色辐条）
  for k in range(5) {
    let a = (k * 72 + 18) * 1deg
    let x1 = cx + r * 0.18 * calc.cos(a)
    let y1 = cy + r * 0.18 * calc.sin(a)
    let x2 = cx + r * 0.60 * calc.cos(a)
    let y2 = cy + r * 0.60 * calc.sin(a)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: if darkrim { rgb("#1c1e22") } else { rgb("#555a60") }, thickness: 5.0pt))
  }
  draw.circle(P(cx, cy), radius: r * 0.16 * u, fill: rgb("#8a9096"), stroke: (paint: rgb("#444"), thickness: 1pt))
  draw.circle(P(cx - r * 0.05, cy - r * 0.05), radius: r * 0.06 * u, fill: rgb("#d8dde2"), stroke: none)
}

#context canvas({
  // ---------- 背景：浅蓝灰竖向渐变（色带叠加） ----------
  draw.rect(P(0, 0), P(W, H), fill: rgb("#bfc7dd"), stroke: none)
  for i in range(24) {
    let f = i / 24
    let col = rgb(int(240 + (191 - 240) * f), int(243 + (199 - 243) * f), int(249 + (221 - 249) * f))
    draw.rect(P(0, 360 * (1 - f) + 240 * 0), P(W, 360 * (1 - f) + 20), fill: col, stroke: none)
  }
  // 地面高光带
  ell(500, 500, 470, 48, fill: rgb("#f4f7fc").transparentize(30%))

  // ---------- 地面软阴影 ----------
  ell(535, 472, 410, 38, fill: rgb("#aab4c8").transparentize(35%))
  ell(520, 476, 360, 24, fill: rgb("#8e9ab2").transparentize(45%))

  // ---------- 车身主体 ----------
  let bodypts = ((118, 398), (138, 330), (196, 300), (282, 278), (350, 250), (450, 214), (560, 190), (682, 186), (782, 214), (862, 254), (922, 300), (948, 350), (942, 398), (884, 428), (782, 438), (650, 446), (452, 448), (262, 442), (160, 428))
  poly(bodypts, fill: bodyc, s: (paint: rgb("#3a3e44"), thickness: 1.4pt))
  // 车身上部高光面
  poly(((160, 330), (196, 300), (282, 278), (350, 250), (450, 214), (560, 190), (682, 186), (782, 214), (840, 250), (760, 268), (620, 276), (460, 300), (300, 340)), fill: body-l, s: none)
  // 车身下部暗面
  poly(((140, 390), (300, 420), (500, 432), (760, 420), (930, 382), (940, 400), (884, 428), (782, 438), (650, 446), (452, 448), (262, 442), (160, 428)), fill: body-d, s: none)
  // 前保险杠下缘（深色）
  poly(((120, 396), (170, 420), (280, 436), (300, 442), (180, 430), (138, 412)), fill: rgb("#4a5058"), s: none)
  // 车尾扰流/后保险杠暗面
  poly(((840, 410), (940, 378), (932, 400), (884, 428), (800, 436)), fill: rgb("#4a5058"), s: none)

  // ---------- 车窗（深色玻璃） ----------
  // 前风挡
  poly(((344, 252), (452, 212), (520, 205), (498, 252)), fill: glass, s: (paint: rgb("#141a22"), thickness: 1.2pt))
  poly(((356, 248), (452, 218), (486, 216), (470, 246)), fill: glass-l, s: none)
  // 侧窗
  poly(((508, 250), (530, 205), (628, 194), (718, 210), (748, 250)), fill: glass, s: (paint: rgb("#141a22"), thickness: 1.2pt))
  poly(((524, 242), (540, 212), (620, 202), (700, 214), (724, 242)), fill: glass-l, s: none)
  // 侧窗分隔柱（B 柱）
  draw.line(P(618, 198), P(620, 250), stroke: (paint: rgb("#141a22"), thickness: 6pt))
  // 后窗
  poly(((760, 250), (742, 214), (790, 222), (826, 252)), fill: glass, s: (paint: rgb("#141a22"), thickness: 1.2pt))

  // ---------- 车灯 ----------
  // 右后尾灯（红色）
  poly(((876, 288), (940, 298), (936, 342), (882, 332)), fill: rgb("#b8201c"), s: (paint: rgb("#5e100e"), thickness: 1.2pt))
  poly(((884, 296), (926, 302), (924, 326), (888, 320)), fill: rgb("#e85a48"), s: none)
  // 左前大灯
  poly(((128, 336), (176, 322), (184, 352), (136, 360)), fill: rgb("#e8edf2"), s: (paint: rgb("#5a6068"), thickness: 1.2pt))
  poly(((136, 338), (170, 328), (174, 344), (142, 350)), fill: rgb("#f8fbff"), s: none)

  // ---------- 车门缝、侧裙、后视镜 ----------
  draw.catmull(P(300, 286), P(340, 350), P(360, 420), stroke: (paint: rgb("#6a7078"), thickness: 1.2pt))
  draw.catmull(P(748, 262), P(760, 340), P(740, 420), stroke: (paint: rgb("#6a7078"), thickness: 1.2pt))
  draw.line(P(180, 420), P(880, 408), stroke: (paint: body-d, thickness: 3pt))
  // 后视镜
  poly(((508, 242), (540, 232), (548, 252), (516, 260)), fill: bodyc, s: (paint: rgb("#3a3e44"), thickness: 1pt))
  // 车轮拱阴影
  ell(225, 405, 86, 86, fill: rgb("#20242a").transparentize(35%))
  ell(660, 418, 92, 92, fill: rgb("#20242a").transparentize(35%))
  // 车轮
  wheel(225, 408, 66, darkrim: false)
  wheel(660, 420, 72, darkrim: false)
  // 轮毂高光弧
  draw.arc(P(225, 408), start: 120deg, stop: 60deg, radius: 52 * u, stroke: (paint: rgb("#f0f3f6"), thickness: 2pt))
  draw.arc(P(660, 420), start: 120deg, stop: 60deg, radius: 56 * u, stroke: (paint: rgb("#f0f3f6"), thickness: 2pt))
})
