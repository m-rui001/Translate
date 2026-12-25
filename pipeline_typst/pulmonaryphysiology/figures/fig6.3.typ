// =====================================================================
// 图 6.3 —— 典型正常流量–容积环（CeTZ 手绘矢量重绘）
// 原图：figures/fig6.3.png（1500×1407 px）
// 横轴：肺容积（L，自肺总量 TLC 至残气量 RV）；纵轴：流量（L/sec）。
// 上方为呼气相（先陡升至呼气峰流量，再近似线性下降至 0），
// 下方为吸气相（近似半圆，最大吸气流速约 −7 L/sec）。
// FVC 箭头标示用力肺活量；点线箭头表示环路方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1407
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let GRAY = rgb("#8a8a8a")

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
#let arw(a, b, col: INK, th: 2.4pt, dash: none) = {
  let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st, mark: (end: (symbol: ">", fill: col)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 371
  let ax-y = 779
  let ax-right = 1100
  let ax-top = 55
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.8pt)

  // 横轴刻度（容积，L）：2、4、6
  let xt = ((613, "2"), (855, "4"), (1097, "6"))
  for (x, s) in xt {
    pl(((x, ax-y - 22), (x, ax-y + 22)), th: 1.6pt)
    t(x, ax-y + 74, s, size: 12.5pt)
  }
  // 纵轴刻度（流量，L/sec）：12…−10
  let yt = ((55, "12"), (175, "10"), (296, "8"), (417, "6"), (538, "4"), (659, "2"), (779, "0"), (900, "−2"), (1021, "−4"), (1142, "−6"), (1263, "−8"), (1383, "−10"))
  for (y, s) in yt {
    pl(((ax-x - 22, y), (ax-x + 22, y)), th: 1.6pt)
    t(ax-x - 45, y + 4, s, size: 12.5pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(55, 640), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 14pt, weight: "bold", fill: INK)[流量 (L/s)]))
  t(1270, 779, [容积 (L)], size: 14pt, weight: "bold")

  // ---------- 流量–容积环 ----------
  let exp = (
    (371, 779), (378, 650), (386, 500), (398, 330), (412, 190), (428, 100),
    (442, 72), (480, 125), (540, 200), (620, 300), (700, 400), (780, 490),
    (860, 570), (940, 650), (1010, 720), (1050, 765), (1057, 778),
  )
  let insp = (
    (1057, 778), (1062, 830), (1063, 900), (1050, 990), (1020, 1075),
    (960, 1140), (880, 1185), (780, 1205), (680, 1195), (580, 1150),
    (490, 1070), (420, 980), (385, 880), (371, 779),
  )
  pl(cr(exp, n: 14), col: MAR, th: 8pt)
  pl(cr(insp, n: 14), col: MAR, th: 8pt)

  // ---------- 左右大括号与相标签 ----------
  // 呼气大括号（y=95..745）
  pl(((262, 95), (240, 95), (228, 150), (228, 380), (200, 420), (228, 460), (228, 690), (240, 745), (262, 745)), col: INK, th: 8pt)
  // 吸气大括号（y=815..1240）
  pl(((262, 815), (240, 815), (228, 860), (228, 990), (200, 1028), (228, 1066), (228, 1195), (240, 1240), (262, 1240)), col: INK, th: 8pt)
  draw.content(P(120, 410), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 13.5pt, weight: "bold", fill: INK)[呼气]))
  draw.content(P(120, 1025), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 13.5pt, weight: "bold", fill: INK)[吸气]))

  // ---------- 注释与方向箭头 ----------
  t(760, 32, [呼气峰值流量], size: 13pt)
  arw((640, 55), (462, 68), col: INK, th: 3pt)
  t(800, 355, [正常], size: 13.5pt, weight: "bold", fill: MAR)

  // FVC 水平双箭头
  pl(((424, 772), (952, 772)), col: INK, th: 3pt)
  arw((448, 772), (418, 772), col: INK, th: 3pt)
  arw((928, 772), (960, 772), col: INK, th: 3pt)
  t(720, 718, [FVC], size: 11.5pt)

  t(520, 905, [TLC], size: 13pt)
  arw((452, 862), (380, 793), col: INK, th: 3pt)
  t(1000, 905, [RV], size: 13pt)
  arw((978, 878), (1044, 798), col: INK, th: 3pt)

  // 点线方向箭头
  arw((425, 515), (425, 330), col: INK, th: 3pt, dash: (4pt, 5pt))
  arw((575, 365), (668, 462), col: INK, th: 3pt, dash: (4pt, 5pt))
  arw((595, 1078), (700, 1170), col: INK, th: 3pt, dash: (4pt, 5pt))
  arw((985, 1005), (862, 1140), col: INK, th: 3pt, dash: (4pt, 5pt))
})
