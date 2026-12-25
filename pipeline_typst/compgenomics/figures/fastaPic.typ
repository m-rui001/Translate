// FASTA 文件格式示例：以大于号开头的描述行，后接多行核苷酸序列。原图 1771×590。
#set page(width: 15cm, height: 4.996cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 15.0 / 1771
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#e02050")

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1771, 590), fill: white, stroke: none)
  let lines = (
    ">NG_008679.1:5001-38170 Homo sapiens paired box 6 (PAX6)",
    "ACCCTCTTTTCTTATCATTGACATTTAAACTCTGGGGCAGGTCCTCGCGTAGAACGCGGCTGTCAGATCT",
    "GCCACTTCCCCTGCCGAGCGGCGGTGAGAAGTGTGGGAACCGGCGCTGCCAGGCTCACCTGCCTCCCCGC",
    "CCTCCGCTCCCAGGTAACCGCCCGGGCTCCGGCCCCGGCCCCGGCTCGGGGCCCGCGGGGCCTCTCCGCTG",
    "CCAGCGACTGCTGTTCCCCAAATCAAAGCCCGCCCCAAGTGGCCCCGGGGCTTGATTTTTGCTTTTAAAAG",
    "GAGGCATACAAAGATGGAAGCGAGTTACTGAGGGAGGGATAGGAAGGGGGGTGGAGGAGGGACTTGTCTT",
  )
  let y0 = 34
  let lh = 46
  for (k, s) in lines.enumerate() {
    draw.content(P(20, y0 + k * lh), text(size: 9.4pt)[#s], anchor: "west")
  }
  // 左侧注释：Header line 指向第一行，Sequence 指向其后的序列行
  draw.content(P(20, 466), text(size: 9pt, fill: red)[标题行], anchor: "west")
  draw.line(P(8, 466), P(8, 36), stroke: 1.4pt + red)
  draw.content(P(20, 545), text(size: 9pt, fill: red)[Sequence], anchor: "west")
})
