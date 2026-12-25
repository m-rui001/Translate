// =====================================================================
// 图 3.1 —— 肺量计测得的肺容积（CeTZ 手绘矢量重绘）
// 原图：figures/fig3.1.png（1500×691 px）
// 纵轴：肺容积（mL）；横轴：时间。深栗色曲线为肺量计记录：
// 静息潮式呼吸（潮气量）、最大吸气至肺总量、最大呼气至残气量。
// 灰色竖直双箭头标出各肺容积与肺容量的范围；水平虚线为关键容积水平。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 691
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let ARROW = rgb("#d5d5d5")

#let t(x, y, body, size: 7.8pt, fill: INK, anchor: "center", weight: "regular") = {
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
// 灰色双箭头（竖直），x 固定，y0..y1
#let varrow(x, y0, y1) = {
  pl(((x, y0 + 12), (x, y1 - 12)), col: ARROW, th: 12pt)
  draw.line(P(x - 22, y0 + 45), P(x, y0), P(x + 22, y0 + 45), stroke: (paint: ARROW, thickness: 10pt))
  draw.line(P(x - 22, y1 - 45), P(x, y1), P(x + 22, y1 - 45), stroke: (paint: ARROW, thickness: 10pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 190
  let ax-y = 682
  pl(((ax-x, 18), (ax-x, ax-y), (1490, ax-y)), th: 2.4pt)
  // 纵轴刻度（0–6000 mL，步长 1000）
  let ys = ((682, "0"), (682 - 109, "1,000"), (682 - 218, "2,000"), (682 - 327, "3,000"), (682 - 436, "4,000"), (682 - 545, "5,000"), (682 - 654, "6,000"))
  for (y, s) in ys {
    pl(((ax-x - 14, y), (ax-x, y)), col: INK, th: 2pt)
    t(ax-x - 26, if y > 675 { y - 12 } else { y + 2 }, s, size: 8pt, anchor: "east")
  }
  draw.content(P(36, 350), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, weight: "bold", fill: INK)[肺容积 (mL)]))

  // ---------- 水平参考虚线（5800、2900、2400、1200 mL）----------
  for y in (50, 366, 420, 551) {
    pl(((ax-x, y), (1485, y)), col: INK, th: 1.5pt, dash: (7pt, 6pt))
  }

  // ---------- 肺量计曲线 ----------
  // 潮式呼吸（2400–2900 mL）→ 深吸气（5800）→ 深呼气（1200）→ 潮式呼吸
  // 潮式呼吸波形：在 y 均值 387、振幅 27（约 2400–2900 mL）之间振荡
  let tidal(x0, x1) = {
    let out = ()
    for i in range(calc.max(8, int((x1 - x0) / 5))) {
      let x = x0 + (x1 - x0) * i / (calc.max(8, int((x1 - x0) / 5)) - 1)
      let a = 2 * calc.pi * (x - x0) / 58
      out.push((x, 387 - 27 * calc.cos(a)))
    }
    out
  }
  let curve = (
    tidal(190, 520)
      + ((535, 330), (552, 200), (566, 120), (580, 66), (592, 50), (604, 54), (616, 105), (630, 220), (642, 380))
      + tidal(642, 690)
      + ((694, 420), (702, 500), (710, 551), (718, 500), (726, 420))
      + ((742, 440), (758, 300), (772, 180), (786, 95), (800, 50), (812, 54), (824, 105), (838, 240), (852, 380))
      + tidal(872, 940)
      + ((948, 420), (957, 500), (970, 551), (980, 500), (990, 420))
      + tidal(992, 1090)
  )
  pl(curve, col: MAR, th: 4.4pt)

  // ---------- 容积/容量灰色双箭头 ----------
  varrow(420, 366, 50)     // 补吸气量（IRV）
  varrow(245, 366, 420)    // 潮气量（TV）
  varrow(690, 420, 551)    // 补呼气量（ERV）
  varrow(690, 551, 682)    // 残气量（RV）
  varrow(1000, 50, 551)    // 肺活量（VC）
  varrow(1190, 420, 50)    // 深吸气量（IC）
  varrow(1190, 682, 420)   // 功能残气量（FRC）
  varrow(1360, 682, 50)    // 肺总量（TLC）

  // ---------- 文字标注（含短引线）----------
  t(310, 132, [吸气], size: 7.8pt)
  t(310, 168, [肺容积], size: 7.8pt)
  pl(((322, 200), (355, 222)), col: INK, th: 1.2pt)
  t(248, 468, [潮气量], size: 7.8pt)
  pl(((255, 438), (255, 448)), col: INK, th: 1.2pt)

  t(852, 505, [呼气], size: 7.8pt)
  t(852, 543, [储备], size: 7.8pt)
  t(852, 581, [容积], size: 7.8pt)
  pl(((740, 530), (772, 530)), col: INK, th: 1.2pt)

  t(852, 640, [残气], size: 7.8pt)
  t(852, 678, [容积], size: 7.8pt)
  pl(((740, 622), (772, 622)), col: INK, th: 1.2pt)

  t(920, 255, [肺活量], size: 7.8pt)
  t(920, 293, [容量], size: 7.8pt)
  pl(((962, 232), (985, 232)), col: INK, th: 1.2pt)

  t(1075, 300, [吸气], size: 7.8pt)
  t(1075, 338, [容量], size: 7.8pt)
  pl(((1138, 272), (1180, 255)), col: INK, th: 1.2pt)

  t(1080, 608, [功能性], size: 7.8pt)
  t(1080, 646, [残气量], size: 7.8pt)
  pl(((1262, 590), (1300, 590)), col: INK, th: 1.2pt)

  t(1415, 210, [肺总量], size: 7.8pt)
  t(1415, 248, [容量], size: 7.8pt)
  pl(((1340, 240), (1372, 240)), col: INK, th: 1.2pt)
})
