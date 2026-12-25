// 图 5.3：典型的印记基因簇（母源 Mat / 父源 Pat 染色体）
// 包含非印记基因（NI）、印记基因（IG）、印记非编码 RNA 基因（IG-NC）
// 与携带印记的印记控制元件（ICE）。纯矢量重绘。
#set page(width: 13cm, height: (13 * 440 / 1403) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1403
#let H = 440
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")

// 带高光的条块（模拟圆柱质感）
#let block(x0, x1, yt, yb, base, light, dark, label, dashed: false, labsize: 8.4pt) = {
  if dashed {
    draw.rect(P(x0, yt), P(x1, yb), fill: base, stroke: none)
    draw.rect(P(x0 + 3, yt + 12), P(x1 - 3, yb - 10), fill: light, stroke: none)
    draw.rect(P(x0 + 2, yt + 2), P(x1 - 2, yb - 2), fill: none, stroke: (paint: rgb("#2b2b2b"), thickness: 1.2pt, dash: (4pt, 2.5pt)))
  } else {
    draw.rect(P(x0, yt), P(x1, yb), fill: base, stroke: 1pt + dark)
    draw.rect(P(x0 + 3, yt + 10), P(x1 - 3, yt + 26), fill: light, stroke: none)
    draw.rect(P(x0 + 3, yb - 12), P(x1 - 3, yb - 5), fill: dark, stroke: none)
  }
  if label != none {
    draw.content(P((x0 + x1) / 2, (yt + yb) / 2 + 1), text(size: labsize, weight: "bold", fill: ink)[#label], anchor: "center")
  }
}

// 转录箭头：竖直主干 + 顶部短横线及箭头（方向由 stem→tip 给出）
#let tarrow(stem, tip, ybase, ytop, col) = {
  draw.line(P(stem, ybase), P(stem, ytop), stroke: 1.7pt + col)
  draw.line(P(stem, ytop), P(tip, ytop), stroke: 1.7pt + col, mark: (end: "stealth", fill: col, scale: 0.62))
}

// 沉默符号（带斜线圆）
#let nosym(cx, cy, r, col) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 1.5pt + col)
  draw.line(P(cx - r * 0.72, cy + r * 0.72), P(cx + r * 0.72, cy - r * 0.72), stroke: 1.5pt + col)
}

