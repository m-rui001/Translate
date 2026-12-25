// =====================================================================
// 图 8.2 —— 气体从肺泡向毛细血管的转移（CeTZ 手绘矢量重绘）
// 原图：figures/fig8.2.png（1500×1439 px）
// 横轴：血液在毛细血管中通过的时间（秒，0–0.75）；纵轴：分压。
// 水平虚线为肺泡分压。N₂O 迅速平衡（灌注限制）；正常 O₂ 约 0.25 秒达平衡；
// 异常 O₂（弥散受限）在 0.75 秒内仍不能平衡；CO 上升极慢（弥散限制）。
// 左下棕色箭头为静脉血 PO₂ 起点；顶部为肺泡–毛细血管示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1439
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let TAN = rgb("#8f6a4a")
#let CAP = rgb("#b9a3a3")

#let t(x, y, body, size: 11pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt, dash: none) = {
  let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}
#let cr(pts, n: 14) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < pts.len() { pts.at(i + 2) } else { pts.at(i + 1) }
    for k in range(n) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * s + (2 * a0 - 5 * a1 + 4 * a2 - a3) * s2 + (-a0 + 3 * a1 - 3 * a2 + a3) * s3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.at(pts.len() - 1))
  out
}
#let arw(a, b, col: INK, th: 1.6pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: col, thickness: th), mark: (end: (symbol: ">", fill: col)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 397
  let ax-y = 1190
  let ax-right = 1430
  let ax-top = 356
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.4pt)

  // 横轴刻度（时间，秒）：0、0.25、0.50、0.75
  let xt = ((398, "0"), (726, "0.25"), (1093, "0.50"), (1418, "0.75"))
  for (x, s) in xt {
    pl(((x, ax-y - 24), (x, ax-y + 24)), th: 1.2pt)
    t(x, ax-y + 78, s, size: 12.5pt)
  }
  // 纵轴刻度（分压，无数字，仅刻度线）
  for y in (566, 780, 984) {
    pl(((ax-x - 22, y), (ax-x + 22, y)), th: 1.2pt)
  }

  // ---------- 轴标题 ----------
  draw.content(P(290, 780), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 13.5pt, weight: "bold", fill: INK)[部分压力]))
  t(910, 1305, [毛细血管通过时间], size: 14pt, weight: "bold")
  t(910, 1385, [(秒)], size: 14pt, weight: "bold")

  // ---------- 肺泡水平虚线与相关标注 ----------
  pl(((ax-x, 356), (1430, 356)), col: INK, th: 2pt, dash: (6pt, 7pt))
  t(250, 356, [肺泡], size: 12.5pt)
  arw((352, 356), (392, 356), col: INK, th: 3pt)
  t(450, 135, [开始], size: 12.5pt)
  t(450, 190, [毛细血管], size: 12.5pt)
  arw((400, 228), (400, 342), col: INK, th: 3pt)
  t(1370, 135, [结束], size: 12.5pt)
  t(1370, 190, [毛细血管], size: 12.5pt)
  arw((1428, 228), (1428, 342), col: INK, th: 3pt)

  // ---------- 静脉 PO2 起点（棕色箭头）----------
  t(130, 862, [Venous PO#sub[2]], size: 12.5pt, fill: TAN)
  draw.line(P(15, 900), P(220, 900), stroke: (paint: TAN, thickness: 4pt), mark: (end: (symbol: ">", fill: TAN)))

  // ---------- 顶部肺泡–毛细血管示意 ----------
  // 肺泡囊（灰色，上方细颈）
  let sac = ((780, 105), (770, 155), (792, 195), (840, 220), (900, 228), (960, 220), (1010, 195), (1032, 155), (1020, 105), (985, 115), (890, 125), (820, 118))
  draw.line(..cr(sac, n: 10).map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: INK, thickness: 3pt), fill: rgb("#c4c4c4"))
  // 上方细颈
  draw.rect(P(895, 20), P(935, 120), fill: rgb("#c4c4c4"), stroke: 3pt + INK)
  // 毛细血管（浅棕红色管腔）
  let tube = ()
  for i in range(51) {
    let x = 705 + 370 * i / 50
    let y = 250 + 22 * calc.sin(calc.pi * (x - 705) / 370)
    tube.push((x, y))
  }
  draw.line(..tube.map(p => P(p.at(0), p.at(1))), stroke: (paint: CAP, thickness: 22pt, cap: "round"))
  draw.line(..tube.map(p => P(p.at(0), p.at(1))), stroke: (paint: TAN, thickness: 2.5pt))
  // 红细胞（小椭圆，沿管道分布）
  for x in (730, 780, 835, 890, 945, 1000, 1050) {
    let y = 250 + 22 * calc.sin(calc.pi * (x - 705) / 370)
    draw.circle(P(x, y), radius: 9 * u, fill: MAR, stroke: none)
  }

  // ---------- 四条气体转移曲线 ----------
  // N2O：极快达平衡（灌注限制）
  let n2o = ((397, 860), (405, 800), (415, 640), (430, 500), (450, 430), (475, 392), (510, 372), (560, 363), (640, 358), (900, 356), (1430, 356))
  pl(cr(n2o, n: 14), col: MAR, th: 5pt)
  // O2（正常）：约 0.25 s 达平衡
  let o2n = ((397, 858), (430, 780), (470, 690), (520, 590), (580, 500), (640, 430), (700, 390), (760, 373), (860, 362), (1000, 357), (1430, 356))
  pl(cr(o2n, n: 14), col: MAR, th: 5pt)
  // O2（异常）：弥散受限，0.75 s 仍未达平衡
  let o2a = ((397, 860), (450, 845), (520, 820), (600, 795), (700, 745), (800, 695), (1000, 600), (1200, 505), (1350, 432), (1430, 390))
  pl(cr(o2a, n: 14), col: MAR, th: 5pt)
  // CO：近似线性、极缓上升
  let co = ((397, 1190), (480, 1182), (640, 1176), (800, 1169), (960, 1161), (1120, 1154), (1280, 1146), (1430, 1138))
  pl(cr(co, n: 14), col: MAR, th: 5pt)

  // ---------- 曲线与区域标注 ----------
  t(555, 448, [N#sub[2]O], size: 10.5pt)
  t(745, 475, [O#sub[2] (normal)], size: 10.5pt)
  t(1120, 722, [O#sub[2] (Abnormal)], size: 10.5pt)
  t(1400, 1110, [CO], size: 10.5pt)
  t(720, 328, [灌注限制], size: 13pt, fill: TAN)
  t(1340, 1058, [弥散限制], size: 13pt, fill: TAN)
})
