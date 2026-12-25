// =====================================================================
// 图 2.46 —— 三种代表性原生生物：(a) 草履虫 Paramecium、(b) 变形虫 Amoeba、
//             (c) 眼虫 Euglena 的形态与细胞器
// 原图：2.46.jpg（794×340）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 794
#let H = 340
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let bodyc = rgb("#f2e6c8")
#let body-d = rgb("#a88c5a")
#let body-l = rgb("#faf2dc")
#let nucp = rgb("#8a7ab8")
#let nucp-d = rgb("#5a4a88")
#let nucp-l = rgb("#b8acd8")
#let green = rgb("#c8d8a0")
#let green-d = rgb("#8a9a5a")
#let blue = rgb("#a8c8e0")
#let blue-d = rgb("#5a88a8")
#let orange = rgb("#e8a060")

// 星形伸缩泡
#let star(cx, cy, r: 14) = {
  let pts = ()
  for i in range(10) {
    let a = i * 36deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.45 }
    pts.push((cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  curve(pts, fill: nucp-l, stroke: st(nucp-d, 1.1pt), close: true)
  circle(cx, cy, 2.2, fill: nucp-d, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) Paramecium 草履虫 =================
  // 鞋底形轮廓
  let para = ((30, 150), (52, 122), (94, 104), (150, 96), (210, 98), (262, 110), (304, 132),
              (316, 158), (302, 182), (266, 198), (212, 206), (150, 208), (96, 202), (56, 190), (34, 172))
  curve(para, fill: bodyc, stroke: st(body-d, 1.8pt), close: true)
  // 纤毛（沿轮廓外周的短毛）
  for i in range(56) {
    let t = i / 56 * 2 * calc.pi
    let cx0 = 174
    let cy0 = 152
    let rx = 142
    let ry = 56
    let x = cx0 + rx * calc.cos(t)
    let y = cy0 + ry * calc.sin(t)
    // 外法线
    let nx = calc.cos(t) * ry
    let ny = calc.sin(t) * rx
    let l = calc.sqrt(nx * nx + ny * ny)
    draw.line(P(x, y), P(x + nx / l * 12, y + ny / l * 12), stroke: st(body-d, 1.2pt))
  }
  // 大核（紫色肾形）
  let mac = range(24).map(i => {
    let t = i / 24 * 2 * calc.pi
    (172 + 34 * calc.cos(t), 136 + 17 * calc.sin(t) + 5 * calc.sin(2 * t))
  })
  curve(mac, fill: nucp, stroke: st(nucp-d, 1.4pt), close: true)
  // 伸缩泡（两端各一星形）
  star(72, 130, r: 15)
  star(258, 158, r: 15)
  // 口沟（深蓝绿椭圆凹陷）与胞咽
  let groove = range(20).map(i => {
    let t = i / 20 * 2 * calc.pi
    (156 + 34 * calc.cos(t), 160 + 12 * calc.sin(t))
  })
  curve(groove, fill: rgb("#7a9aa8"), stroke: st(rgb("#3a5a68"), 1.4pt), close: true)
  draw.line(P(146, 160), P(160, 178), stroke: st(rgb("#3a5a68"), 2pt))
  // 胞肛
  draw.line(P(84, 192), P(92, 200), stroke: st(rgb("#3a5a68"), 2pt))
  // 小颗粒（胞质内小泡）
  for (x, y) in ((110, 128), (208, 116), (280, 150), (124, 176), (236, 176)) {
    circle(x, y, 4, fill: body-l, stroke: st(body-d, 1pt))
  }
  // 标注
  txt(48, 18, [纤毛], size: 8.4pt)
  draw.line(P(58, 26), P(58, 94), stroke: st(ink, 1.1pt))
  draw.line(P(84, 26), P(120, 98), stroke: st(ink, 1.1pt))
  txt(268, 38, [伸缩], size: 8.4pt)
  txt(268, 54, [液泡], size: 8.4pt)
  draw.line(P(286, 62), P(264, 140), stroke: st(ink, 1.1pt))
  txt(6, 230, [胞肛], size: 8.4pt)
  draw.line(P(64, 222), P(88, 194), stroke: st(ink, 1.1pt))
  txt(134, 252, [胞口], size: 8.4pt)
  draw.line(P(166, 242), P(158, 172), stroke: st(ink, 1.1pt))
  txt(180, 300, [草履虫], size: 9pt, style: "italic")
  txt(180, 328, [(a)], size: 8.6pt)

  // ================= (b) Amoeba 变形虫 =================
  // 不规则伪足轮廓
  let amo = ()
  let n = 40
  for i in range(n) {
    let t = i / n * 2 * calc.pi
    let r = 1 + 0.22 * calc.sin(3 * t + 0.4) + 0.16 * calc.sin(5 * t + 1.2) + 0.08 * calc.cos(7 * t)
    amo.push((400 + 92 * r * calc.cos(t), 126 + 62 * r * calc.sin(t)))
  }
  curve(amo, fill: rgb("#f6e8c8"), stroke: st(body-d, 1.8pt), close: true)
  // 伪足突起（额外画出 3 条指状突出）
  for (bx, by, ang, l, w) in ((340, 70, 200, 42, 13), (446, 62, -70, 40, 12), (486, 140, 20, 38, 12),
                              (322, 150, 160, 34, 11)) {
    let a = if type(ang) == angle { ang / 1rad } else { ang }
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    let px = -dy * w
    let py = dx * w
    let pts = ((bx - px, by - py), (bx + dx * l - px * 0.8, by + dy * l - py * 0.8),
               (bx + dx * l + px * 0.8, by + dy * l + py * 0.8), (bx + px, by + py))
    curve(pts, fill: rgb("#f6e8c8"), stroke: st(body-d, 1.6pt), close: true)
  }
  // 内质（较深黄色）+ 外质亮边
  let endo = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    let r = 1 + 0.10 * calc.sin(3 * t + 1)
    (402 + 66 * r * calc.cos(t), 128 + 42 * r * calc.sin(t))
  })
  curve(endo, fill: rgb("#f0d8a0"), stroke: st(rgb("#d8b870"), 1.1pt), close: true)
  // 细胞核（紫圆）
  circle(424, 132, 15, fill: nucp, stroke: st(nucp-d, 1.4pt))
  circle(420, 128, 5, fill: nucp-l, stroke: none)
  // 伸缩泡（浅色圆）
  circle(364, 122, 11, fill: body-l, stroke: st(rgb("#b8a070"), 1.3pt))
  // 食物泡/颗粒
  for (x, y) in ((452, 112), (400, 160), (438, 156), (384, 98)) {
    circle(x, y, 4.5, fill: body-l, stroke: st(rgb("#b8a070"), 1pt))
  }
  // 标注
  txt(304, 28, [伪足], size: 8.4pt)
  draw.line(P(336, 36), P(336, 62), stroke: st(ink, 1.1pt))
  draw.line(P(368, 36), P(382, 60), stroke: st(ink, 1.1pt))
  txt(408, 40, [外质], size: 8.4pt)
  draw.line(P(414, 48), P(410, 66), stroke: st(ink, 1.1pt))
  txt(486, 60, [内质], size: 8.4pt)
  draw.line(P(496, 70), P(452, 102), stroke: st(ink, 1.1pt))
  txt(430, 212, [伸缩], size: 8.2pt)
  txt(424, 228, [液泡], size: 8.2pt)
  draw.line(P(424, 204), P(402, 152), stroke: st(ink, 1.1pt))
  draw.line(P(424, 204), P(368, 128), stroke: st(ink, 1.1pt))
  txt(405, 286, [变形虫], size: 9pt, style: "italic")
  txt(420, 328, [(b)], size: 8.6pt)

  // ================= (c) Euglena 眼虫 =================
  // 梭形胞体（斜置）
  let a = -72deg / 1rad
  let cx = 690
  let cy = 128
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  let eug = ()
  // 上半尖、下半圆
  for i in range(12) {
    let t = -calc.pi / 2 + i / 11 * calc.pi
    eug.push(rp(25 * calc.cos(t) * calc.sin(t) * 1.0, -92 + 96 * (i / 11)))
  }
  // 简化：两端尖的椭圆
  let eug2 = range(36).map(i => {
    let t = i / 36 * 2 * calc.pi
    let rx = 34 * (0.55 + 0.45 * calc.abs(calc.sin(t)))
    let ry = 100
    rp(rx * calc.cos(t), ry * calc.sin(t))
  })
  curve(eug2, fill: bodyc, stroke: st(body-d, 1.8pt), close: true)
  // 表膜条纹（斜线）
  for i in range(9) {
    let yoff = -70 + i * 17
    let p1 = rp(-26, yoff)
    let p2 = rp(26, yoff + 14)
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(2 - 1)), stroke: st(rgb("#c8a870"), 1pt))
  }
  // 叶绿体（浅绿椭圆）
  for (px, py, rot) in ((-12, -50, 0.4), (12, -40, -0.2), (-12, 0, 0.3), (14, 8, -0.4), (-8, 46, 0.2), (12, 52, -0.2)) {
    let c = rp(px, py)
    let pts = range(14).map(i => {
      let t = i / 14 * 2 * calc.pi
      let lx = 6.5 * calc.cos(t)
      let ly = 13 * calc.sin(t)
      (c.at(0) + lx * calc.cos(rot) - ly * calc.sin(rot), c.at(1) + lx * calc.sin(rot) + ly * calc.cos(rot))
    })
    curve(pts, fill: green, stroke: st(green-d, 1pt), close: true)
  }
  // 细胞核
  let nc = rp(0, -4)
  circle(nc.at(0), nc.at(1), 12, fill: nucp, stroke: st(nucp-d, 1.4pt))
  circle(nc.at(0) - 3, nc.at(1) - 3, 4, fill: nucp-l, stroke: none)
  // 伸缩泡（星形，近前端/下端）
  let cv = rp(-2, 72)
  star(cv.at(0), cv.at(1), r: 13)
  // 鞭毛（自顶端伸出，波浪形）
  let tip = rp(0, -98)
  let fl = ()
  for i in range(24) {
    let t = i / 23
    fl.push((tip.at(0) + 18 + 62 * t + 12 * calc.sin(t * 4.5 * calc.pi), tip.at(1) - 24 * t + 9 * calc.sin(t * 4.5 * calc.pi + 1)))
  }
  curve(fl, stroke: st(orange, 2.8pt))
  // 标注
  txt(760, 16, [鞭毛], size: 8.4pt)
  draw.line(P(760, 24), P(730, 34), stroke: st(ink, 1.1pt))
  txt(678, 66, [内质], size: 8.2pt)
  draw.line(P(686, 74), P(692, 100), stroke: st(ink, 1.1pt))
  txt(770, 204, [外质], size: 8.2pt)
  draw.line(P(768, 198), P(716, 176), stroke: st(ink, 1.1pt))
  txt(594, 234, [伸缩], size: 8.2pt)
  txt(600, 250, [液泡], size: 8.2pt)
  draw.line(P(640, 228), P(650, 194), stroke: st(ink, 1.1pt))
  txt(680, 296, [眼虫], size: 9pt, style: "italic")
  txt(698, 328, [(c)], size: 8.6pt)
})
