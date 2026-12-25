// =====================================================================
// 图 4  利用 ABI 测序仪进行桑格测序得到的色谱图局部 DNA 序列
// 原图：pipeline_typst/molecularecology/figures/fig04_sanger_trace.png（300×165 px）
// 四种荧光染料对应四色峰：G 黑、A 绿、C 蓝、T 红；
// 顶部碱基序列为自动判读结果，每 10 个碱基有一个标记竖线。
// =====================================================================
#import "../figkit.typ": *

#let W = 12
#let u = W / 300
#let H = 165 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#let cols = (
  "G": rgb("#222222"),
  "A": rgb("#2e9e3e"),
  "C": rgb("#2e6fd0"),
  "T": rgb("#d33a3a"),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(300, 165), fill: white, stroke: none)

  // 30 个碱基及每个峰的相对高度
  let seq = ("G", "A", "A", "C", "T", "T", "A", "A", "C", "A", "C", "C", "C", "T", "A", "G", "C", "C", "A", "T", "C", "C", "T", "T", "C", "C", "A", "C")
  let hs = (0.35, 0.86, 0.52, 0.62, 0.78, 0.72, 0.80, 0.42, 0.55, 0.38, 0.66, 0.60, 0.50, 0.58, 0.72, 0.40, 0.34, 0.82, 0.45, 0.32, 0.74, 0.56, 0.68, 0.74, 0.60, 0.50, 0.44, 0.66)

  // 基线
  ln(P(0, 158), P(300, 158), thick: 0.3pt, fill: rgb("#cccccc"))

  // 四条荧光曲线：对每个碱基位置生成高斯峰
  for b in ("G", "A", "C", "T") {
    let pts = ()
    for i in range(0, 300) {
      let x = i
      let y = 0.0
      for (j, s) in seq.enumerate() {
        if s == b {
          let xc = 10 + j * 9.5
          let d = (x - xc) / 2.3
          y += hs.at(j) * calc.exp(-0.5 * d * d)
        }
      }
      pts.push(P(x, 155 - 120 * calc.min(1.0, y)))
    }
    draw.line(..pts, stroke: (paint: cols.at(b), thickness: 0.8pt))
  }

  // 顶部条码与碱基字母
  for (j, s) in seq.enumerate() {
    let xc = 10 + j * 9.5
    // 每个碱基上方一条浅灰竖条，每 10 个碱基处加高
    let h0 = if calc.rem(j, 10) == 0 { 16 } else { 10 }
    ln(P(xc, 1), P(xc, 1 + h0), thick: 1.4pt, fill: rgb("#b7b7b7"))
    tx(P(xc, 24), s, size: 5.5pt, fill: cols.at(s))
  }
})
