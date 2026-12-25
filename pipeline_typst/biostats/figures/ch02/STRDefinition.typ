// 图 2.x —— STR 定义示意：三名男性的 SNP 与微卫星重复数（原图 2415×633）
// 三行 DNA 序列；SNP 位点分别以红色 C / 紫色 T 标出；微卫星区用蓝色括号与橙色重复下划线标注。
#import "/figures/_vec_common.typ": *
#let W = 2415
#let H = 633
#let u = 14 / W
#let blue = rgb("#2B3F9E")
#let purple = rgb("#7A3FA6")
#let red = rgb("#D8262C")
#let orange = rgb("#E8752A")

// 画一行序列：seq 为 (字符, 颜色) 序列，x0 起始，y 基线
#let seqrow(P, x0, y, chars, size: 15pt, cw: 43) = {
  for i in range(chars.len()) {
    let (ch, c) = chars.at(i)
    draw.content(P(x0 + i * cw, y), anchor: "west", text(size: size, weight: "bold", fill: c, font: ("Times New Roman", "Noto Serif SC"), ch))
  }
}

#fig(W, H, u, P => {
  let ink = rgb("#111111")
  let f = ("Arial", "Noto Sans SC")
  // 顶部标注
  draw.content(P(560, 45), anchor: "center", text(size: 13pt, fill: blue, font: f, "SNP"))
  arrow(P, 560, 75, 560, 135, paint: blue, sw: 2pt, hs: 16)
  draw.content(P(1125, 45), anchor: "center", text(size: 14pt, fill: blue, font: f, "微卫星"))
  // 蓝色括号（水平线 + 两端短竖线 + 中央短竖线）
  seg(P, 735, 105, 1520, 105, paint: blue, sw: 2pt)
  seg(P, 735, 105, 735, 155, paint: blue, sw: 2pt)
  seg(P, 1520, 105, 1520, 155, paint: blue, sw: 2pt)
  seg(P, 1125, 105, 1125, 80, paint: blue, sw: 2pt)

  // 三行标签与序列
  let base = "GTAC"
  let tail = "TGGTGAT..."
  // 第 1 行
  draw.content(P(10, 200), anchor: "west", text(size: 13pt, weight: "bold", font: f, "雄性 1"))
  seqrow(P, 330, 200, (("G", ink), ("T", ink), ("A", ink), ("C", ink), ("C", red), ("A", ink), ("G", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("G", ink), ("G", ink), ("T", ink), ("G", ink), ("A", ink), ("T", ink), (".", ink), (".", ink), (".", ink)))
  // 第 2 行
  draw.content(P(10, 390), anchor: "west", text(size: 13pt, weight: "bold", font: f, "雄性 2"))
  seqrow(P, 330, 390, (("G", ink), ("T", ink), ("A", ink), ("C", ink), ("T", purple), ("A", ink), ("G", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("G", ink), ("G", ink), ("T", ink), ("G", ink), ("A", ink), ("T", ink), (".", ink), (".", ink), (".", ink)))
  // 第 3 行
  draw.content(P(10, 570), anchor: "west", text(size: 13pt, weight: "bold", font: f, "雄性 3"))
  seqrow(P, 330, 570, (("G", ink), ("T", ink), ("A", ink), ("C", ink), ("T", purple), ("A", ink), ("G", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("A", ink), ("C", ink), ("T", ink), ("G", ink), ("G", ink), ("T", ink), ("G", ink), ("A", ink), ("T", ink), (".", ink), (".", ink), (".", ink)))

  // 橙色重复下划线：每行按重复次数在 ACT 三联上画短横线
  let underline(P, x0, y, n) = {
    for k in range(n) {
      seg(P, x0 + k * 3 * 43 + 2, y, x0 + (k * 3 + 3) * 43 - 4, y, paint: orange, sw: 2.2pt)
    }
  }
  // 雄性 1：5 次重复（从 A 位即索引 8 开始）
  underline(P, 330 + 8 * 43, 232, 5)
  draw.content(P(330 + 13 * 43, 270), anchor: "center", text(size: 12pt, fill: orange, font: f, "5 次重复"))
  // 雄性 2：6 次重复（索引 9 开始）
  underline(P, 330 + 9 * 43, 422, 6)
  draw.content(P(330 + 15 * 43, 460), anchor: "center", text(size: 12pt, fill: orange, font: f, "6 次重复"))
  // 雄性 3：7 次重复（索引 9 开始）
  underline(P, 330 + 9 * 43, 602, 7)
  draw.content(P(330 + 16 * 43, 585), anchor: "center", text(size: 12pt, fill: orange, font: f, "7 次重复"))
}, font: ("Arial", "Noto Sans SC"))
