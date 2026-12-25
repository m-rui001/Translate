// =====================================================================
// 图 8.26 —— Intel Sandy Bridge 各级缓存/L3 带宽测试（不同核心组合与频率）
// 原图：figures/8.26.png（760×658 px）
// 8 行（核心组合，从上到下：0–7、0,2,4,6、0–5、0,2,4、0–3、0,2、0–1、0）
// × 11 列（时钟频率 1600–3400 MHz 与 Turbo）；数值逐格取自原图。
// 色阶：红（低）→黄→绿→青→蓝→紫→品红（高）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 11.5
#let u = W / 760
#set page(width: W*1cm, height: 658 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")

#let rows = (
  ("0–7",     (70, 78.8, 87.6, 96.3, 105, 114, 122, 131, 140, 149, 153)),
  ("0,2,4,6", (67.2, 75.4, 83.8, 92.3, 101, 109, 117, 126, 134, 143, 147)),
  ("0–5",     (52.8, 59.4, 66, 72.5, 79.2, 85.8, 92.3, 99.1, 106, 112, 119)),
  ("0,2,4",   (50.5, 56.8, 63, 69.4, 75.7, 82, 88.4, 94.7, 101, 107, 114)),
  ("0–3",     (35.5, 39.9, 44.4, 48.8, 53.2, 57.5, 62, 66.5, 70.9, 75.5, 82.2)),
  ("0,2",     (33.8, 38.1, 42.3, 46.5, 50.8, 54.9, 59.2, 63.4, 67.6, 71.9, 78.2)),
  ("0–1",     (17.6, 19.8, 22.1, 24.3, 26.4, 28.7, 30.9, 33.1, 36.9, 37.5, 41.9)),
  ("0",       (16.6, 18.7, 20.8, 22.9, 24.9, 27, 29.1, 31.2, 33.2, 35.3, 39.5)),
)
#let cols = ("1600", "1800", "2000", "2200", "2400", "2600", "2800", "3000", "3200", "3400", "Turbo")
#let pal = (
  rgb("#ff1e00"), rgb("#ff5a00"), rgb("#ff8c00"), rgb("#ffb400"), rgb("#ffd800"), rgb("#f4f000"),
  rgb("#c8f400"), rgb("#96f000"), rgb("#5cf000"), rgb("#22f020"), rgb("#00f050"), rgb("#00f080"),
  rgb("#00f0c0"), rgb("#00e8ff"), rgb("#00c8ff"), rgb("#00a0ff"), rgb("#0078ff"), rgb("#0050ff"),
  rgb("#0038ff"), rgb("#0028f0"), rgb("#1018e0"), rgb("#2808e0"), rgb("#5000e8"), rgb("#8800f0"),
  rgb("#c000f0"), rgb("#f000d0"), rgb("#ff00b0"),
)
#let cmap(v) = pal.at(int(calc.min(26, calc.max(0, calc.round((v - 15) / 140 * 26)))))

#context canvas({
  draw.rect(P(0, 0), P(760, 658), fill: white, stroke: none)
  // 顶部来源标题
  draw.content(P(28, 24), text(size: 10pt, fill: black)[from Gousios et al.], anchor: "west")
  draw.content(P(168, 21), text(size: 5.5pt, fill: rgb("#0000ff"))[#super[#21]], anchor: "west")
  draw.content(P(186, 24), text(size: 10pt, fill: rgb("#e000a0"))[Github–Local], anchor: "west")
  let x0 = 205; let y0 = 75; let cw = 48; let chh = 47
  // 列标签（旋转 45°）
  for (c, v) in cols.enumerate() {
    draw.content(P(x0 + c * cw + cw / 2 - 4, y0 + 8 * chh + 16), text(size: 8pt, rotate(-45deg, reflow: true)[#v]), anchor: "north-east")
  }
  // 行标签
  for (r, row) in rows.enumerate() {
    draw.content(P(x0 - 10, y0 + r * chh + chh / 2), text(size: 8pt)[#(row.at(0))], anchor: "east")
    for c in range(11) {
      let v = row.at(1).at(c)
      draw.rect(P(x0 + c * cw, y0 + r * chh), P(x0 + (c + 1) * cw, y0 + (r + 1) * chh), fill: cmap(v), stroke: 0.5pt + rgb("#333333"))
      draw.content(P(x0 + c * cw + cw / 2, y0 + r * chh + chh / 2), text(size: 6.5pt)[#v], anchor: "center")
    }
  }
  draw.rect(P(x0, y0), P(x0 + 11 * cw, y0 + 8 * chh), stroke: 1.1pt + K)
  // 轴标题
  draw.content(P(55, 262), text(rotate(-90deg, reflow: true)[使用的核心数], size: 9pt), anchor: "center")
  draw.content(P(450, 590), text(size: 9pt)[时钟频率（MHz）], anchor: "center")
})
