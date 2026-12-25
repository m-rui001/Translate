// ============================================================
//  图：脊髓中的神经纤维通路（FoN_OER_20-7_Spinal-Cord-Fibers，1281x526）
//  红色示感觉（传入）纤维：自左侧经背根神经节（含感觉细胞体）进入背角，
//  经中间神经元中继，再由腹角运动细胞体发出传出纤维经腹根离开。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 526 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 526), fill: white, stroke: none)

  spinal-base(u, dy: -145, body: white, gray: rgb("#b0b0b0"), nerve: white)
  let red = rgb("#d63a3a")
  // 传入纤维：左端 → 背根 → 背根神经节 → 背角
  draw.bezier(P(230, 238), P(260, 232), P(285, 232), P(325, 230), stroke: 2.4pt + red)
  draw.bezier(P(325, 220), P(370, 150), P(450, 70), P(545, 35), stroke: 2.4pt + red)
  // 感觉细胞体（神经节内的红点）
  draw.circle(P(325, 100), radius: 0.13, fill: red, stroke: 1pt + black)
  // 经背根进入脊髓背角
  draw.bezier(P(545, 35), P(600, 80), P(590, 140), P(575, 190), stroke: 2.4pt + red)
  // 背角内与中间神经元形成突触（红点末端）
  draw.circle(P(575, 200), radius: 0.10, fill: red, stroke: none)
  // 中间神经元（红色短弧，在灰质内连接背角与腹角）
  draw.bezier(P(570, 200), P(620, 240), P(600, 210), P(610, 230), stroke: 2pt + red)
  draw.bezier(P(610, 230), P(585, 300), P(600, 265), P(590, 290), stroke: 2pt + red)
  // 运动细胞体（腹角内的红点）
  draw.circle(P(580, 305), radius: 0.13, fill: red, stroke: 1pt + black)
  // 传出纤维：自腹角经腹根至右端
  draw.bezier(P(580, 305), P(600, 380), P(700, 420), P(760, 405), stroke: 2.4pt + red)
  draw.bezier(P(760, 405), P(860, 390), P(960, 340), P(1028, 238), stroke: 2.4pt + red)
  draw.bezier(P(1028, 238), P(1050, 232), P(1065, 230), P(1080, 228), stroke: 2.4pt + red)

  // 标签
  T(P(290, 55), [感觉细胞胞体], size: 10.5pt)
  ARR(P(300, 72), P(322, 92), stroke: 0.9pt + black, scale: 0.42)
  T(P(650, 25), [中间神经元], size: 10.5pt)
  ARR(P(680, 42), P(612, 220), stroke: 0.9pt + black, scale: 0.42)
  T(P(140, 365), [传入纤维], size: 10.5pt)
  T(P(140, 395), [(例: 感觉)], size: 10.5pt)
  ARR(P(200, 340), P(228, 245), stroke: 0.9pt + black, scale: 0.42)
  T(P(680, 455), [运动细胞胞体], size: 10.5pt)
  ARR(P(660, 440), P(592, 320), stroke: 0.9pt + black, scale: 0.42)
  T(P(1050, 365), [传出纤维], size: 10.5pt)
  T(P(1050, 395), [(例: 运动)], size: 10.5pt)
  ARR(P(1060, 340), P(1032, 245), stroke: 0.9pt + black, scale: 0.42)
})
