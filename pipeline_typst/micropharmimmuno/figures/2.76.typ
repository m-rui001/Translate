// =====================================================================
// 图 2.76 —— 局限性转导（specialized transduction）：5 个步骤
// 原图：2.76.jpg（936×374）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 374
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

#let cellf = rgb("#d4eaf0")
#let cellb = rgb("#a88ab0")
#let dna = rgb("#d0286a")
#let teal = rgb("#2a8a90")
#let gray = rgb("#7a7a7a")
#let boxbg = rgb("#fbeeda")
#let phagec = rgb("#d8d2e8")

#let bact(cx, cy, rx: 54, ry: 70) = {
  let pts = range(40).map(i => {
    let t = i / 40 * 2 * calc.pi
    (cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  curve(pts, fill: cellf, stroke: st(cellb, 2.2pt), close: true)
}
#let chrom(cx, cy, h: 96, w: 28, phase: 0.0) = {
  let pts = range(40).map(i => {
    let t = i / 39
    let y = cy - h / 2 + t * h
    let x = cx + w * 0.42 * calc.sin(t * 3.2 * calc.pi + phase) + 4 * calc.sin(t * 1.4 * calc.pi)
    (x, y)
  })
  curve(pts, stroke: st(dna, 3.4pt))
}
#let phage(x, y, s: 1.0) = {
  let hd = range(6).map(i => (x + 9 * s * calc.cos(i * 60deg + 30deg), y - 15 * s + 9 * s * calc.sin(i * 60deg + 30deg)))
  curve(hd, fill: phagec, stroke: st(rgb("#6a6a8a"), 1.5pt), close: true)
  draw.line(P(x, y - 6 * s), P(x, y + 8 * s), stroke: st(rgb("#7a8aa8"), 2.4pt))
  for dx in (-8, -4, 4, 8) {
    draw.line(P(x, y + 8 * s), P(x + dx * s, y + 16 * s), stroke: st(rgb("#5a6a88"), 1.3pt))
  }
}
#let garr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(gray, 4.6pt),
    mark: (end: "triangle", fill: gray, scale: 1.8))
#let numbox(x, y, w, h, n, head, lines) = {
  rect(x, y, x + w, y + h, fill: boxbg, stroke: st(rgb("#f0e0b8"), 0.6pt), radius: 3pt)
  circle(x + 16, y + 18, 11, fill: rgb("#fbe8d0"), stroke: st(rgb("#a86828"), 1.1pt))
  txt(x + 16, y + 17, str(n), size: 8.6pt, weight: "bold")
  let yy = y + 8
  for i in range(head.len()) {
    txt(x + 32, yy + i * 18, head.at(i), size: 7.6pt, weight: "bold", anchor: "west")
  }
  yy += head.len() * 18 + 2
  for i in range(lines.len()) {
    txt(x + 10, yy + i * 16, lines.at(i), size: 7.0pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排 5 个细胞 =================
  // 1 感染
  bact(76, 88)
  chrom(78, 96, h: 92)
  phage(40, 20, s: 0.9)
  draw.line(P(38, 38), P(46, 62), stroke: st(teal, 3pt))
  // 2 整合
  bact(258, 86)
  chrom(254, 96, h: 92)
  curve(((236, 114), (250, 90), (266, 106), (278, 88)), stroke: st(teal, 3.4pt))
  // 3 切出
  bact(404, 88)
  chrom(404, 96, h: 92)
  // 游离的青绿色小片段（切出的噬菌体 DNA）
  curve(((368, 130), (378, 116), (392, 122), (402, 108)), stroke: st(teal, 3pt))
  // 4 感染新细胞（含噬菌体，内有噬菌体 DNA + 细菌 DNA）
  bact(566, 88)
  chrom(560, 96, h: 92)
  curve(((552, 128), (562, 112), (576, 120), (584, 104)), stroke: st(teal, 3.4pt))
  phage(566, 26, s: 0.85)
  // 5 重组
  bact(828, 88)
  chrom(824, 96, h: 92)
  curve(((806, 120), (820, 98), (836, 112), (850, 94)), stroke: st(teal, 3.4pt))

  // 上排细胞间灰色箭头
  for (x0, x1) in ((134, 174), (316, 344), (462, 488), (624, 650)) {
    garr((x0, 88), (x1, 88))
  }

  // 4 → 3.5? 原图中第 4 个细胞上方有噬菌体释放；切出的 DNA 到新衣壳
  // 第 3-4 之间：切出 DNA 与衣壳组装（4 个细胞上方小噬菌体已画）

  // ================= 底部 5 个说明框 =================
  numbox(2, 240, 150, 132, 1, ("病毒吸附", "与穿入"),
         ("噬菌体", "感染细胞。"))
  numbox(176, 240, 150, 132, 2, ("整合",),
         ("噬菌体 DNA", "整合进入", "宿主基因组。"))
  numbox(340, 232, 132, 140, 3, ("切离",),
         ("噬菌体从细菌", "染色体切离，", "携带小段细菌", "DNA，并包装进", "新形成的衣壳。"))
  numbox(490, 240, 134, 132, 4, ("感染",),
         ("含病毒与细菌", "DNA 的噬菌体", "感染新的", "宿主细胞。"))
  numbox(642, 240, 288, 132, 5, ("重组",),
         ("噬菌体 DNA 连同附着的", "细菌 DNA 一起整合进", "新细胞。"))
})
