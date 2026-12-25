// =====================================================================
// 图 3.4 —— 火烧前后土壤斥水性（Water repellency）概念模型
// 原图：figures/fig_3_4.png（1163×734 px）
// (A) 针叶林（Coniferous forest）：火前表层斥水、下层湿润；火后表层
//     形成增强的斥水层（WATER REPELLENT (ENHANCED)），下层仍湿润。
// (B) 灌丛（Chaparral scrub）：火前表层斥水；火后上层湿润、中层形成
//     增强斥水层、底层湿润。灰底斜纹=斥水层，点状=湿润层。
// 注：树木/火焰为简化矢量示意，全部文字与层位关系一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1163
#let H = 734
#let u = 15.0 / W
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let poly(..pts, fill: none, stroke: none) = draw.line(..pts, close: true, fill: fill, stroke: stroke)
#let ell(x, y, rx, ry, fill) = draw.circle(P(x, y), radius: ((rx + ry) / 2) * u, fill: fill, stroke: none)

#let ink = rgb("#1a1a1a")
#let darkred = rgb("#7a2a2a")
#let T(x, y, body, anchor: "center", size: 10pt, fill: ink, weight: "bold") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
// 点状湿润层
#let wet(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#f8f8f8"), stroke: (paint: ink, thickness: 1.6pt))
  for iy in range(0, calc.ceil((y1 - 4 - (y0 + 10)) / 14)) {
    let yy = y0 + 10 + iy * 14
    for ix in range(0, calc.ceil((x1 - 4 - (x0 + 8)) / 16)) {
      let xx = x0 + 8 + ix * 16
      draw.circle(P(xx + (if calc.rem(yy, 28) == 0 { 5 } else { 0 }), yy), radius: 1.3 * u, fill: rgb("#8a8a8a"), stroke: none)
    }
  }
}
// 斜纹/灰底斥水层
#let repel(x0, y0, x1, y1, label, enhanced: false) = {
  let c = if enhanced { rgb("#9a9a9a") } else { rgb("#d8d8d8") }
  draw.rect(P(x0, y0), P(x1, y1), fill: c, stroke: (paint: ink, thickness: 1.4pt))
  if enhanced {
    for k in range(0, 14) {
      let xx = x0 + 6 + k * 28
      draw.line(P(xx, y1 - 2), P(xx + 10, y0 + 2), stroke: (paint: rgb("#b0b0b0"), thickness: 0.7pt))
    }
  } else {
    for k in range(0, 14) {
      let xx = x0 + 6 + k * 28
      draw.line(P(xx, y1 - 2), P(xx + 10, y0 + 2), stroke: (paint: rgb("#bcbcbc"), thickness: 0.7pt))
    }
  }
  let tx = (x0 + x1) / 2
  let ty = (y0 + y1) / 2
  if label != none {
    if enhanced {
      draw.rect(P(tx - 108, ty - 14), P(tx + 108, ty + 24), fill: white, stroke: none)
      T(tx, ty - 2, label, size: 10.5pt)
      T(tx, ty + 16, [（增强）], size: 10pt)
    } else {
      draw.rect(P(tx - 88, ty - 10), P(tx + 88, ty + 10), fill: white, stroke: none)
      T(tx, ty, label, size: 10.5pt)
    }
  }
}
// 针叶树（简化多层枝叶）
#let conifer(x, base, h) = {
  draw.line(P(x, base), P(x, base - h * 0.9), stroke: (paint: rgb("#333333"), thickness: 3pt))
  for i in range(0, 9) {
    let yy = base - 10 - i * (h * 0.9) / 9
    let ww = h * 0.16 * (1 - i * 0.07)
    draw.line(P(x - ww, yy + 4), P(x, yy - 4), P(x + ww, yy + 4), stroke: (paint: rgb("#2a2a2a"), thickness: 2pt))
  }
}
// 烧焦树（裸干+残枝）
#let burnt(x, base, h) = {
  draw.line(P(x, base), P(x, base - h * 0.7), stroke: (paint: rgb("#333333"), thickness: 3pt))
  for (dx, dy) in ((-16, -12), (14, -10), (-12, -24), (16, -22), (-10, -38), (10, -36)) {
    let yy = base - h * 0.5 + dy * h / 70
    draw.line(P(x, yy), P(x + dx, yy - 10), stroke: (paint: rgb("#333333"), thickness: 1.6pt))
  }
}
// 简化灌丛
#let shrub(x, base, h, col: rgb("#9a9a9a")) = {
  draw.line(P(x, base), P(x, base - h * 0.5), stroke: (paint: rgb("#444444"), thickness: 2pt))
  for (dx, dy, r) in ((0, -0.7, 0.42), (-0.28, -0.55, 0.32), (0.28, -0.55, 0.32), (-0.1, -0.85, 0.26), (0.12, -0.85, 0.26)) {
    draw.circle(P(x + dx * h, base + dy * h), radius: r * h * u, fill: col, stroke: (paint: rgb("#444444"), thickness: 0.8pt))
  }
}
// 简化火焰（灰阶多层）
#let flame(cx, base, h) = {
  for (dx, hh, ww, c) in ((-42, 0.55, 36, rgb("#c8c8c8")), (42, 0.6, 34, rgb("#d8d8d8")), (-18, 0.8, 42, rgb("#b0b0b0")), (24, 0.85, 40, rgb("#a0a0a0")), (-46, 0.9, 30, rgb("#989898")), (46, 0.82, 28, rgb("#888888")), (0, 0.62, 34, rgb("#e8e8e8")), (10, 0.9, 26, rgb("#787878")), (-10, 0.5, 24, rgb("#d0d0d0"))) {
    let bx = cx + dx
    poly(P(bx - ww * 0.5, base), P(bx - ww * 0.38, base - h * hh * 0.35), P(bx - ww * 0.18, base - h * hh * 0.25), P(bx - ww * 0.1, base - h * hh * 0.6), P(bx + ww * 0.05, base - h * hh * 0.42), P(bx + ww * 0.22, base - h * hh * 0.7), P(bx + ww * 0.35, base - h * hh * 0.4), P(bx + ww * 0.5, base), fill: c)
  }
}
#let thickarrow(a, y, b) = {
  draw.line(P(a, y), P(b, y), stroke: (paint: ink, thickness: 7pt), mark: (end: "triangle", scale: 1.4, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  T(220, 14, [火前], size: 15pt)
  T(565, 14, [火], size: 15pt)
  T(930, 14, [火后], size: 15pt)

  // ================= 行 A：针叶林 =================
  T(10, 165, [A], size: 18pt)
  T(225, 62, [针叶林], size: 14pt)
  // 火前：地表波状凋落物 + 3 针叶树 + 土壤层
  for k in range(0, 22) { draw.line(P(30 + k * 18, 190), P(39 + k * 18, 183), stroke: (paint: ink, thickness: 1.2pt)) }
  draw.line(P(30, 190), P(422, 190), stroke: (paint: ink, thickness: 2.4pt))
  conifer(78, 190, 92); conifer(172, 190, 90); conifer(266, 190, 92)
  repel(28, 192, 424, 240, [斥水层])
  wet(28, 240, 424, 350)
  T(225, 300, [可湿润层], size: 10.5pt)
  // 火焰与箭头
  flame(565, 350, 175)
  thickarrow(516, 362, 686)
  // 火后
  draw.line(P(760, 190), P(1148, 190), stroke: (paint: ink, thickness: 2.4pt))
  // 倒木
  poly(P(756, 185), P(812, 172), P(832, 178), P(822, 188), P(762, 193), fill: rgb("#8a8a8a"), stroke: (paint: ink, thickness: 0.8pt))
  burnt(872, 190, 95); burnt(968, 190, 95); burnt(1066, 190, 95)
  for k in range(0, 22) { draw.line(P(762 + k * 18, 191), P(771 + k * 18, 185), stroke: (paint: ink, thickness: 1.2pt)) }
  repel(758, 192, 1150, 214, none)
  repel(758, 214, 1150, 260, [斥水层], enhanced: true)
  wet(758, 260, 1150, 344)
  T(930, 302, [可湿润层], size: 10.5pt)

  // ================= 行 B：灌丛 =================
  T(10, 492, [B], size: 18pt)
  T(215, 492, [硬叶灌丛], size: 14pt)
  // 火前
  for k in range(0, 22) { draw.line(P(30 + k * 18, 563), P(39 + k * 18, 557), stroke: (paint: ink, thickness: 1.2pt)) }
  draw.line(P(30, 563), P(422, 563), stroke: (paint: ink, thickness: 2.4pt))
  shrub(88, 563, 48); shrub(180, 563, 62); shrub(250, 563, 54, col: rgb("#b0b0b0")); shrub(338, 563, 44); shrub(392, 563, 50)
  repel(28, 565, 424, 602, [斥水层])
  wet(28, 602, 424, 718)
  T(225, 655, [可湿润层], size: 10.5pt)
  // 火焰与箭头
  flame(565, 718, 175)
  thickarrow(516, 730, 686)
  // 火后
  draw.line(P(760, 563), P(1148, 563), stroke: (paint: ink, thickness: 2.4pt))
  // 残桩与灰烬
  for (x, h) in ((955, 26), (1038, 12), (1120, 8)) {
    draw.rect(P(x - 8, 563), P(x + 8, 563 - h), fill: rgb("#8a8a8a"), stroke: (paint: ink, thickness: 0.8pt))
  }
  for k in range(0, 18) { draw.line(P(765 + k * 21, 562), P(774 + k * 21, 556), stroke: (paint: ink, thickness: 1.2pt)) }
  repel(758, 565, 1150, 584, none)
  wet(758, 584, 1150, 628)
  T(930, 606, [可湿润层], size: 10.5pt)
  repel(758, 628, 1150, 676, [斥水层], enhanced: true)
  wet(758, 676, 1150, 698)
  T(930, 715, [可湿润层], size: 10.5pt)
})
