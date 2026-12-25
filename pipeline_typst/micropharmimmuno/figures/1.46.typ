// =====================================================================
// 图 1.46 —— ABO 血型：红细胞表面抗原与血浆/血清中同种血凝素（抗体）对照表
// 原图：1.46.jpg（792×504）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 792
#let H = 504
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let border = rgb("#3a4a8a")
#let hdr-bg = rgb("#dbe2f0")
#let red = rgb("#d85448")
#let red-d = rgb("#a83a30")
#let purple = rgb("#a06ab8")
#let purple-d = rgb("#6a3a80")
#let teal = rgb("#3a9a90")
#let teal-d = rgb("#1f6a62")

// 红细胞（带中央字母）
#let rbc(cx, cy, letter, kind) = {
  // 表面突起：A → 圆球；B → 方块；AB → 两者；O → 细刺
  let n = 12
  for i in range(n) {
    let a = i * 360 / n * 1deg
    let x0 = cx + 32 * calc.cos(a)
    let y0 = cy + 32 * calc.sin(a)
    let x1 = cx + 42 * calc.cos(a)
    let y1 = cy + 42 * calc.sin(a)
    draw.line(P(x0, y0), P(x1, y1), stroke: st(red-d, 2.4pt))
    if kind == "O" {
      // 只留细刺
    } else if kind == "AB" {
      if calc.rem(i, 2) == 0 {
        circle(x1, y1, 5, fill: red, stroke: st(red-d, 1.2pt))
      } else {
        let q = ((-5, -5), (5, -5), (5, 5), (-5, 5)).map(q => (x1 + q.at(0), y1 + q.at(1)))
        pl(q, fill: red, stroke: st(red-d, 1.2pt), close: true)
      }
    } else if kind == "A" {
      circle(x1, y1, 5.4, fill: red, stroke: st(red-d, 1.2pt))
    } else {
      let q = ((-5.4, -5.4), (5.4, -5.4), (5.4, 5.4), (-5.4, 5.4)).map(q => (x1 + q.at(0), y1 + q.at(1)))
      pl(q, fill: red, stroke: st(red-d, 1.2pt), close: true)
    }
  }
  circle(cx, cy, 30, fill: red, stroke: st(red-d, 2pt))
  circle(cx, cy, 24, fill: rgb("#e06a5c"), stroke: none)
  circle(cx - 9, cy - 10, 8, fill: rgb("#f2a096"), stroke: none)
  txt(cx, cy, letter, size: 9.4pt, fill: white, weight: "bold")
}

