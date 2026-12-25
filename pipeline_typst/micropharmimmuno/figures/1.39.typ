// =====================================================================
// 图 1.39 —— 非 T 细胞依赖的 B 细胞激活：重复多糖表位交联 B 细胞受体，
//             活化 B 细胞分泌五聚体 IgM
// 原图：1.39.jpg（936×362）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 362
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let salmon = rgb("#e89888")
#let salmon-d = rgb("#b05a48")
#let nuc = rgb("#8a6ab0")
#let nuc-d = rgb("#5a4080")
#let bact = rgb("#b0a8c0")
#let bact-d = rgb("#6e6884")
#let red = rgb("#e8746a")
#let red-d = rgb("#a83a30")
#let purple = rgb("#8a6ab0")
#let green = rgb("#9ac85a")
#let green-d = rgb("#5a7a26")
#let gray = rgb("#8a8a8a")

// 小 Y 抗体
#let ab(cx, cy, ang, s: 0.9, col: purple, col2: green) = {
  let a = ang / 1rad
  let arm = 16 * s
  let stem = 13 * s
  for sgn in (-1, 1) {
    let aa = a + sgn * 0.6
    draw.line(P(cx, cy), P(cx + arm * calc.cos(aa), cy + arm * calc.sin(aa)),
              stroke: (paint: col, thickness: 3.2pt * s, cap: "round"))
    let nx = -calc.sin(aa) * sgn
    let ny = calc.cos(aa) * sgn
    draw.line(P(cx + 6 * s * calc.cos(aa) + 4 * s * nx, cy + 6 * s * calc.sin(aa) + 4 * s * ny),
              P(cx + arm * calc.cos(aa) + 4 * s * nx, cy + arm * calc.sin(aa) + 4 * s * ny),
              stroke: (paint: col2, thickness: 2.2pt * s, cap: "round"))
  }
  draw.line(P(cx, cy), P(cx - stem * calc.cos(a), cy - stem * calc.sin(a)),
            stroke: (paint: col, thickness: 3.2pt * s, cap: "round"))
}

