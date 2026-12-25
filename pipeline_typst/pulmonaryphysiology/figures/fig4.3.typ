// =====================================================================
// 图 4.3 —— 肺容积、顺应性与通气分布的相互关系（CeTZ 手绘矢量重绘）
// 原图：figures/fig4.3.png（1500×1677 px）
// 左侧：肺内胸膜腔内压梯度（肺尖约 −10 cm 水柱 → 肺底约 −2.5 cm 水柱）；
// 右侧：肺顺应性曲线（横轴：肺周围压 cm 水柱；纵轴：肺容积 %）。
// 两条黑线把肺尖、肺底的跨壁压映射到同一条 S 形顺应性曲线上：
// 肺底位于曲线较陡段，静息时已被牵开较多，吸气时更容易被充气。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1677
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let LUNG = rgb("#cdb5b5")
#let TAN = rgb("#8f6a4a")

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

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 右侧坐标轴 ----------
  let ax-x = 1190
  let ax-y = 1420
  let ax-right = 1190
  let ax-top = 580
  pl(((90, ax-y), (ax-x, ax-y), (ax-x, ax-top)), th: 1.6pt)

  // 横轴刻度（肺周围压，cm 水柱）：10, 0, −10, −20, −30
  let xt = ((101, "10"), (371, "0"), (640, "−10"), (916, "−20"), (1193, "−30"))
  for (x, s) in xt {
    pl(((x, ax-y - 22), (x, ax-y + 22)), th: 1.4pt)
    t(x, ax-y + 75, s, size: 16pt)
  }
  // 纵轴刻度（肺容积 %）：0, 50, 100
  let yt = ((1420, "0%"), (1002, "50%"), (586, "100%"))
  for (y, s) in yt {
    pl(((ax-x - 22, y), (ax-x + 22, y)), th: 1.4pt)
    t(ax-x + 62, y + 4, s, size: 16pt, anchor: "west")
  }

  // ---------- 轴标题 ----------
  t(1000, 1560, [肺周围压], size: 17pt, weight: "bold")
  t(1000, 1635, [(cmH2O)], size: 16pt)
  draw.content(P(1400, 1000), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 19pt, weight: "bold", fill: INK)[容积]))

  // ---------- 两条顺应性曲线（肺尖/肺底）----------
  let c1 = ((300, 1305), (330, 1280), (379, 1200), (423, 1120), (459, 1040), (506, 960), (558, 880), (618, 800), (718, 720), (895, 640), (1000, 618), (1120, 598), (1170, 594))
  let c2 = ((380, 1310), (410, 1280), (458, 1200), (499, 1120), (540, 1040), (584, 960), (635, 880), (710, 800), (811, 720), (966, 640), (1040, 620), (1120, 604), (1170, 598))
  pl(cr(c1, n: 14), col: MAR, th: 6pt)
  pl(cr(c2, n: 14), col: MAR, th: 6pt)

  // ---------- 左侧肺示意 ----------
  // 肺轮廓（单侧示意，浅灰粉填充、深栗色描边）
  let lung = ((160, 470), (150, 360), (175, 240), (225, 150), (300, 100), (365, 135), (395, 230), (405, 350), (390, 470), (340, 555), (260, 590), (195, 560))
  draw.line(..cr(lung, n: 10).map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: MAR, thickness: 3pt), fill: LUNG)
  // 气管与支气管（棕色）
  pl(((237, 0), (237, 180), (205, 260), (170, 320)), col: TAN, th: 9pt)
  pl(((237, 180), (270, 260), (300, 310)), col: TAN, th: 7pt)
  // 胸膜腔内压梯度数据点（沿肺长轴的 9 个点）
  for y in (85, 140, 200, 260, 320, 380, 440, 500, 545) {
    draw.circle(P(237, y), radius: 13 * u, fill: MAR, stroke: none)
  }
  // 投影线：把肺尖（−10）与肺底（−2.5）映射到顺应性曲线
  pl(((237, 85), (640, 777)), col: INK, th: 2.4pt)
  pl(((237, 545), (441, 1105)), col: INK, th: 2.4pt)

  // ---------- 文字标注 ----------
  t(610, 50, [−10 cmH2O], size: 16pt)
  pl(((400, 65), (255, 85)), col: INK, th: 2pt)
  t(700, 480, [−2.5 cmH2O], size: 16pt)
  pl(((430, 500), (250, 540)), col: INK, th: 2pt)
  t(710, 235, [胸膜腔内], size: 17pt, weight: "bold")
  t(710, 310, [压力], size: 17pt, weight: "bold")
})
