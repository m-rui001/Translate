// 图 2.36 —— 单倍型结构：11 个果蝇品系在 3.4 kb 区域 SNP 位置的基因型
// 原图 3877×1212，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3877
#let H = 1212
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#2b34c9")
  let rd = rgb("#d02a1e")
  let o = rgb("#333333")
  let h = 12pt
  // 顶部双箭头与标题
  ln((620, 45), (3780, 45), stroke: st(o, 2pt), mark: (start: "stealth", end: "stealth", scale: 0.7, fill: o))
  txt(1800, 70, "SNP POSITIONS IN 3.4 KB REGION", size: h)
  // 左侧说明
  arr((105, 190), (105, 90), col: o, t: 2pt, scale: 0.5)
  txt(10, 330, "SEQUENCES", size: h, anchor: "west")
  txt(50, 385, "FOR 11", size: h, anchor: "west")
  txt(30, 440, "FLY LINES", size: h, anchor: "west")
  arr((105, 500), (105, 610), col: o, t: 2pt, scale: 0.5)
  // 11 行序列
  let base = ("C","C","G","C","A","A","T","A","A","T","G","G","G","C","G","C","T","A","C","C","C","C","C","A","C","C","T","C","C","T","C","A","G","A","C","A","G","C","C","T")
  let seqs = (
    "CCGCAATAATGGGCGCTACTTTCACAATAACCCACTAGACAGCCT",
    "CCCCAATATGGGCGCTACTTTCACAATAACCCACTAGACAGCCT",
    "CCGCAATATGGGCGCTACTACCCCGGAAATCTCCACTAACAGATCA",
    "CCGCAATATGGGCGCTAGTCCCCGGAAATCTCCACTAACATACCT",
    "CGCGAGATAAGTCGGTCGGTCCCCGGAAATCTCCACTAAGTCCAGCCT",
    "CCCCAATATGGGCGCTAGACCCCCGGAAATCTCTATTTCACAGCTT",
    "CCCCAATATGGGCGCTAGACCCCCGGAAATCTGCTCTCCGCCAGCCT",
    "TGCAGATAAGTCGGTCGGGCGACCCCCGGAAATCTGTCTCCGCCAGCCT",
    "TGCAGATAAGTCGGTCGGGCGACCCCCGGAAATCTGTCTCCGCCAGCCT",
    "TGCAGATAAGTCGGTCGGGCGACCCCCGGAAATCTGTCTCCGCCAGCCT",
    "TGCAGGGGAGGGCTCGACCCCACGGGATCTGTCTCCGCCAGCCT",
  )
  for (i, s) in seqs.enumerate() {
    let y = 130 + i * 62
    let n = s.codepoints().len()
    for (j, ch) in s.codepoints().enumerate() {
      let x = 280 + j * (3400.0 / 46)
      if j >= 46 { continue }
      txt(x, y, ch, size: 14pt, fill: bl)
    }
    // 少量红色变异位点（按原图大致位置）
    let redpos = if i < 2 { (10, 11, 18, 19, 20, 21, 22, 23, 24, 25, 28, 29, 30) } else if i < 6 { (10, 11, 16, 17, 18, 19, 20, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33) } else if i < 10 { (0, 1, 2, 3, 4, 5, 10, 11, 15, 16, 17, 18, 19, 20, 35, 36, 37, 38, 39, 40, 41, 42) } else { (0, 1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 18, 19, 20, 21, 22, 23, 24, 25, 35, 36, 37, 38, 39, 40, 41, 42) }
    for j in redpos {
      if j < n {
        let x = 280 + j * (3400.0 / 46)
        txt(x, y, s.at(j), size: 14pt, fill: rd)
      }
    }
  }
  // 方框：共享单倍型
  rect(430, 95, 710, 770, stroke: st(o, 2.4pt))
  rect(790, 95, 900, 390, stroke: st(o, 2.4pt))
  rect(1000, 390, 1900, 390, stroke: st(o, 2.4pt))
  rect(1400, 270, 2550, 620, stroke: st(o, 2.4pt))
  rect(495, 460, 780, 770, stroke: st(o, 2.4pt))
  // 底部括号 SHARED HAPLOTYPES
  curve(((520, 780), (600, 840), (720, 840), (800, 800)), stroke: st(o, 2.2pt))
  curve(((800, 800), (880, 840), (1000, 850), (1080, 820)), stroke: st(o, 2.2pt))
  txt(900, 880, "SHARED", size: h)
  txt(870, 945, "单倍型", size: h)
})