// IgM 五聚体（小）
#let igm(cx, cy, r: 18, arm: 26) = {
  for i in range(5) {
    let a = -90 + i * 72
    let ar = a * 1deg
    let nx = cx + r * calc.cos(ar)
    let ny = cy + r * calc.sin(ar)
    let fx = cx + (r + arm * 0.5) * calc.cos(ar)
    let fy = cy + (r + arm * 0.5) * calc.sin(ar)
    draw.line(P(nx, ny), P(fx, fy), stroke: st(purple, 5pt))
    draw.line(P(nx, ny), P(fx, fy), stroke: st(rgb("#b8a8d0"), 2.6pt))
    for s in (-1, 1) {
      let aa = (a + s * 32) * 1deg
      let ex = fx + arm * 0.62 * calc.cos(aa)
      let ey = fy + arm * 0.62 * calc.sin(aa)
      draw.line(P(fx, fy), P(ex, ey), stroke: st(purple, 4.6pt))
      draw.line(P(fx, fy), P(ex, ey), stroke: st(rgb("#b8a8d0"), 2.2pt))
      // 轻链（绿）
      let px = -calc.sin(aa) * s
      let py = calc.cos(aa) * s
      draw.line(P(fx + 5 * px, fy + 5 * py), P(ex + 5 * px, ey + 5 * py), stroke: st(green, 2.2pt))
    }
  }
  // 中央 J 链环
  for i in range(5) {
    let p1 = -90 + i * 72
    let p2 = -90 + (i + 1) * 72
    draw.line(P(cx + r * 0.45 * calc.cos(p1 * 1deg), cy + r * 0.45 * calc.sin(p1 * 1deg)),
              P(cx + r * 0.45 * calc.cos(p2 * 1deg), cy + r * 0.45 * calc.sin(p2 * 1deg)),
              stroke: st(rgb("#4a3a6a"), 2.2pt))
  }
  circle(cx, cy, 4, fill: rgb("#d8c8ec"), stroke: st(purple, 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：B 细胞识别细菌多糖 =================
  // B 细胞
  circle(300, 112, 62, fill: salmon, stroke: st(salmon-d, 2pt))
  circle(296, 108, 34, fill: nuc, stroke: st(nuc-d, 1.4pt))
  for i in range(5) {
    let a = i * 1.25
    curve(((296 + 16 * calc.cos(a), 108 + 16 * calc.sin(a)),
           (296 + 26 * calc.cos(a + 0.5), 108 + 26 * calc.sin(a + 0.5)),
           (296 + 10 * calc.cos(a + 1), 108 + 10 * calc.sin(a + 1))),
          stroke: st(rgb("#b49ad0"), 1.2pt))
  }
  // 细菌（带核，周围一圈重复多糖表位红点）
  circle(188, 238, 34, fill: bact, stroke: st(bact-d, 1.8pt))
  circle(188, 238, 17, fill: nuc, stroke: st(nuc-d, 1.2pt))
  for i in range(26) {
    let a = i * 360 / 26 * 1deg
    circle(188 + 48 * calc.cos(a), 238 + 48 * calc.sin(a), 5.2, fill: red, stroke: st(red-d, 1pt))
  }
  // B 细胞表面受体（结合在细菌多糖上）
  ab(232, 186, 145deg)
  ab(256, 162, 155deg)
  ab(360, 110, 180deg)
  ab(372, 132, 170deg)
  ab(350, 160, 210deg)
  // 标注
  txt(10, 98, [多糖抗原], size: 8.4pt, anchor: "west")
  txt(10, 118, [带重复表位], size: 8.4pt, anchor: "west")
  draw.line(P(150, 128), P(214, 190), stroke: st(ink, 1.2pt))
  txt(50, 288, [致病], size: 8.4pt)
  txt(50, 308, [细菌细胞], size: 8.4pt)
  draw.line(P(128, 296), P(170, 254), stroke: st(ink, 1.2pt))
  txt(236, 42, [B 细胞], size: 8.8pt)
  draw.line(P(270, 52), P(294, 70), stroke: st(ink, 1.2pt))

  // ================= 中间灰色大箭头 =================
  draw.line(P(404, 166), P(586, 166), stroke: st(gray, 7pt),
    mark: (end: "triangle", fill: gray, scale: 1.9))

  // ================= 右侧：活化 B 细胞分泌 IgM 五聚体 =================
  // 顶部标题
  txt(400, 14, [非 T 细胞依赖型], size: 8.8pt)
  txt(384, 34, [B 细胞活化], size: 8.8pt)
  // 活化 B 细胞
  circle(752, 166, 62, fill: salmon, stroke: st(salmon-d, 2pt))
  circle(748, 162, 34, fill: nuc, stroke: st(nuc-d, 1.4pt))
  for i in range(5) {
    let a = i * 1.25
    curve(((748 + 16 * calc.cos(a), 162 + 16 * calc.sin(a)),
           (748 + 26 * calc.cos(a + 0.5), 162 + 26 * calc.sin(a + 0.5)),
           (748 + 10 * calc.cos(a + 1), 162 + 10 * calc.sin(a + 1))),
          stroke: st(rgb("#b49ad0"), 1.2pt))
  }
  // 周围 6 个 IgM 五聚体
  igm(660, 62, r: 16, arm: 24)
  igm(798, 68, r: 16, arm: 24)
  igm(632, 160, r: 16, arm: 24)
  igm(858, 222, r: 16, arm: 24)
  igm(682, 292, r: 16, arm: 24)
  igm(766, 326, r: 16, arm: 24)
  // 标注 IgM（大括号指向右侧两个）
  txt(886, 106, [IgM], size: 9pt)
  draw.line(P(852, 104), P(832, 82), stroke: st(ink, 1.3pt))
  draw.line(P(852, 104), P(866, 204), stroke: st(ink, 1.3pt))
  // 底部说明
  txt(700, 300, [B 细胞活化及], size: 8.6pt)
  txt(700, 322, [五聚体 IgM 的分泌], size: 8.6pt)
})
