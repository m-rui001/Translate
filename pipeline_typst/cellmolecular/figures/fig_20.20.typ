// =====================================================================
// 图 20.20 —— 从 RNA 世界到 DNA 世界（From an RNA to a DNA World）
// 原图：figures/fig_20.20.png（1181×1019）
// 上：RNA/蛋白质系统（原始核酶自催化 + 原始酶，进化出更专一的衔接 RNA）；
// 中：evolution 粗箭头；
// 下：蛋白质酶演化出合成与转录 DNA 的功能（DNA → 转录 → RNA → 翻译 → 蛋白质），
//     配以复制/转录酶、翻译酶的反馈弧线箭头。
// 全部文字逐项保留，蓝色 = RNA/核酶，绿色 = 蛋白质/酶。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1181
#let H = 1019
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, circle, ln, arr, poly, curve, txt, u, ellipse) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u, k.ellipse)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.66pt, lang: "zh", region: "cn")

#let bblue = rgb("#1212e0")
#let ggreen = rgb("#178a2a")
#let dash-st = st(ink, 4.5pt, dash: (9pt, 7pt))

// 蓝色核酶折线（局部坐标，中心 cx,cy，缩放 s）
#let ribo-blob(cx, cy, s) = {
  let T(x, y) = (cx + x * s, cy + y * s)
  let pts = ((-10, -52), (18, -62), (32, -40), (22, -12), (40, 10), (18, 34),
             (30, 58), (55, 74), (42, 108), (12, 110), (4, 82), (-18, 64),
             (-12, 28), (-30, 4), (-12, -22), (-10, -52))
  let q = ()
  for p in pts { q.push(T(p.at(0), p.at(1))) }
  poly(q, stroke: st(bblue, 4pt))
  let arcs = (
    ((-4, -12), (10, 0), (6, 22), (-12, 26)),
    ((20, 58), (36, 64), (30, 86), (15, 88)),
  )
  for a in arcs {
    let qq = ()
    for p in a { qq.push(T(p.at(0), p.at(1))) }
    curve(qq, stroke: st(bblue, 3.8pt))
  }
}

// 绿色酶折线（局部坐标）
#let enz-blob(cx, cy, s) = {
  let T(x, y) = (cx + x * s, cy + y * s)
  let pts = ((-8, -30), (20, -45), (46, -28), (54, 2), (32, 22), (55, 46),
             (42, 74), (10, 78), (-10, 58), (-28, 66), (-38, 40), (-20, 18),
             (-32, -8), (-8, -30))
  let q = ()
  for p in pts { q.push(T(p.at(0), p.at(1))) }
  poly(q, stroke: st(ggreen, 4pt))
  let arcs = (
    ((-2, -15), (22, -2), (18, 24), (0, 32)),
    ((18, 42), (38, 48), (34, 66), (12, 64)),
  )
  for a in arcs {
    let qq = ()
    for p in a { qq.push(T(p.at(0), p.at(1))) }
    curve(qq, stroke: st(ggreen, 3.8pt))
  }
}