// 小 Y 抗体
#let ab(cx, cy, ang, col, edge) = {
  let a = if type(ang) == angle { ang / 1rad } else { ang }
  for sgn in (-1, 1) {
    let aa = a + sgn * 0.62
    draw.line(P(cx, cy), P(cx + 20 * calc.cos(aa), cy + 20 * calc.sin(aa)),
              stroke: (paint: edge, thickness: 5pt, cap: "round"))
    draw.line(P(cx, cy), P(cx + 20 * calc.cos(aa), cy + 20 * calc.sin(aa)),
              stroke: (paint: col, thickness: 2.8pt, cap: "round"))
  }
  draw.line(P(cx, cy), P(cx - 16 * calc.cos(a), cy - 16 * calc.sin(a)),
            stroke: (paint: edge, thickness: 5pt, cap: "round"))
  draw.line(P(cx, cy), P(cx - 16 * calc.cos(a), cy - 16 * calc.sin(a)),
            stroke: (paint: col, thickness: 2.8pt, cap: "round"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 表头 ----
  let rx0 = 166
  let cols = (rx0, rx0 + 157, rx0 + 314, rx0 + 471, 792)
  // 顶部 "Blood Type" 行
  rect(rx0, 0, 792, 28, fill: hdr-bg, stroke: st(border, 1.2pt))
  txt((rx0 + 792) / 2, 14, [血型], size: 10.5pt, weight: "bold")
  // 血型列名行
  for (i, lab) in ([A], [B], [AB], [O]).enumerate() {
    let x0 = cols.at(i)
    let x1 = cols.at(i + 1)
    rect(x0, 28, x1, 92, fill: hdr-bg, stroke: st(border, 1.2pt))
    txt((x0 + x1) / 2, 60, lab, size: 10.5pt, weight: "bold")
  }

  // ---- 行标签 ----
  let rows = ((92, 242), (242, 392), (392, 504))
  let labels = ()
  rect(0, 92, rx0, 242, fill: hdr-bg, stroke: st(border, 1.2pt))
  txt(22, 152, [红], size: 9.6pt, weight: "bold", anchor: "west")
  txt(22, 174, [细胞类型], size: 9.6pt, weight: "bold", anchor: "west")
  rect(0, 242, rx0, 392, fill: hdr-bg, stroke: st(border, 1.2pt))
  txt(22, 302, [同种血凝素], size: 9.4pt, weight: "bold", anchor: "west")
  rect(0, 392, rx0, 504, fill: hdr-bg, stroke: st(border, 1.2pt))
  txt(22, 436, [红细胞上的], size: 9.4pt, weight: "bold", anchor: "west")
  txt(22, 460, [抗原], size: 9.4pt, weight: "bold", anchor: "west")

  // ---- 红细胞行 ----
  let kinds = (("A", "A"), ("B", "B"), ("AB", "AB"), ("O", "O"))
  for (i, (letter, kind)) in kinds.enumerate() {
    let cx = (cols.at(i) + cols.at(i + 1)) / 2
    rbc(cx, 166, letter, kind)
  }

  // ---- 同种血凝素行 ----
  // A 列：Anti-B（青绿色，3 个）
  for (dx, dy, ang) in ((-24, -14, -90), (22, -10, -80), (0, 24, 90)) {
    ab(cols.at(0) + 78 + dx, 300 + dy, ang, teal, teal-d)
  }
  txt((cols.at(0) + cols.at(1)) / 2, 356, [抗 B], size: 9.6pt)
  // B 列：Anti-A（紫色，3 个）
  for (dx, dy, ang) in ((-24, -14, -90), (22, -10, -80), (0, 24, 90)) {
    ab(cols.at(1) + 78 + dx, 300 + dy, ang, purple, purple-d)
  }
  txt((cols.at(1) + cols.at(2)) / 2, 356, [抗 A], size: 9.6pt)
  // AB 列：None
  txt((cols.at(2) + cols.at(3)) / 2, 342, [无], size: 9.6pt)
  // O 列：Anti-A 和 Anti-B（左右各一组）
  let ox = cols.at(3) + 78
  for (dx, dy, ang) in ((-62, -12, -90), (-46, 20, 90), (-30, -6, -80)) {
    ab(ox + dx, 300 + dy, ang, teal, teal-d)
  }
  for (dx, dy, ang) in ((34, -12, -90), (52, 20, 90), (68, -6, -80)) {
    ab(ox + dx, 300 + dy, ang, purple, purple-d)
  }
  txt(ox, 346, [抗 A 和], size: 9.4pt)
  txt(ox, 366, [抗 B], size: 9.4pt)

  // ---- 红细胞抗原行 ----
  // A 列：紫色圆 + A antigen
  circle(cols.at(0) + 78, 420, 8, fill: purple, stroke: st(purple-d, 1.4pt))
  txt((cols.at(0) + cols.at(1)) / 2, 446, [A 抗原], size: 9.6pt)
  // B 列：青绿菱形 + B antigen
  let dmd = ((0, -10), (10, 0), (0, 10), (-10, 0)).map(q => (cols.at(1) + 78 + q.at(0), 420 + q.at(1)))
  pl(dmd, fill: teal, stroke: st(teal-d, 1.4pt), close: true)
  txt((cols.at(1) + cols.at(2)) / 2, 446, [B 抗原], size: 9.6pt)
  // AB 列：圆 + 菱形
  circle(cols.at(2) + 62, 420, 8, fill: purple, stroke: st(purple-d, 1.4pt))
  let dmd2 = ((0, -10), (10, 0), (0, 10), (-10, 0)).map(q => (cols.at(2) + 94 + q.at(0), 420 + q.at(1)))
  pl(dmd2, fill: teal, stroke: st(teal-d, 1.4pt), close: true)
  txt((cols.at(2) + cols.at(3)) / 2, 446, [A 和 B], size: 9.6pt)
  txt((cols.at(2) + cols.at(3)) / 2, 468, [抗原], size: 9.6pt)
  // O 列：None
  txt((cols.at(3) + 792) / 2, 446, [无], size: 9.6pt)

  // ---- 单元格网格线（外层与分隔）----
  for x in cols.slice(1) {
    draw.line(P(x, 0), P(x, 504), stroke: st(border, 1.2pt))
  }
  for y in (28, 92, 242, 392) {
    draw.line(P(0, y), P(792, y), stroke: st(border, 1.2pt))
  }
  draw.rect(P(0, 0), P(792, 504), stroke: st(border, 1.4pt), fill: none)
})
