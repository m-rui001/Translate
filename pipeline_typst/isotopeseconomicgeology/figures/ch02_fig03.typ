// 图 2.3 不同合成 Rb-Sr 等时线示例
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1186 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1186
#let u = 15cm / W

#context canvas({
  bg(u, W, H)
  // 三个面板：a 等时线，b 数据点，c 偏差
  let axes(x, y, w, h, title) = {
    frame(u, x, y, w, h, sw: 1pt)
    txt(u, x + w/2, y - 14, title, size: 10pt, weight: "bold")
  }
  axes(90, 60, 450, 380, [a])
  axes(600, 60, 450, 380, [b])
  axes(1110, 60, 330, 380, [c])
  for (x, w) in ((90, 450), (600, 450), (1110, 330)) {
    ln(u, x, 440, x + w, 440, w: 1pt)
  }
  // 面板 a：合成等时线（多条直线）
  for (i, t) in ((0, "t = 0"), (1, "t = 500 Ma"), (2, "t = 1000 Ma"), (3, "t = 2000 Ma")) {
    let y0 = 400 - i * 55
    let slope = 0.08 + i * 0.10
    ln(u, 120, y0, 520, y0 - (520-120)*slope, c: rgb("#333333"), w: 1.2pt)
    txt(u, 525, y0 - 385*slope + 6, t, size: 7pt, anchor: "west")
  }
  // 面板 a 数据点
  for (x, y) in ((150, 360), (190, 330), (230, 300), (270, 265), (310, 235), (350, 200), (390, 170), (430, 130), (470, 105)) {
    dk(u, x, y, 4, fill: blue)
  }
  txt(u, 320, 500, [$""^(87)"Rb"$/$""^(86)"Sr"$], size: 9pt)
  txt(u, 50, 250, [$""^(87)"Sr"$/$""^(86)"Sr"$], size: 9pt, rot: -90deg)
  // 面板 b：初始比与年龄
  for (i, x) in ((0, 150), (1, 220), (2, 290), (3, 360), (4, 430), (5, 500)) {
    let y = 390 - i * 46
    ln(u, x, y, x + 80, y, c: rgb("#555555"), w: 1pt)
    dk(u, x + 30, y, 4, fill: red)
    dk(u, x + 55, y, 4, fill: blue)
  }
  txt(u, 830, 500, [初始 $""^(87)"Sr"$/$""^(86)"Sr"$], size: 9pt)
  txt(u, 560, 250, [t (Ma)], size: 9pt, rot: -90deg)
  // 面板 c：三个比值柱状
  for (i, v) in (0.35, 0.55, 0.7, 0.45, 0.62, 0.8, 0.5).enumerate() {
    rc(u, 1140 + i * 38, 400 - v * 320, 24, v * 320, fill: rgb("#999999"), stroke: none)
  }
  txt(u, 1275, 500, [t (Ma)], size: 9pt)
  txt(u, 1080, 250, [⁸⁷Sr/⁸⁶Sr 初始值], size: 9pt, rot: -90deg)
  lines(u, 120, 560, ([图 2.3 不同合成 Rb-Sr 等时线示例], [具有 $""^(87)"Sr"$/$""^(86)"Sr"$ 与 $""^(87)"Rb"$/$""^(86)"Sr"$ 的共同自然范围，斜率对应 701 Ma]), size: 9pt, lh: 18)
})
