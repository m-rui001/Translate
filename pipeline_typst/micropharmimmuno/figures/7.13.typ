// =====================================================================
// 图 7.13 —— 阴道毛滴虫(Trichomonas vaginalis)细胞学涂片示意：
//   巴氏染色下蓝染的梨形/卵圆形滋养体，含深紫染色质核（左侧为
//   聚集的变形虫样细胞，右侧为较圆润的 3 个细胞），背景清亮
// 原图：7.13.jpg（611×386）；显微照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 611
#let H = 386
#let k = kit(W, H, wcm: 12.4)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 12.4cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")

#let cc = rgb("#a8d4ec")
#let ccd = rgb("#3a7aa8")
#let ccl = rgb("#d0e8f6")
#let nuc = rgb("#5a2a8a")
#let nucd = rgb("#3a1a60")
#let nucr = rgb("#8a3a58")

// 蓝染梨形/卵圆形细胞（不规则边界，含深紫核与嗜酸性小点）
#let cellp(x, y, rx, ry, ang: 0deg, seed: 1, nn: 1) = {
  let pts = ()
  for i in range(20) {
    let a = i * 18deg
    let wob = 1 + 0.12 * calc.sin(i * 1.9 + seed) + 0.06 * calc.cos(i * 2.7 + seed * 2)
    let px = rx * wob * calc.cos(a)
    let py = ry * wob * calc.sin(a)
    pts.push((x + px * calc.cos(ang) - py * calc.sin(ang), y + px * calc.sin(ang) + py * calc.cos(ang)))
  }
  curve(pts, fill: cc, stroke: st(ccd, 1.6pt), close: true)
  // 细胞质浅染区
  for i in range(3) {
    let a = i * 120deg + seed * 40deg
    circle(x + rx * 0.35 * calc.cos(a), y + ry * 0.35 * calc.sin(a), rx * 0.22, fill: ccl, stroke: none)
  }
  // 细胞核（深紫，圆/卵圆，单核或分叶）
  if nn == 1 {
    circle(x, y, calc.min(rx, ry) * 0.34, fill: nuc, stroke: st(nucd, 1.2pt))
    circle(x - 2, y - 2, calc.min(rx, ry) * 0.14, fill: rgb("#7a4aa8"), stroke: none)
  } else {
    for i in range(nn) {
      let a = i * 360 / nn * 1deg + seed * 30deg
      circle(x + rx * 0.3 * calc.cos(a), y + ry * 0.3 * calc.sin(a), calc.min(rx, ry) * 0.24,
             fill: nuc, stroke: st(nucd, 1pt))
    }
  }
  // 嗜酸性小点（暗红/紫红）
  for i in range(4) {
    let a = i * 90deg + seed * 50deg
    circle(x + rx * 0.55 * calc.cos(a), y + ry * 0.45 * calc.sin(a), 2.4, fill: nucr, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#fbfbf8"), stroke: none)

  // ================= 左侧：聚集的变形虫样细胞团 =================
  cellp(92, 132, 40, 56, ang: -30deg, seed: 1, nn: 2)
  cellp(118, 160, 32, 44, ang: 20deg, seed: 2, nn: 1)
  cellp(150, 122, 30, 32, ang: 0deg, seed: 3, nn: 1)
  cellp(80, 196, 26, 30, ang: 15deg, seed: 4, nn: 1)
  cellp(132, 200, 24, 22, ang: 0deg, seed: 5, nn: 1)
  cellp(166, 168, 20, 22, ang: -20deg, seed: 6, nn: 1)
  // 上方小团（淡蓝颗粒碎片）
  for i in range(10) {
    circle(168 + calc.rem(i * 17, 20), 54 + calc.rem(i * 11, 26), 2.2, fill: rgb("#a8c4e0"), stroke: none)
  }

  // ================= 右侧：3 个较圆润的细胞 =================
  // 上方大细胞（含深紫大核）
  cellp(438, 112, 54, 46, ang: -8deg, seed: 7, nn: 1)
  circle(452, 110, 17, fill: nuc, stroke: st(nucd, 1.4pt))
  circle(448, 106, 6, fill: rgb("#7a4aa8"), stroke: none)
  // 左下细胞（双核）
  cellp(420, 206, 44, 38, ang: 12deg, seed: 8, nn: 1)
  circle(422, 206, 14, fill: nuc, stroke: st(nucd, 1.4pt))
  circle(438, 214, 12, fill: nuc, stroke: st(nucd, 1.2pt))
  // 右下细胞（双核染色质团）
  cellp(524, 206, 46, 40, ang: -10deg, seed: 9, nn: 1)
  circle(516, 198, 13, fill: nuc, stroke: st(nucd, 1.4pt))
  circle(532, 212, 13, fill: nuc, stroke: st(nucd, 1.4pt))

  // 背景小碎屑（棕色/蓝灰小点）
  for (dx, dy, col) in ((210, 80, rgb("#b8a888")), (388, 26, rgb("#8a5a3a")), (300, 210, rgb("#c0c8d0")),
                        (250, 160, rgb("#c8d4e0")), (150, 280, rgb("#c8d4e0")), (350, 300, rgb("#d0d8e0")),
                        (560, 90, rgb("#a8b8c8")), (86, 300, rgb("#b8c8d8"))) {
    circle(dx, dy, 3.4, fill: col, stroke: none)
  }

  // ================= 比例尺 30 µm =================
  draw.line(P(16, 352), P(62, 352), stroke: st(ink, 2pt))
  draw.line(P(16, 344), P(16, 360), stroke: st(ink, 2pt))
  draw.line(P(62, 344), P(62, 360), stroke: st(ink, 2pt))
  txt(39, 370, [30 µm], size: 9.6pt)
})