// DNA 双螺旋（垂直，中心 x，上下 y0..y1）
#let dna(x, y0, y1, hw: 26, n: 10) = {
  for ph in (0, 1.5708) {
    let q = ()
    for t in range(41) {
      let s = t / 40
      let y = y0 + (y1 - y0) * s
      q.push((x + hw * calc.sin(s * n * 3.14159 + ph + 5 * 3.14159), y))
    }
    poly(q, stroke: st(ink, 2.4pt))
  }
  for i in range(n * 2) {
    let s = (i + 0.5) / (n * 2)
    let y = y0 + (y1 - y0) * s
    let dx = hw * calc.sin(s * n * 3.14159 + 5 * 3.14159)
    ln((x - dx, y), (x + dx, y), stroke: st(ink, 1.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(590, 46, [从RNA世界到DNA世界], size: 13.78pt, weight: "bold")

  // ================= 上椭圆：RNA/蛋白质系统 =================
  ellipse(400, 300, 390, 215, fill: none, stroke: dash-st)
  // 环状自催化箭头
  curve(((240, 330), (195, 280), (210, 220), (280, 200), (345, 208)), stroke: st(ink, 4.5pt))
  arr((330, 205), (358, 218), col: ink, t: 4.5pt, scale: 0.62)
  curve(((195, 340), (190, 400), (240, 455), (330, 458)), stroke: st(ink, 4.5pt))
  arr((312, 457), (342, 452), col: ink, t: 4.5pt, scale: 0.62)
  // 核酶 + 酶
  ribo-blob(345, 270, 1.0)
  enz-blob(625, 278, 1.0)
  // 双向弧箭头
  curve(((410, 292), (480, 258), (560, 262), (610, 274)), stroke: st(ink, 4pt))
  arr((598, 272), (624, 282), col: ink, t: 4pt, scale: 0.6)
  curve(((640, 338), (580, 372), (490, 376), (408, 350)), stroke: st(ink, 4pt))
  arr((422, 354), (396, 346), col: ink, t: 4pt, scale: 0.6)

  // 右侧说明
  txt(810, 272, [基于 RNA/蛋白质的], size: 8.42pt, weight: "bold", anchor: "west")
  txt(810, 314, [系统：进化], size: 8.42pt, weight: "bold", anchor: "west")
  txt(810, 356, [具有……的适配子RNA], size: 8.42pt, weight: "bold", anchor: "west")
  txt(810, 398, [更高的特异性], size: 8.42pt, weight: "bold", anchor: "west")

  // ================= 中间 evolution 粗箭头 =================
  ln((455, 530), (455, 578), stroke: st(ink, 7pt))
  arr((455, 572), (455, 602), col: ink, t: 7pt, scale: 0.8)
  txt(500, 566, [演化], size: 9.57pt, weight: "bold", anchor: "west")

  // ================= 下椭圆：DNA 世界 =================
  ellipse(400, 830, 385, 178, fill: none, stroke: dash-st)
  // 上弧反馈（复制与转录酶）
  curve(((120, 712), (300, 676), (560, 676), (710, 710)), stroke: st(ink, 3.2pt))
  arr((126, 712), (100, 720), col: ink, t: 3.2pt, scale: 0.55)
  txt(400, 676, [复制酶], size: 6.89pt, weight: "bold")
  txt(400, 698, [和转录], size: 6.89pt, weight: "bold")
  // DNA 双螺旋
  dna(95, 720, 910, hw: 26, n: 5)
  // 核酶与酶
  ribo-blob(405, 820, 1.0)
  enz-blob(700, 820, 1.0)
  // 转录粗箭头：DNA → 核酶
  ln((140, 820), (318, 820), stroke: st(ink, 7pt))
  arr((310, 820), (345, 820), col: ink, t: 7pt, scale: 0.8)
  txt(250, 786, [转录], size: 8.04pt, weight: "bold")
  // 翻译粗箭头：核酶 → 酶
  ln((465, 820), (625, 820), stroke: st(ink, 7pt))
  arr((618, 820), (652, 820), col: ink, t: 7pt, scale: 0.8)
  txt(555, 786, [翻译], size: 8.04pt, weight: "bold")
  // 下弧反馈（翻译酶：酶 → 核酶）
  curve(((680, 892), (560, 932), (450, 928), (360, 888)), stroke: st(ink, 3.2pt))
  arr((372, 892), (348, 880), col: ink, t: 3.2pt, scale: 0.55)
  txt(520, 952, [……的酶], size: 6.89pt, weight: "bold")
  txt(520, 976, [翻译], size: 6.89pt, weight: "bold")

  // 右下说明
  txt(800, 650, [蛋白质的进化], size: 8.42pt, weight: "bold", anchor: "west")
  txt(800, 700, [用于合成的酶], size: 8.42pt, weight: "bold", anchor: "west")
  txt(800, 750, [并转录DNA，], size: 8.42pt, weight: "bold", anchor: "west")
  txt(800, 800, [导致现代细胞的形成], size: 8.42pt, weight: "bold", anchor: "west")
})
