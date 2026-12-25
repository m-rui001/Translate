// =====================================================================
// 图 6.7 —— 三个遗址的动物类群 NISP 百分比（分组柱状图 + 文字要点）
// 原图：figures/fig_6.7.jpg（857×757）
// 说明：上方柱状图比较 Chahar Boneh、Ebrahimabad、Zagheh 三遗址；
//       下方为三遗址的年代、特征与采样偏差说明文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 857
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.8pt, lang: "zh", region: "cn")

#let c1 = rgb("#4a7fb5")
#let c2 = rgb("#ed8a33")
#let c3 = rgb("#8a8a8a")

#let data = (
  (("绵羊/山羊"), (56.5, 72, 62)),
  (("牛"), (17, 12, 4)),
  (("马科动物"), (6, 10, 3)),
  (("野山羊类"), (7, 0, 12)),
  (("瞪羚"), (4, 1.5, 16)),
  (("猪"), (2.5, 1, 0.8)),
  (("狗"), (3.8, 2, 1)),
  (("鸟"), (2.8, 2, 0.8)),
)

#let x0 = 38
#let x1 = 845
#let ybase = 330
#let ytop = 14
#let yv(v) = ybase - v * (ybase - ytop) / 80

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.content(P(420, 10), text(size: 9.2pt)[百分比 的 动物 types (可鉴定标本数)], anchor: "center")

  // 坐标轴
  draw.line(P(x0, ytop), P(x0, ybase), P(x1, ybase), stroke: (paint: rgb("#777777"), thickness: 0.6pt))
  for k in range(0, 81, step: 10) {
    draw.line(P(x0 - 4, yv(k)), P(x0, yv(k)), stroke: (paint: rgb("#777777"), thickness: 0.5pt))
    draw.content(P(x0 - 7, yv(k)), text(size: 7.4pt)[#k], anchor: "east")
  }

  let centers = (76, 177, 278, 379, 480, 581, 682, 783)
  let bw = 22
  let gap = 4
  for (gi, d) in data.enumerate() {
    let (lab, vals) = d
    let cx = centers.at(gi)
    let start = cx - (3 * bw + 2 * gap) / 2
    for (si, v) in vals.enumerate() {
      if v > 0 {
        let bx = start + si * (bw + gap)
        draw.rect(P(bx, yv(v)), P(bx + bw, ybase), fill: (c1, c2, c3).at(si), stroke: none)
      }
    }
    draw.line(P(cx, ybase), P(cx, ybase + 4), stroke: (paint: rgb("#777777"), thickness: 0.5pt))
    draw.content(P(cx, ybase + 18), text(size: 8pt)[#lab], anchor: "center")
  }

  // 图例
  let lx = 700
  for (i, nm) in ("恰哈尔·博内", "Ebrahimabad", "扎格赫").enumerate() {
    let ly = 20 + i * 22
    draw.rect(P(lx, ly), P(lx + 11, ly + 11), fill: (c1, c2, c3).at(i), stroke: none)
    draw.content(P(lx + 16, ly + 5), text(size: 8pt)[#nm], anchor: "west")
  }

  // ---------------- 下方文字说明 ----------------
  let ty = 396
  let lines = (
    (bold: true, text: "恰哈尔·博内 (6000-5200 公元前):"),
    (bold: false, text: "• 骨骼 内 very poor condition"),
    (bold: false, text: "• 绵羊/山羊 most common, some 野山羊"),
    (bold: false, text: "• 宽 distribution 的 动物 exploitation"),
    (bold: false, text: ""),
    (bold: true, text: "Ebrahimabad (5600-4600 公元前):"),
    (bold: false, text: "• Dominance 的 绵羊/山羊"),
    (bold: false, text: "• Specialized 牧业 subsistence"),
    (bold: false, text: "• Some 马科动物 狩猎"),
    (bold: false, text: ""),
    (bold: true, text: "扎格赫 (5200-4600 公元前):"),
    (bold: false, text: "• 绵羊/山羊 most common"),
    (bold: false, text: "• 野生 绵羊 与 瞪羚 井 represented"),
    (bold: false, text: ""),
    (bold: false, text: "骨骼 collected 由 hand only 于 all 遗址 – bias towards larger"),
    (bold: false, text: "物种, lack 的 证据 为 鸟, rodents, 鱼"),
  )
  let yy = ty
  for l in lines {
    if l.text != "" {
      draw.content(P(40, yy), text(size: 8.6pt, weight: if l.bold { "bold" } else { "regular" })[#l.text], anchor: "west")
    }
    yy += 22.5
  }
})