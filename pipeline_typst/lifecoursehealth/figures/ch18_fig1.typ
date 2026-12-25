// ============================================================
//  图 18.1（原 ch18_fig1.png） 食物对健康重要性认识的演变：
//  从“食物即药物”到维生素/抗生素、微量元素、DNA/遗传学与表观遗传学，
//  围成循环并标注各阶段的营养学进展。
//  原图 1302×859；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1302
#let H = 859
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let blue = rgb("#1f5fa8")
  let box-blue = rgb("#4f81bd")
  let ring = rgb("#d5dbe2")

  // ---------- 背景环形（灰色粗带）----------
  curve(((850, 180), (1010, 250), (1055, 480), (985, 640), (900, 695)), stroke: st(ring, 14pt))
  curve(((870, 700), (760, 790), (590, 790), (420, 720), (350, 580), (300, 470)), stroke: st(ring, 14pt))
  curve(((310, 450), (340, 330), (410, 235), (455, 190)), stroke: st(ring, 14pt))
  pl(((465, 180), (398, 150), (415, 225)), fill: ring, stroke: none, close: true)

  // ---------- 五个蓝色圆角阶段框 ----------
  let sbox(x0, y0, x1, y1, rows) = {
    rect(x0, y0, x1, y1, fill: box-blue, stroke: st(rgb("#37659a"), 1.4pt), radius: 22pt)
    mtext((x0 + x1) / 2, (y0 + y1) / 2 - (rows.len() - 1) * 17, rows, dy: 34, size: 10.4pt, fill: white)
  }
  sbox(475, 115, 835, 298, ([食物即药物], [公元前 1500–1900], [未来？？]))
  sbox(785, 332, 1145, 498, ([维生素与抗生素的发现], [1900–1950]))
  sbox(728, 672, 1082, 845, ([“营养主义”], [微量元素的发现], [1950–1980]))
  sbox(232, 672, 625, 845, ([DNA/遗传学], [生物活性膳食成分], [1980–2000]))
  sbox(160, 332, 520, 508, ([表观遗传学], [营养素—基因], [调节因子], [1990–至今]))

  // ---------- 周围蓝色说明 ----------
  mtext(225, 250, ([营养与], [微生物组]), dy: 26, size: 9.0pt, fill: blue)
  mtext(1065, 205, ([缺乏性疾病的], [认识]), dy: 26, size: 9.0pt, fill: blue)
  mtext(135, 535, ([理解其他食物成分的], [作用：营养素的], [吸收/代谢]), dy: 26, size: 8.6pt, fill: blue)
  mtext(558, 535, ([发现营养素的], [“新”作用]), dy: 26, size: 8.8pt, fill: blue)
  mtext(1135, 535, ([强调药物与补充剂], [加工与强化食品], [的爆发式增长]), dy: 26, size: 8.6pt, fill: blue)

  // ---------- 标题（“食物”红色强调）----------
  txt(385, 25, [食物], size: 14.0pt, weight: "bold", fill: rgb("#c0392b"), anchor: "west")
  txt(478, 25, [对健康重要性认识的演变], size: 14.0pt, weight: "bold", fill: blue, anchor: "west")
}, length: 1cm))
