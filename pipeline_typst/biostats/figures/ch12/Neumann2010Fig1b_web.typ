#import "../_vec_common.typ": *
// 基因组范围细胞分类结果横向条形图（17 类形态表型，占全部细胞核百分比）
#fig(749, 1044, 10.5 / 749, P => {
  draw.rect(P(0, 0), P(749, 1044), fill: white, stroke: none)
  t(P, 10, 28, [b], size: 13pt, weight: "bold")
  t(P, 36, 50, [Genome-wide classification results for 1,918,544,775 experiment nuclei], size: 9.5pt)
  let rows = (
    ("Interphase", "control", "1,585,523,768 (82.2%)", 3.3, rgb("#d98c4a")),
    ("", "Elongated", "18,754,565 (1.0%)", 0.4, rgb("#d98c4a")),
    ("", "vPFF", "1,114,797 (0.1%)", 0.1, rgb("#d98c4a")),
    ("", "Large", "25,660,518 (1.3%)", 0.5, rgb("#d98c4a")),
    ("", "LPFF", "10,692,421 (0.6%)", 0.25, rgb("#c8c8c8")),
    ("Mitosis", "Prometaphase", "9,842,085 (0.5%)", 0.2, rgb("#9a9a9a")),
    ("", "Metaphase", "10,543,071 (0.5%)", 0.22, rgb("#e8d24a")),
    ("", "Anaphase", "20,385,226 (1.1%)", 0.42, rgb("#8a9a3a")),
    ("", "对照", "68,593,357 (3.6%)", 1.42, rgb("#a8c86a")),
    ("Mitotic", "Binuclear", "75,664,333 (4.1%)", 1.56, rgb("#4a4a8a")),
    ("multinucleation", "Polylobed", "3,002,185 (0.2%)", 0.06, rgb("#9ad0e8")),
    ("", "Grape", "3,476,214 (0.2%)", 0.07, rgb("#c8b0d8")),
    ("Dynamic", "Hole", "16,437,816 (0.9%)", 0.34, rgb("#d87ac8")),
    ("blebbing", "Small irregular", "10,141,881 (0.5%)", 0.2, rgb("#8a6a9a")),
    ("", "Folded", "26,046,427 (1.5%)", 0.53, rgb("#d98c7a")),
    ("", "PKIFF", "4,226,845 (0.2%)", 0.09, rgb("#5a4a3a")),
    ("", "Cell death", "1,955,063 (1.1%)", 0.45, rgb("#d89a3a")),
    ("", "Condensed", "4,226,845 (0.2%)", 0.09, rgb("#c87a3a")),
    ("", "DABPC1", "", 0, rgb("#888888")),
    ("", "Artefact representative example", "", 0, rgb("#888888")),
  )
  let y0 = 78
  let rh = 42
  let x0 = 10
  let xb = 330   // 条形起点
  let xmax = 720
  // 分类竖排分组标签
  let grp = (("Interphase", 0, 4), ("Mitosis", 5, 8), ("Mitotic\nmultinucleation", 9, 11), ("Dynamic\nblebbing", 12, 19))
  for (s, a, b) in grp {
    let cy = y0 + (a + b + 1) / 2 * rh
    draw.content(P(18, cy), anchor: "center", text(size: 7pt, rotate(-90deg, reflow: true, s)))
  }
  // 每行：形态小图（方块）、名称、数量、条形
  for (i, (cat, name, cnt, val, c)) in rows.enumerate() {
    let y = y0 + i * rh
    // 形态缩略图（深色小方块）
    draw.rect(P(56, y), P(92, y + 34), fill: rgb("#2a2a2a"), stroke: none, radius: 2pt)
    draw.circle(P(74, y + 17), radius: 8pt, fill: rgb("#888888").transparentize(40%), stroke: none)
    // 名称与数量
    t(P, 100, y + 20, name, size: 6.4pt)
    if cnt != "" { t(P, 330, y + 20, cnt, size: 6.2pt, anchor: "end") }
    // 条形
    if val > 0 {
      draw.rect(P(xb, y + 8), P(xb + val * 92, y + 30), fill: c, stroke: (paint: rgb("#333333"), thickness: 0.5pt))
    }
  }
  // 顶部断轴符号
  draw.line(P(640, 64), P(660, 42), stroke: (paint: black, thickness: 1.5pt))
  draw.line(P(654, 64), P(674, 42), stroke: (paint: black, thickness: 1.5pt))
  // 横轴
  draw.line(P(xb, 900), P(xmax, 900), stroke: (paint: black, thickness: 1pt))
  for (x, s) in ((330, [0]), (425, [1]), (520, [2]), (615, [3]), (710, [4])) {
    draw.line(P(x, 900), P(x, 908), stroke: (paint: black, thickness: 1pt))
    t(P, x, 925, s, size: 7pt, anchor: "center")
  }
  t(P, 520, 960, [Percentage of all nuclei], size: 9pt, anchor: "center")
})
