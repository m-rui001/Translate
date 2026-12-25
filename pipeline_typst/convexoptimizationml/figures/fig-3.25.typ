// 图 3.25 MNIST 数据集：28×28 输入图像与 0–9 标签
#set page(width: 14cm, height: 8.68cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 932
#let Hpx = 578
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 28×28 像素灰度矩阵（0 白，3 黑）
  let rows = (
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000220000000000000000",
    "0000000002320000000002310000",
    "0000000023200000000012200000",
    "0000000133000000000022100000",
    "0000000131000000000232000000",
    "0000001320000000000221000000",
    "0000001320000000012310000000",
    "0000001321100001123210000000",
    "0000001333222222233200000000",
    "0000000122332222232100000000",
    "0000000001111110231000000000",
    "0000000000000001220000000000",
    "0000000000000001310000000000",
    "0000000000000012310000000000",
    "0000000000000013200000000000",
    "0000000000000023100000000000",
    "0000000000000123100000000000",
    "0000000000000232000000000000",
    "0000000000000232122000000000",
    "0000000000000233321000000000",
  )
  let x0 = 88
  let y0 = 119
  let cw = 340 / 28
  let ch = 332 / 28
  let fills = (white, rgb("#bdbdbd"), rgb("#737373"), rgb("#1a1a1a"))
  for (i, row) in rows.enumerate() {
    for j in range(0, 28) {
      let k = int(row.at(j))
      if k > 0 {
        draw.rect(P(x0 + j * cw, y0 + i * ch), P(x0 + (j + 1) * cw, y0 + (i + 1) * ch), fill: fills.at(k), stroke: none)
      }
    }
  }
  box-rect(x0, y0, 340, 332, fill: none, stroke-color: ink, thick: 1.6pt)

  // 左上角标注
  lbl(70, 34, [${(x^((i)), y^((i)))}_(i=1)^m$], size: 17pt, anchor: "west")
  lbl(80, 65, [$m = 60,000$], size: 14pt, anchor: "west")
  // 白/黑标注
  lbl(38, 125, [白色], size: 12pt)
  seg(64, 128, 86, 128, color: ink, thick: 1.4pt)
  lbl(38, 435, [黑色], size: 12pt)
  seg(64, 430, 86, 430, color: ink, thick: 1.4pt)
  // [0,1] 范围括号
  lbl(52, 255, [$0$], size: 11pt)
  lbl(52, 280, [$1$], size: 11pt)
  seg(68, 245, 68, 290, color: ink, thick: 1.4pt)

  // 尺寸标注 28
  arr(88, 100, 428, 100, color: ink, thick: 1.0pt, scale: 0.25)
  lbl(258, 90, [$28$], size: 14pt)
  arr(68, 451, 68, 119, color: ink, thick: 1.0pt, scale: 0.25)
  lbl(52, 300, [$28$], size: 14pt, rot: -90deg)

  // 右侧标签
  lbl(452, 110, [$y^((i)) in {0, ..., 9}$], size: 15pt, anchor: "west")
  // 像素到标签的示意箭头
  arr(432, 170, 520, 170, color: lgray, thick: 0.8pt, scale: 0.25)
  lbl(455, 220, [$x^((i))$], size: 14pt, anchor: "west")
  lbl(455, 265, [像素强度], size: 11pt, anchor: "west")
  lbl(455, 420, [标签], size: 11pt, anchor: "west")
})
