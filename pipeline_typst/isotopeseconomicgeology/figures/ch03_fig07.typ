// 图 3.7 Coroccohuayco 角闪石-黑云母斑岩锆石 LA-ICPMS 与 CA-ID-TIMS U-Pb 年龄
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 964 / 945, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 945
#let H = 964
#let u = 13cm / W

#context canvas({
  bg(u, W, H)
  frame(u, 78, 15, 850, 900, sw: 1pt)
  txt(u, 30, 460, [$""^(206)"Pb"$/$""^(238)"U"$ date (Ma)], size: 12pt, rot: -90deg, weight: "bold")
  for (i, v) in (33, 34, 35, 36, 37, 38, 39).enumerate() {
    let y = 895 - i * 145
    ln(u, 70, y, 88, y, w: 1pt)
    txt(u, 56, y, str(v), size: 11pt, anchor: "east")
    ln(u, 78, y, 928, y, c: rgb("#dddddd"), w: 0.5pt, dash: "dashed")
  }
  // 灰色加权平均带（LA-ICPMS）
  rc(u, 100, 435, 560, 68, fill: rgb("#555555"), stroke: none)
  // 30 个黑色误差棒，按年龄从低到高排列（示意）
  let vals = (33.9, 34.2, 34.7, 35.0, 35.1, 35.2, 35.3, 35.4, 35.25, 35.35, 35.3, 35.4, 35.45, 35.5, 35.55,
    35.8, 36.1, 35.9, 36.2, 36.0, 35.8, 36.3, 35.9, 36.2, 36.4, 36.1, 36.6, 36.4, 36.9, 37.0, 37.6, 37.1, 37.5,
    37.8, 37.6, 38.0, 38.4, 38.1, 38.0, 38.6, 38.3, 38.0, 37.7, 36.7, 36.2)
  for (i, v) in vals.enumerate() {
    let x = 105 + i * 16
    let y = 895 - (v - 33) * 145
    ln(u, x, y - 55, x, y + 72, c: black, w: 3pt)
  }
  // 白色大圆：CA-ID-TIMS 重测颗粒
  for (i, v) in ((15, 35.18), (16, 35.32), (18, 35.34), (21, 35.55), (23, 35.65), (26, 35.72), (29, 36.3), (47, 36.2), (49, 36.45), (55, 36.7)) {
    let x = 105 + i * 16; let y = 895 - (v - 33) * 145
    dk(u, x, y, 13, fill: white, stroke: black, sw: 2pt)
  }
  // 左侧灰色竖条与右端误差标记
  rc(u, 105, 600, 8, 190, fill: rgb("#777777"), stroke: none)
  rc(u, 925, 10, 10, 120, fill: rgb("#777777"), stroke: none)
  ln(u, 935, 365, 935, 470, c: black, w: 1pt); ln(u, 925, 365, 945, 365, w: 1pt); ln(u, 925, 470, 945, 470, w: 1pt)
  txt(u, 955, 418, [Δt = 0.41 ± 0.25 Ma], size: 11pt, rot: -90deg)
  // 文字标注
  lines(u, 330, 45, ([*LA-ICPMS*], [*36.05 ± 0.25 Ma*], [n = 30, MSWD = 1.3]), size: 11pt, lh: 30)
  lines(u, 790, 600, ([*CA-ID-TIMS*], [*35.639 ± 0.014 Ma*], [n = 7, MSWD = 1.8]), size: 12pt, lh: 34)
  // 右下插图：7 个 TIMS 数据
  rc(u, 690, 675, 210, 60, fill: white, stroke: black, sw: 1pt)
  for (i, v) in (35.60, 35.62, 35.64, 35.66, 35.63, 35.65, 35.61).enumerate() {
    let x = 695 + i * 28; let y = 735 - (v - 35.6) * 300
    ln(u, x, y - 10, x, y + 10, c: black, w: 2pt)
  }
  // 图例
  rc(u, 455, 735, 455, 175, fill: white, stroke: black, sw: 1pt)
  dk(u, 510, 805, 14, fill: white, stroke: black, sw: 2pt)
  txt(u, 540, 805, [从树脂靶中提取并随后用 CA-ID-TIMS 定年的锆石颗粒], size: 9pt, anchor: "west")
  // 分叉连线（示意各颗粒分组）
  for (i, x0, x1) in ((0, 110, 330), (1, 120, 330), (2, 150, 330), (3, 205, 330)) {
    ln(u, 105 + x0 * 0.16, 880 - i * 8, 340, 300 + i * 35, c: black, w: 0.6pt)
  }
})
