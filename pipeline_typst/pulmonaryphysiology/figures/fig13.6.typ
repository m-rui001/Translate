// =====================================================================
// 图 13.6 —— 通气、血流与 V/Q 的分布（CeTZ 手绘矢量重绘）
// 原图：figures/fig13.6.png（1500×1065 px）
// 横轴：肋间位置（底部为第 5 肋，顶部为第 0 肋）；
// 左纵轴：血流（L/min % 肺容积）——棕色递减曲线；
// 右纵轴：通气/血流比（V_A/Q）——深栗色带数据点曲线（浅灰粉色曲线为通气）。
// 血流由肺底向肺尖下降更快，故 V/Q 从肺底的 <1 升至肺尖的 >3。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1065
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let TAN = rgb("#8f6a4a")
#let PINK = rgb("#b9a3a3")
#let GRAY = rgb("#777777")

#let t(x, y, body, size: 11pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt, dash: none) = {
  let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}
#let cr(pts, n: 12) = {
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

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-l = 208
  let ax-r = 1315
  let ax-y = 889
  pl(((ax-l, 41), (ax-l, ax-y), (ax-r, ax-y)), th: 1.4pt)
  pl(((ax-r, 96), (ax-r, ax-y)), th: 1.4pt)

  // 左纵轴刻度（血流，L/min % 肺容积）：0–0.15
  let yl = ((889, "0"), (609, ".05"), (325, ".10"), (41, ".15"))
  for (y, s) in yl {
    pl(((ax-l - 18, y), (ax-l + 18, y)), th: 1.2pt)
    t(ax-l - 35, y + 4, s, size: 13pt, anchor: "east")
  }
  // 右纵轴刻度（V_A/Q）：0–3
  let yr = ((885, "0"), (622, "1"), (359, "2"), (96, "3"))
  for (y, s) in yr {
    pl(((ax-r - 18, y), (ax-r + 18, y)), th: 1.2pt)
    t(ax-r + 32, y + 4, s, size: 13pt, anchor: "west")
  }
  // 横轴刻度（肋间）：5,4,3,2
  let xt = ((441, "5"), (652, "4"), (869, "3"), (1080, "2"))
  for (x, s) in xt {
    pl(((x, ax-y - 34), (x, ax-y)), th: 1.2pt)
    t(x, ax-y + 66, s, size: 15pt)
  }

  // ---------- 轴标题 ----------
  draw.content(P(48, 520), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 12.5pt, weight: "bold", fill: INK)[L/分钟占肺容积 %]))
  draw.content(P(1445, 440), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 12.5pt, weight: "bold", fill: INK)[通气/血流比]))
  t(660, 1015, [肋骨编号], size: 12pt, weight: "bold")
  t(280, 830, [底部], size: 11pt, fill: GRAY)
  t(1255, 830, [顶部], size: 11pt, fill: GRAY)

  // ---------- 三条曲线 ----------
  // 血流（棕色）：肺底高、肺尖低
  let blood = ((350, 305), (450, 383), (550, 444), (650, 501), (750, 559), (850, 613), (950, 675), (1050, 733), (1150, 790), (1235, 845))
  pl(cr(blood, n: 12), col: TAN, th: 4.2pt)
  // 通气（浅灰粉）：自肺底向肺尖缓慢下降
  let vent = ((350, 505), (450, 552), (550, 572), (650, 589), (750, 602), (850, 612), (950, 628), (1050, 652), (1150, 675), (1230, 692))
  pl(cr(vent, n: 12), col: PINK, th: 4.2pt)
  // V/Q 比（深栗色）：带 9 个数据点
  let vq = ((318, 734), (380, 724), (460, 715), (540, 705), (620, 692), (700, 675), (780, 653), (860, 624), (900, 598), (940, 570), (1020, 486), (1060, 401), (1100, 328), (1140, 191), (1185, 35))
  pl(cr(vq, n: 14), col: MAR, th: 4.4pt)
  let dots = ((318, 734), (441, 719), (546, 704), (652, 688), (758, 661), (869, 620), (975, 543), (1080, 380), (1185, 35))
  for (x, y) in dots {
    draw.circle(P(x, y), radius: 16 * u, fill: MAR, stroke: none)
  }

  // ---------- 图内文字 ----------
  t(405, 285, [血流], size: 11pt, fill: TAN)
  t(380, 478, [通气], size: 11pt, fill: rgb("#b0a0a0"))
  t(1075, 105, [V#sub[一个]/Q], size: 11pt, fill: MAR, anchor: "east")
})
