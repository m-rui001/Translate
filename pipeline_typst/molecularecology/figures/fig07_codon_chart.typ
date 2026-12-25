// =====================================================================
// 图 7  标准遗传密码表（mRNA 密码子与氨基酸对应关系）
// 原图：pipeline_typst/molecularecology/figures/fig07_codon_chart.png（1024×964 px）
// 行 = 第一碱基，列 = 第二碱基，右侧 = 第三碱基；
// 红色格为终止密码子（STOP），绿色格为起始密码子 AUG（met START）。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1024
#let H = 964 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")

#let c-u = rgb("#cfe2f3")
#let c-c = rgb("#d9ead3")
#let c-a = rgb("#fff2cc")
#let c-g = rgb("#f4cccc")
#let c-gray = rgb("#d9d9d9")
#let c-red = rgb("#cc3333")
#let c-green = rgb("#93c47d")

// 四个大行（第一碱基 U/C/A/G）的数据：每列 4 个密码子 + 4 个氨基酸标签
#let rows = (
  (
    "U", c-u,
    (
      (("UUU", "UUC", "UUA", "UUG"), ("phe", "phe", "leu", "leu")),
      (("UCU", "UCC", "UCA", "UCG"), ("ser", "ser", "ser", "ser")),
      (("UAU", "UAC", "UAA", "UAG"), ("tyr", "tyr", "STOP", "STOP")),
      (("UGU", "UGC", "UGA", "UGG"), ("cys", "cys", "STOP", "trp")),
    ),
  ),
  (
    "C", c-c,
    (
      (("CUU", "CUC", "CUA", "CUG"), ("leu", "leu", "leu", "leu")),
      (("CCU", "CCC", "CCA", "CCG"), ("pro", "pro", "pro", "pro")),
      (("CAU", "CAC", "CAA", "CAG"), ("his", "his", "gln", "gln")),
      (("CGU", "CGC", "CGA", "CGG"), ("arg", "arg", "arg", "arg")),
    ),
  ),
  (
    "A", c-a,
    (
      (("AUU", "AUC", "AUA", "AUG"), ("ile", "ile", "ile", "met\nSTART")),
      (("ACU", "ACC", "ACA", "ACG"), ("thr", "thr", "thr", "thr")),
      (("AAU", "AAC", "AAA", "AAG"), ("asn", "asn", "lys", "lys")),
      (("AGU", "AGC", "AGA", "AGG"), ("ser", "ser", "arg", "arg")),
    ),
  ),
  (
    "G", c-u,
    (
      (("GUU", "GUC", "GUA", "GUG"), ("val", "val", "val", "val")),
      (("GCU", "GCC", "GCA", "GCG"), ("ala", "ala", "ala", "ala")),
      (("GAU", "GAC", "GAA", "GAG"), ("asp", "asp", "glu", "glu")),
      (("GGU", "GGC", "GGA", "GGG"), ("gly", "gly", "gly", "gly")),
    ),
  ),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1024, 964), fill: white, stroke: none)

  // 顶部灰色表头
  rc(P(18, 10), P(1005, 50), fill: c-gray, stroke: 1pt + ink)
  tx(P(512, 30), "Second Base", size: 12pt, weight: "bold")

  // 行表头：First Base + U/C/A/G
  let cols = ((100, 307, "U", c-u), (307, 513, "C", c-c), (513, 720, "A", c-a), (720, 918, "G", c-g))
  rc(P(18, 52), P(100, 106), fill: c-gray, stroke: 1pt + ink)
  tx(P(59, 72), "First", size: 9pt, weight: "bold")
  tx(P(59, 90), "Base", size: 9pt, weight: "bold")
  for (x0, x1, s, col) in cols {
    rc(P(x0, 52), P(x1, 106), fill: col, stroke: 1pt + ink)
    tx(P((x0 + x1) / 2, 79), s, size: 11pt)
  }
  rc(P(918, 52), P(1005, 106), fill: c-gray, stroke: 1pt + ink)
  tx(P(961, 72), "Third", size: 9pt, weight: "bold")
  tx(P(961, 90), "Base", size: 9pt, weight: "bold")

  // 左侧第一碱基竖条
  let ys = (106, 318, 530, 740, 950)
  for (ri, row) in rows.enumerate() {
    let (base, col, _) = row
    rc(P(18, ys.at(ri)), P(100, ys.at(ri + 1)), fill: col, stroke: 1pt + ink)
    tx(P(59, (ys.at(ri) + ys.at(ri + 1)) / 2), base, size: 11pt)
  }

  // 右侧第三碱基竖列（U,C,A,G 循环）
  let third = (("U", c-u), ("C", c-c), ("A", c-a), ("G", c-g))
  for i in range(16) {
    let y0 = 106 + i * 52.75
    let (s, col) = third.at(calc.rem(i, 4))
    rc(P(918, y0), P(1005, y0 + 52.75), fill: col, stroke: 1pt + ink)
    tx(P(961, y0 + 26), s, size: 11pt)
  }

  // 表格主体
  let codon-x = ((100, 207), (307, 410), (513, 615), (720, 820))
  let aa-x = ((207, 307), (410, 513), (615, 720), (820, 918))
  let cellh = 52.75

  for (ri, row) in rows.enumerate() {
    let (base, col, colsdata) = row
    let yb = ys.at(ri)
    for (ci, entry) in colsdata.enumerate() {
      let (codons, aas) = entry
      // 4 个密码子格
      for k in range(4) {
        let x0 = codon-x.at(ci).at(0)
        let x1 = codon-x.at(ci).at(1)
        let y0 = yb + k * cellh
        let codon = codons.at(k)
        let f = if codon == "UAA" or codon == "UAG" or codon == "UGA" { c-red } else if codon == "AUG" { c-green } else { white }
        let tc = if f == c-red { white } else { ink }
        rc(P(x0, y0), P(x1, y0 + cellh), fill: f, stroke: 1pt + ink)
        tx(P((x0 + x1) / 2, y0 + cellh / 2), codon, size: 9pt, fill: tc)
      }
      // 氨基酸（可能纵向合并）
      let k = 0
      while k < 4 {
        let aa = aas.at(k)
        let k2 = k
        while k2 + 1 < 4 and aas.at(k2 + 1) == aa { k2 += 1 }
        let ax0 = aa-x.at(ci).at(0)
        let ax1 = aa-x.at(ci).at(1)
        let y0 = yb + k * cellh
        let y1 = yb + (k2 + 1) * cellh
        let f = if aa == "STOP" { c-red } else if aa == "met\nSTART" { c-green } else { white }
        rc(P(ax0, y0), P(ax1, y1), fill: f, stroke: 1pt + ink)
        if aa == "met\nSTART" {
          tx(P((ax0 + ax1) / 2, y0 + cellh * 0.32), "met", size: 8pt)
          tx(P((ax0 + ax1) / 2, y0 + cellh * 0.66), "START", size: 8pt)
        } else if aa == "STOP" {
          tx(P((ax0 + ax1) / 2, (y0 + y1) / 2), "STOP", size: 9pt, fill: white)
        } else {
          tx(P((ax0 + ax1) / 2, (y0 + y1) / 2), aa, size: 9pt)
        }
        k = k2 + 1
      }
    }
  }
})