#let mat-base = rgb("#bd5f70")
#let mat-light = rgb("#e8a8b4")
#let mat-dark = rgb("#8e3f50")
#let pat-base = rgb("#4565a6")
#let pat-light = rgb("#8ea8d6")
#let pat-dark = rgb("#2f4a80")
#let ni-base = rgb("#a6a6a6")
#let ni-light = rgb("#dedede")
#let ni-dark = rgb("#747474")
#let ig-base = rgb("#f0e266")
#let ig-light = rgb("#fffbb4")
#let ig-dark = rgb("#c9b63c")
#let mag = rgb("#c4327e")
#let blu = rgb("#2f4f90")

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: rgb("#ffffff"), stroke: none)

  // ================= 母源染色体（Mat）=================
  draw.rect(P(88, 60), P(1392, 118), radius: 0.28, fill: mat-base, stroke: 1pt + mat-dark)
  draw.circle(P(100, 89), radius: (0.15, 0.26), fill: mat-light, stroke: 1pt + mat-dark)
  draw.rect(P(118, 68), P(1372, 80), fill: mat-light, stroke: none)
  draw.rect(P(118, 106), P(1372, 114), fill: mat-dark, stroke: none)

  block(244, 302, 60, 118, ni-base, ni-light, ni-dark, "NI")
  block(362, 422, 60, 118, ig-base, ig-light, ig-dark, "IG")
  block(482, 544, 60, 118, ig-base, ig-light, ig-dark, "IG")
  block(666, 722, 60, 118, ni-base, ni-light, ni-dark, "NI")
  block(792, 854, 60, 118, ig-base, ig-light, ig-dark, "IG")
  block(1014, 1072, 60, 118, ig-base, ig-light, ig-dark, "ICE", dashed: true)
  block(1126, 1212, 60, 118, ig-base, ig-light, ig-dark, "IG-NC")
  block(1272, 1330, 60, 118, ni-base, ni-light, ni-dark, "NI")

  draw.content(P(40, 90), text(size: 10pt, weight: "bold", fill: ink)[Mat], anchor: "center")
  draw.content(P(40, 138), text(size: 7.2pt, fill: rgb("#444444"))[母源], anchor: "center")

  tarrow(303, 270, 60, 33, mag)
  tarrow(422, 389, 60, 33, mag)
  tarrow(544, 511, 60, 33, mag)
  tarrow(663, 700, 60, 33, mag)
  tarrow(854, 821, 60, 33, mag)
  tarrow(1330, 1297, 60, 33, mag)
  nosym(1160, 52, 20, ink)

  draw.content(P(1010, 32), text(size: 9pt, weight: "bold", fill: ink)[印记（imprint）], anchor: "center")

  // ================= 父源染色体（Pat）=================
  draw.rect(P(88, 232), P(1392, 290), radius: 0.28, fill: pat-base, stroke: 1pt + pat-dark)
  draw.circle(P(100, 261), radius: (0.15, 0.26), fill: pat-light, stroke: 1pt + pat-dark)
  draw.rect(P(118, 240), P(1372, 252), fill: pat-light, stroke: none)
  draw.rect(P(118, 278), P(1372, 286), fill: pat-dark, stroke: none)

  block(244, 302, 232, 290, ni-base, ni-light, ni-dark, "NI")
  block(362, 422, 232, 290, ig-base, ig-light, ig-dark, "IG")
  block(482, 544, 232, 290, ig-base, ig-light, ig-dark, "IG")
  block(666, 722, 232, 290, ni-base, ni-light, ni-dark, "NI")
  block(792, 854, 232, 290, ig-base, ig-light, ig-dark, "IG")
  block(1014, 1072, 232, 290, ig-base, ig-light, ig-dark, "ICE", dashed: true)
  block(1126, 1212, 232, 290, ig-base, ig-light, ig-dark, "IG-NC")
  block(1272, 1330, 232, 290, ni-base, ni-light, ni-dark, "NI")

  draw.content(P(40, 262), text(size: 10pt, weight: "bold", fill: ink)[Pat], anchor: "center")
  draw.content(P(40, 310), text(size: 7.2pt, fill: rgb("#444444"))[父源], anchor: "center")

  tarrow(303, 270, 232, 205, blu)
  tarrow(663, 700, 232, 205, blu)
  tarrow(1129, 1166, 232, 205, blu)
  tarrow(1330, 1297, 232, 205, blu)
  nosym(403, 224, 20, ink)
  nosym(526, 224, 20, ink)
  nosym(834, 224, 20, ink)

  // ================= 图例 =================
  draw.line(P(60, 322), P(1343, 322), stroke: 0.8pt + rgb("#c5ccd6"))

  // 第一行：染色体来源与基因类型
  draw.rect(P(60, 338), P(112, 360), radius: 0.08, fill: mat-base, stroke: 0.6pt + mat-dark)
  draw.content(P(122, 349), text(size: 7.8pt, fill: ink)[Mat：母源], anchor: "west")
  draw.rect(P(300, 338), P(352, 360), radius: 0.08, fill: pat-base, stroke: 0.6pt + pat-dark)
  draw.content(P(362, 349), text(size: 7.8pt, fill: ink)[Pat：父源], anchor: "west")
  draw.rect(P(540, 338), P(572, 360), fill: ni-base, stroke: 0.6pt + ni-dark)
  draw.content(P(582, 349), text(size: 7.8pt, fill: ink)[NI：非印记基因], anchor: "west")
  draw.rect(P(850, 338), P(882, 360), fill: ig-base, stroke: 0.6pt + ig-dark)
  draw.content(P(892, 349), text(size: 7.8pt, fill: ink)[IG：印记基因], anchor: "west")

  // 第二行：ICE、IG-NC 与表达/沉默符号
  draw.rect(P(60, 376), P(92, 398), fill: ig-base, stroke: (paint: ink, thickness: 0.9pt, dash: (3pt, 2pt)))
  draw.content(P(102, 387), text(size: 7.8pt, fill: ink)[ICE：印记控制元件], anchor: "west")
  draw.rect(P(420, 376), P(452, 398), fill: ig-base, stroke: 0.6pt + ig-dark)
  draw.content(P(462, 387), text(size: 7.8pt, fill: ink)[IG-NC：印记非编码 RNA 基因], anchor: "west")
  draw.line(P(900, 387), P(938, 387), stroke: 1.5pt + mag, mark: (end: "stealth", fill: mag, scale: 0.65))
  draw.content(P(948, 387), text(size: 7.8pt, fill: ink)[表达], anchor: "west")
  draw.circle(P(1046, 387), radius: 10 * u, fill: white, stroke: 1.1pt + ink)
  draw.line(P(1039, 394), P(1053, 380), stroke: 1.1pt + ink)
  draw.content(P(1064, 387), text(size: 7.8pt, fill: ink)[沉默], anchor: "west")

  // 说明行
  draw.content(P(60, 420), text(size: 7.4pt, fill: rgb("#333333"))[说明：印记由 ICE 携带，在双亲之一配子发生中建立并遗传；虚线框表示 ICE 的差异甲基化印记。], anchor: "west")
})
