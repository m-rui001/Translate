// =====================================================================
// 图 8.3 —— 噬菌体的结构与生活史（Structure & Life Cycle of a Bacteriophage）
// 原图：figures/fig_8.3.png（1503×933）
// 黄色杆状细菌（倾斜）被大量紫色蛋白外壳、红色 DNA 的噬菌体感染；
// 右下为裂解释放的新噬菌体。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1503
#let H = 933
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, circle, ln, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 1.65pt, lang: "zh", region: "cn")

#let purple = rgb("#8a1a8a")
#let redc = rgb("#e01010")
#let bactc = rgb("#f8f6a0")
#let bactd = rgb("#a8a820")

// 以细菌中心 (740,455) 旋转 -25° 的局部坐标变换
#let th = -25deg
#let cs = calc.cos(th)
#let sn = calc.sin(th)
#let rp(px, py) = {
  let dx = px - 740
  let dy = py - 455
  (740 + dx * cs - dy * sn, 455 + dx * sn + dy * cs)
}

// 噬菌体图标（局部坐标，头部朝上、尾丝朝下）
#let phage(cx, cy, ang: 0deg, s: 1.0) = {
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  let tr(x, y) = (cx + (x * ca - y * sa) * s, cy + (x * sa + y * ca) * s)
  // 头部（六边形）
  let head = ()
  for i in range(6) {
    let a = -90deg + i * 60deg
    head.push(tr(22 * calc.cos(a), 22 * calc.sin(a)))
  }
  poly(head, fill: white, stroke: st(purple, 3.4pt), close: true)
  // 红色 DNA（头部内三叶小曲线）
  let dpts = ((tr(-6, -6)), (tr(0, -14)), (tr(6, -4)), (tr(2, 8)), (tr(-7, 6)), (tr(-2, -2)))
  poly(dpts, stroke: st(redc, 2.4pt))
  // 尾管（两条短竖线）
  let a1 = tr(-5, 19); let b1 = tr(-5, 40)
  let a2 = tr(5, 19); let b2 = tr(5, 40)
  ln(a1, b1, stroke: st(purple, 3pt))
  ln(a2, b2, stroke: st(purple, 3pt))
  // 尾丝（四条斜线）
  for (x0, x1) in ((-5, -18), (-2, -8), (2, 8), (5, 18)) {
    ln(tr(x0, 40), tr(x1, 60), stroke: st(purple, 2.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  draw.content(P(750, 35), anchor: "center", text(size: 8.23pt, weight: "bold")[
    Structure & Life Cycle of a #text(style: "italic")[噬菌体]
  ])
  draw.content(P(750, 120), anchor: "center", text(size: 7.81pt, weight: "bold")[
    (#text(style: "italic")[噬菌体，或细菌病毒])
  ])

  // ---------------- 细菌（倾斜胶囊） ----------------
  let cap = ()
  for i in range(13) {
    let a = -90deg + i * 180deg / 12
    cap.push(rp(230 + 140 * calc.cos(a), 140 * calc.sin(a)))
  }
  for i in range(13) {
    let a = 90deg + i * 180deg / 12
    cap.push(rp(-230 + 140 * calc.cos(a), 140 * calc.sin(a)))
  }
  poly(cap, fill: bactc, stroke: st(bactd, 7pt), close: true)

  // 裂解开口（右下边缘）
  curve(((748, 570), (770, 595), (800, 622), (822, 650), (850, 668), (866, 630)),
        stroke: st(bactd, 7pt))
  poly(((760, 588), (850, 620), (835, 665), (775, 625)), fill: white, stroke: none)

  // ---------------- 噬菌体分布 ----------------
  // 菌体内（按原图位置近似）
  let inside = ((580, 355, -25deg), (695, 375, -25deg), (762, 398, -25deg),
                (845, 345, -25deg), (935, 318, -25deg), (1035, 342, -25deg),
                (778, 456, -25deg), (878, 446, -25deg), (1025, 422, -25deg),
                (690, 522, -25deg), (612, 556, -25deg), (800, 535, -25deg),
                (745, 630, -25deg), (692, 648, -25deg), (862, 592, -25deg),
                (902, 655, -25deg))
  for (x, y, a) in inside { phage(x, y, ang: a, s: 1.0) }
  // 菌体外（裂解释放）
  let outside = ((750, 780, 15deg), (840, 830, -30deg), (882, 752, 0deg),
                 (962, 800, 10deg), (1022, 860, -25deg), (1090, 762, 0deg),
                 (1038, 822, -15deg), (585, 362, -25deg))
  for (x, y, a) in outside { phage(x, y, ang: a, s: 1.0) }

  // ---------------- 标注 ----------------
  draw.content(P(120, 275), anchor: "north-west", text(size: 7.81pt, weight: "bold")[
    phage (#text(fill: redc)[DNA] inside \ a #text(fill: purple)[蛋白质] coat)
  ])
  txt(1080, 255, [细菌], size: 7.61pt, weight: "bold", anchor: "west")
  txt(1078, 500, [感染，\时间], size: 7.61pt, weight: "bold", anchor: "west")
  draw.content(P(265, 775), anchor: "north-west", text(size: 8.23pt, weight: "bold", style: "italic")[
    lysis, release \ of new phage
  ])
})
