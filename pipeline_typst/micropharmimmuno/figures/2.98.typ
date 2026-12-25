// =====================================================================
// 图 2.98 —— 细菌荚膜的致病作用：(a) 荚膜染色显微照片（示意近似）；
//             (b) 荚膜抗原与抗体结合、被吞噬细胞识别；
//             (c) 蛋白酶分解抗体，细菌逃避免疫清除
// 原图：2.98.png（720×248）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 720
#let H = 248
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let capc = rgb("#c8e8f4")
#let cap-d = rgb("#4a9ac8")
#let cellc = rgb("#5a8ae0")
#let cell-d = rgb("#2a4a9a")
#let antigen = rgb("#f0e070")
#let antigen-d = rgb("#a89020")
#let ab = rgb("#3ab8c8")
#let ab-d = rgb("#1a7a88")
#let phago = rgb("#f8d8b0")
#let phago-d = rgb("#d8a060")
#let nucp = rgb("#9a5ab8")
#let prot = rgb("#3a8ac8")
#let prot-d = rgb("#1a5a98")

// 带荚膜细菌（中心 cxy，倾角 rot）
#let capsuled(cx, cy, rot: -18deg, s: 1.0) = {
  let a = rot / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  // 荚膜（外层浅蓝椭圆）
  let p1 = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    rp(62 * s * calc.cos(t), 38 * s * calc.sin(t))
  })
  curve(p1, fill: rgb("#d4eef8"), stroke: none, close: true)
  curve(p1, stroke: st(cap-d, 2pt))
  // 荚膜内浅色高光
  let p2 = range(20).map(i => {
    let t = i / 20 * 2 * calc.pi
    rp(50 * s * calc.cos(t), 28 * s * calc.sin(t))
  })
  curve(p2, fill: capc, stroke: none, close: true)
  // 菌体（内层深蓝椭圆）
  let p3 = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    rp(32 * s * calc.cos(t), 17 * s * calc.sin(t))
  })
  curve(p3, fill: cellc, stroke: st(cell-d, 2pt), close: true)
  // 表面抗原（黄色小圆，沿荚膜表面）
  for i in range(6) {
    let t = i * 60deg + 20deg
    let q = rp(62 * s * calc.cos(t), 38 * s * calc.sin(t))
    circle(q.at(0), q.at(1), 5.4 * s, fill: antigen, stroke: st(antigen-d, 1.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 荚膜染色显微照片（示意）=================
  draw.rect(P(0, 0), P(256, 226), fill: rgb("#c4cac4"), stroke: none)
  // 背景脏污斑驳
  for i in range(80) {
    let x = calc.rem(i * 37.3, 254)
    let y = calc.rem(i * 23.7, 224)
    let gg = 180 + calc.rem(i, 4) * 6
    circle(x, y, 4 + calc.rem(i * 0.13, 1) * 6, fill: rgb(gg, gg, gg), stroke: none)
  }
  // 非荚膜的暗色小杆（顶部）
  for (x, y) in ((124, 16), (128, 26), (126, 34)) {
    circle(x, y, 4, fill: rgb("#4a544e"), stroke: none)
  }
  // 有荚膜的细菌：白色光晕 + 中央暗色杆
  for (cx, cy, rot) in ((42, 118, -15deg), (128, 134, 30deg), (192, 136, -10deg)) {
    let a = rot / 1rad
    let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
    let halo = range(20).map(i => {
      let t = i / 20 * 2 * calc.pi
      rp(42 * calc.cos(t), 30 * calc.sin(t))
    })
    curve(halo, fill: rgb("#eceee8"), stroke: none, close: true)
    // 中央暗色小杆
    let rod = range(14).map(i => {
      let t = i / 14 * 2 * calc.pi
      rp(12 * calc.cos(t), 5 * calc.sin(t))
    })
    curve(rod, fill: rgb("#4a544e"), stroke: none, close: true)
  }
  txt(0, 8, [无荚膜], size: 8.4pt, anchor: "west")
  txt(0, 22, [细菌], size: 8.4pt, anchor: "west")
  draw.line(P(114, 30), P(124, 20), stroke: st(ink, 1.2pt))
  txt(146, 66, [荚膜], size: 8.4pt, anchor: "west")
  draw.line(P(178, 76), P(208, 112), stroke: st(ink, 1.2pt))
  txt(114, 240, [(a)], size: 8.8pt)

  // ================= (b) 抗体结合荚膜抗原 =================
  capsuled(352, 82, rot: -20deg, s: 0.92)
  // 绿色抗体（Y）结合在下方抗原上
  let ay = 148
  let cx = 372
  let cy = ay
  // 茎（向下连接吞噬细胞）
  draw.line(P(cx, cy), P(cx, cy + 20), stroke: st(ab-d, 6pt))
  draw.line(P(cx, cy), P(cx, cy + 20), stroke: st(ab, 3.6pt))
  // 两臂（向上张开）
  draw.line(P(cx, cy), P(cx - 18, cy - 16), stroke: st(ab-d, 6pt))
  draw.line(P(cx, cy), P(cx - 18, cy - 16), stroke: st(ab, 3.6pt))
  draw.line(P(cx, cy), P(cx + 18, cy - 16), stroke: st(ab-d, 6pt))
  draw.line(P(cx, cy), P(cx + 18, cy - 16), stroke: st(ab, 3.6pt))
  // 吞噬细胞（右下橙圆 + 紫核）
  circle(500, 176, 44, fill: phago, stroke: st(phago-d, 2pt))
  circle(508, 180, 16, fill: nucp, stroke: st(rgb("#6a3a88"), 1.4pt))
  // 吞噬细胞表面受体（承接抗体茎）
  draw.line(P(478, 152), P(472, 160), stroke: st(phago-d, 5pt))
  // 标注
  txt(272, 28, [细菌的], size: 8.2pt)
  txt(272, 42, [细胞], size: 8.2pt)
  draw.line(P(310, 38), P(338, 66), stroke: st(ink, 1.2pt))
  txt(390, 24, [荚膜], size: 8.2pt)
  draw.line(P(404, 32), P(388, 50), stroke: st(ink, 1.2pt))
  txt(408, 92, [抗原], size: 8.2pt, anchor: "west")
  draw.line(P(404, 96), P(382, 96), stroke: st(ink, 1.2pt))
  txt(322, 156, [抗体], size: 8.2pt, anchor: "east")
  draw.line(P(326, 162), P(360, 160), stroke: st(ink, 1.2pt))
  txt(362, 202, [吞噬], size: 8.2pt, anchor: "east")
  txt(362, 216, [细胞], size: 8.2pt, anchor: "east")
  draw.line(P(366, 208), P(462, 190), stroke: st(ink, 1.2pt))
  txt(400, 240, [(b)], size: 8.8pt)

  // ================= (c) 蛋白酶分解抗体 → 逃避吞噬 =================
  capsuled(610, 96, rot: -8deg, s: 0.92)
  // 蛋白酶（蓝色箭头形 / 折角）位于右侧，夹住并分解抗体
  let pv = ((684, 82), (706, 96), (684, 110))
  curve(pv, stroke: st(prot-d, 11pt))
  curve(pv, stroke: st(prot, 7pt))
  // 被分解的抗体碎片（青绿色小圆/短棒）
  for (x, y, r, rot) in ((676, 84, 4, 0), (680, 104, 3.6, 0), (672, 66, 3.4, 0), (660, 82, 4, 0),
                          (664, 112, 3.4, 0), (648, 70, 3.2, 0), (646, 100, 3.4, 0)) {
    circle(x, y, r, fill: ab, stroke: st(ab-d, 1.2pt))
  }
  // 标注
  txt(490, 28, [细菌的], size: 8.2pt)
  txt(490, 42, [细胞], size: 8.2pt)
  draw.line(P(540, 38), P(584, 76), stroke: st(ink, 1.2pt))
  txt(520, 186, [荚膜], size: 8.2pt)
  draw.line(P(562, 184), P(584, 128), stroke: st(ink, 1.2pt))
  txt(612, 190, [抗原], size: 8.2pt)
  draw.line(P(640, 182), P(650, 128), stroke: st(ink, 1.2pt))
  txt(664, 48, [蛋白酶], size: 8.2pt, anchor: "east")
  draw.line(P(670, 54), P(692, 86), stroke: st(ink, 1.2pt))
  txt(642, 170, [分解的], size: 8.2pt, anchor: "west")
  txt(642, 184, [抗体], size: 8.2pt, anchor: "west")
  draw.line(P(640, 176), P(668, 108), stroke: st(ink, 1.2pt))
  draw.line(P(640, 184), P(654, 74), stroke: st(ink, 1.2pt))
  txt(662, 240, [(c)], size: 8.8pt)
})
