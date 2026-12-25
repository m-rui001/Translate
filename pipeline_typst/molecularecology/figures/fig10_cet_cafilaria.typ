// =====================================================================
// 图 10  原生生物 Cafileria marina 的线粒体基因组
// 原图：pipeline_typst/molecularecology/figures/fig10_cet_cafilaria.png（1010×1024 px）
// 环状基因组共 42,797 bp；外环为编码基因/ORF/tRNA/rRNA（按图例着色），
// 内环灰色带 + 柱状曲线为 GC 含量；图例在左下角。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1010
#let H = 1024 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

// 环形扇区（角度以正上方为 0°，顺时针；坐标 y 向下）
#let annular(cx, cy, r0, r1, a0, a1, fill) = {
  let pts = ()
  let n = 20
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r1 * calc.sin(a), cy - r1 * calc.cos(a)))
  }
  for i in range(n + 1) {
    let a = (a1 - (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r0 * calc.sin(a), cy - r0 * calc.cos(a)))
  }
  poly(pts, area: fill, close: true)
}

#let c-nad = rgb("#ffd400")
#let c-cox = rgb("#f49ac2")
#let c-atp = rgb("#a2c617")
#let c-orf = rgb("#3fb6b0")
#let c-ssu = rgb("#d6a877")
#let c-lsu = rgb("#8b6b3f")
#let c-trna = rgb("#1f3a7a")
#let c-rrna = rgb("#e02020")
#let c-cob = rgb("#9fbf3a")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1010, 1024), fill: white, stroke: none)

  let cx = 505
  let cy = 455
  let r-out = 438
  let r-in = 400

  // 外环底色（黑色背景），内圈白色
  cir(P(cx, cy), (r-out + 2) * u, fill: ink, stroke: none)
  cir(P(cx, cy), (r-in - 2) * u, fill: white, stroke: none)

  // 基因块：(起点角度, 终点角度, 颜色, 标签)
  let genes = (
    (0, 6, c-ssu, "orf259"), (6, 10, c-lsu, ""), (10, 18, c-orf, "orf251"),
    (18, 28, c-nad, "nad7"), (28, 36, c-trna, "trnQ(M)"), (36, 44, c-cob, "cob"),
    (44, 49, c-ssu, "rps14"), (49, 58, c-trna, "trnF/Y/K"), (58, 72, c-cox, "cox1"),
    (72, 80, c-trna, "trnI/M/L"), (80, 84, c-atp, "atp9"), (84, 100, c-rrna, "rnl"),
    (100, 116, c-rrna, "rns"), (116, 122, c-trna, "trnN/E/R"), (122, 130, c-nad, "nad6"),
    (130, 138, c-orf, "orf197"), (138, 148, c-cox, "cox3"), (148, 151, c-trna, ""),
    (151, 156, c-ssu, "rps10"), (156, 166, c-atp, "atp6"), (166, 182, c-atp, "atp1"),
    (182, 186, c-lsu, "rpl31"), (186, 198, c-orf, "orf316"), (198, 216, c-nad, "nad4"),
    (216, 224, c-orf, "orf166"), (224, 228, c-ssu, "rps19"), (228, 238, c-lsu, "rpl2"),
    (238, 242, c-ssu, "rps13"), (242, 260, c-nad, "nad5"), (260, 278, c-ssu, "rps3"),
    (278, 286, c-lsu, "rpl16"), (286, 290, c-ssu, "rps12"), (290, 300, c-nad, "nad1"),
    (300, 303, c-trna, "trnP"), (303, 310, c-ssu, "rps8"), (310, 322, c-ssu, "rps4"),
    (322, 324, c-trna, ""), (324, 340, c-nad, "nad2"), (340, 350, c-orf, "orf251"),
    (350, 356, c-lsu, "trnD"), (356, 360, c-lsu, "trnG"),
  )
  for (a0, a1, col, lab) in genes {
    annular(cx, cy, r-in, r-out, a0, a1, col)
    if lab != "" {
      let am = (a0 + a1) / 2
      let lr = r-out + 30
      let a = am * 1deg
      let lx = cx + lr * calc.sin(a)
      let ly = cy - lr * calc.cos(a)
      let rot = if am > 90 and am < 270 { am + 180 } else { am }
      draw.content(P(lx, ly), text(size: 5.5pt, rotate(rot * 1deg, reflow: true, lab)), anchor: "center")
    }
  }

  // 内环 GC 带（灰色）与柱状曲线
  annular(cx, cy, 290, 340, 0, 360, rgb("#d9d9d9"))
  for i in range(420) {
    let a = i * (360 / 420) * 1deg
    let h = 30 + 28 * (0.5 + 0.5 * calc.sin(i * 0.53) * calc.sin(i * 0.127 + 1.3)) + 8 * calc.sin(i * 2.1)
    let x0 = cx + 250 * calc.sin(a)
    let y0 = cy - 250 * calc.cos(a)
    let x1 = cx + (250 + h) * calc.sin(a)
    let y1 = cy - (250 + h) * calc.cos(a)
    ln(P(x0, y0), P(x1, y1), thick: 0.45pt, fill: rgb("#9a9a9a"))
  }
  cir(P(cx, cy), 250 * u, fill: white, stroke: 0.6pt + rgb("#bbbbbb"))

  // 中心文字
  draw.content(P(cx, cy - 45), text(size: 11pt, style: "italic", lang: "en")[Cafileria marina], anchor: "center")
  tx(P(cx, cy + 5), "mitochondrial genome", size: 11pt)
  tx(P(cx, cy + 50), "42,797 bp", size: 11pt)

  // 左下角图例
  let legend = (
    (c-nad, "complex I (NADH dehydrogenase)"),
    (c-cob, "complex III (ubiquinol cytochrome c reductase)"),
    (c-cox, "complex IV (cytochrome c oxidase)"),
    (c-atp, "ATP synthase"),
    (c-ssu, "ribosomal proteins (SSU)"),
    (c-lsu, "ribosomal proteins (LSU)"),
    (c-orf, "ORFs"),
    (c-trna, "transfer RNAs: C(gca), D(gtc), E(ttc), F(gaa), H(gtg), I(gat), K(ttt), L(taa), L(tag), 3xM(cat), N(gtt), P(tgg), Q(ttg), R(tct), S(gct), S(tga), V(tac), W(tca), Y(gta)"),
    (c-rrna, "ribosomal RNAs"),
  )
  for (i, (col, name)) in legend.enumerate() {
    let y = 742 + i * 28
    rc(P(3, y - 10), P(29, y + 10), fill: col, stroke: 0.8pt + ink)
    tx(P(38, y), name, size: 6.2pt, anchor: "west")
  }
})
