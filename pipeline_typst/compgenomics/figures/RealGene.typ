// 真实基因示例：A 为 UCSC 基因组浏览器中的 FATE1/CNGA2 基因座；B 为 GenBank 格式 ORIGIN 序列块。原图 1169×809。
#set page(width: 15cm, height: 10.38cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 15.0 / 1169
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1169, 809), fill: white, stroke: none)
  // ===== 面板 A =====
  draw.content(P(34, 42), text(size: 12pt, weight: "bold")[A], anchor: "center")
  draw.rect(P(60, 24), P(1128, 164), fill: white, stroke: 2.8pt + rgb("#111111"))
  // Scale 与 chrX
  draw.content(P(300, 56), text(size: 8pt)[Scale], anchor: "center")
  draw.content(P(300, 92), text(size: 8pt)[chrX:], anchor: "center")
  draw.line(P(360, 58), P(1010, 58), stroke: 0.8pt + black)
  draw.line(P(360, 52), P(360, 64), stroke: 0.8pt + black)
  draw.content(P(640, 66), text(size: 8pt)[10 kb], anchor: "center")
  draw.line(P(1010, 48), P(1010, 64), stroke: 0.8pt + black)
  draw.content(P(1044, 56), text(size: 8pt)[hg18], anchor: "center")
  // 坐标刻度
  for (x, lab) in ((520, "150,640,000"), (720, "150,650,000"), (940, "150,660,000")) {
    draw.content(P(x, 102), text(size: 8pt)[#lab], anchor: "center")
  }
  // 浅蓝条纹轨道与红色竖线
  for k in range(76) {
    let xx = 300 + k * 10.5
    draw.line(P(xx, 34), P(xx, 152), stroke: 1.6pt + rgb("#eef3fb"))
  }
  draw.line(P(238, 34), P(238, 152), stroke: 1.2pt + rgb("#d04040"))
  // 基因模型
  draw.content(P(660, 126), text(size: 10pt, fill: rgb("#1a2a8a"))[RefSeq Genes], anchor: "center")
  draw.content(P(390, 148), text(size: 8.5pt, fill: rgb("#1a2a8a"))[FATE1], anchor: "center")
  draw.line(P(430, 148), P(600, 148), stroke: 1.0pt + rgb("#1a2a8a"))
  for x in (456, 472, 488, 504, 520, 536) {
    draw.line(P(x, 144), P(x + 5, 148), P(x, 152), stroke: 0.8pt + rgb("#1a2a8a"))
  }
  draw.rect(P(578, 140), P(588, 156), fill: rgb("#1a2a8a"), stroke: none)
  draw.rect(P(438, 142), P(446, 154), fill: rgb("#1a2a8a"), stroke: none)
  draw.content(P(760, 148), text(size: 8.5pt, fill: rgb("#1a2a8a"))[CNGA2], anchor: "center")
  draw.line(P(800, 148), P(1075, 148), stroke: 1.0pt + rgb("#1a2a8a"))
  for x in (826, 852, 878, 904, 930, 956, 982, 1008) {
    draw.line(P(x, 144), P(x + 5, 148), P(x, 152), stroke: 0.8pt + rgb("#1a2a8a"))
  }
  draw.rect(P(1040, 138), P(1064, 158), fill: rgb("#1a2a8a"), stroke: none)
  draw.rect(P(990, 140), P(1000, 156), fill: rgb("#1a2a8a"), stroke: none)

  // ===== 面板 B =====
  draw.content(P(34, 204), text(size: 12pt, weight: "bold")[B], anchor: "center")
  draw.rect(P(60, 188), P(1128, 798), fill: white, stroke: 2.8pt + rgb("#111111"))
  draw.content(P(90, 222), text(size: 9pt, weight: "bold")[ORIGIN], anchor: "west")
  let seq = (
    "gaggttgattt tctgagtgtg actcctctgt tcctggcacc ctgtgcatcc ttagccatag",
    "cttacaagag aacagctggt tgtgatggca ggaggccctc ccaacaccaa ggcggagatg",
    "gaaatgtccc tggcagaaga actgaatcat ggacgccaag gggaaaacca agagcacctg",
    "gtgatagcag gtgaggatcc cctaaaatac ccctaggcta cagccaactg tgtagatacg",
    "tgtctatacc tgtgcatgtg tgtgttggaa aaggtgcatg tgtgcacgga agtgtttgca",
    "catctgtgtg ttggccgggc ttcgaggatt tgtgggttga tgtaagggag ctaggggaaa",
    "agggatagat gatgtgagca tttttccctg ggagggagga ggatgggaac aacatgtgta",
    "gtacctctgt ctccccctta tccaagccac cacagtctct gttgcaaaat actcagaggg",
    "ctcaaattat gagaccagag atcaattctc tctcccaatc ctccaattca ttttcctgcc",
    "atttggagga aaatccaaat tccatgatct ataagattgt atcagcctcc tcaaaacgtt",
    "tcatgctatg atatagacag aaaataccat ttctatagca cacaaaggaa tccagatcac",
    "attgcattta tgtttgtct tacgatgctc caagcctgct tcttccccca aagaccttgc",
    "atttgctgtt tcctctgcct ggaatgctct ttccctcaat ttcccagggc tgggtccttt",
    "ttttccttca ggtccccacc tcaattgctg tctcctactt ttctaggagg agccctttcc",
    "ttccactatg ttaccctgtt ttgatcattt atggagcctg catctctctg tctgcatttg",
    "caaggataga ttgctttctg ttttacacct gtcattcccc cttatacaca aacagatggt",
    "cagttccttg atagctggaa tcttgttctt ggtcattggt ctctaggtta ctggagagta",
  )
  for (k, s) in seq.enumerate() {
    let yy = 260 + k * 32
    draw.content(P(162, yy), text(size: 7.2pt, font: ("DejaVu Sans Mono", "Consolas"))[#(1 + k * 60)], anchor: "east")
    draw.content(P(184, yy), text(size: 7.2pt, font: ("DejaVu Sans Mono", "Consolas"))[#s], anchor: "west")
  }
})
