// =====================================================================
// 图 3.93 —— 两条鳉形小鱼（上下排列，自然史图版）：上为深褐色、背鳍
// 带斑、尾鳍拉出长丝状延伸的雄性；下为橙褐色、体侧有暗色竖带、
// 背鳍密布黑斑的雌性。灰白背景。
// 原图：figures/fig3.93.png（382×308 px）
// 说明：照片以有限色调的矢量色块、鳍条与斑点示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 382
#let H = 308
#let u = 10.0 / W
#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#eef1f0"), stroke: none)

  // ================= 上方雄鱼 =================
  // 背鳍（带斑，竖起）
  draw.line(P(128, 22), P(160, 12), P(196, 14), P(212, 28), P(214, 42), P(190, 40), P(160, 44), P(132, 46), close: true, fill: rgb("#b3a074"), stroke: 0.5pt + rgb("#5a5140"))
  for i in range(0, 9) {
    draw.line(P(136 + i * 8, 46), P(138 + i * 8, 18), stroke: 0.35pt + rgb("#5a5140"))
  }
  for i in range(0, 18) {
    let xx = 134 + calc.rem(i * 37, 74)
    let yy = 22 + calc.rem(i * 13, 20)
    draw.circle(P(xx, yy), radius: 1.4 * u, fill: rgb("#4f4535"), stroke: none)
  }
  // 尾鳍（暗黄褐色，上叶圆、下叶拉长丝）
  draw.line(P(262, 48), P(292, 34), P(314, 40), P(318, 58), P(306, 74), P(322, 96), P(330, 110), P(310, 100), P(288, 88), P(264, 78), close: true, fill: rgb("#a8904e"), stroke: 0.5pt + rgb("#6a5a30"))
  for i in range(0, 8) {
    draw.line(P(264, 52 + i * 3.4), P(304 - i * 2, 42 + i * 5), stroke: 0.35pt + rgb("#6a5a30"))
  }
  draw.line(P(300, 80), P(322, 104), P(334, 112), stroke: 1.4pt + rgb("#6a5a30"))
  // 臀鳍/腹鳍
  draw.line(P(148, 74), P(164, 82), P(150, 90), P(132, 86), close: true, fill: rgb("#c9a24e"), stroke: 0.4pt + rgb("#6a5a30"))
  draw.line(P(150, 86), P(170, 90), P(164, 96), P(144, 94), close: true, fill: rgb("#d6b25c"), stroke: 0.4pt + rgb("#6a5a30"))
  // 腹鳍（小）
  draw.line(P(104, 72), P(116, 82), P(102, 86), close: true, fill: rgb("#c9a24e"), stroke: 0.4pt + rgb("#6a5a30"))
  // 鱼身
  draw.line(P(18, 52), P(38, 34), P(76, 26), P(120, 30), P(164, 38), P(206, 44), P(246, 50), P(270, 60), P(264, 72), P(226, 82), P(180, 92), P(130, 98), P(84, 96), P(44, 86), P(22, 68), close: true, fill: rgb("#6f6350"), stroke: 0.6pt + rgb("#3a342a"))
  // 体侧暗色横带与金色腹部
  draw.line(P(36, 66), P(90, 66), P(150, 70), P(230, 66), P(240, 76), P(160, 84), P(80, 82), P(40, 76), close: true, fill: rgb("#4a4238"), stroke: none)
  draw.line(P(46, 76), P(120, 84), P(190, 82), P(200, 90), P(130, 96), P(80, 94), P(46, 84), close: true, fill: rgb("#a8814a"), stroke: none)
  // 鳞片纹理短线
  for i in range(0, 14) {
    for k in range(0, 3) {
      draw.line(P(70 + i * 12, 40 + k * 10), P(76 + i * 12, 44 + k * 10), stroke: 0.3pt + rgb("#8f8267"))
    }
  }
  // 头部与眼
  draw.line(P(20, 50), P(34, 42), P(44, 54), P(40, 68), P(24, 66), close: true, fill: rgb("#5c5142"), stroke: 0.4pt + rgb("#3a342a"))
  draw.circle(P(28, 52), radius: 5 * u, fill: rgb("#1e1c18"), stroke: 0.5pt + rgb("#3a342a"))
  draw.circle(P(29, 50), radius: 1.6 * u, fill: rgb("#e8e2d2"), stroke: none)
  draw.line(P(14, 58), P(24, 58), stroke: 0.6pt + rgb("#3a342a"))
  draw.line(P(16, 62), P(26, 62), stroke: 0.5pt + rgb("#3a342a"))

  // ================= 下方雌鱼 =================
  // 背鳍（宽大、密布黑褐斑点）
  draw.line(P(112, 166), P(146, 150), P(188, 152), P(222, 164), P(236, 182), P(220, 192), P(180, 184), P(136, 180), close: true, fill: rgb("#c78c42"), stroke: 0.5pt + rgb("#5a3a1a"))
  for i in range(0, 40) {
    let xx = 118 + calc.rem(i * 29, 104)
    let yy = 160 + calc.rem(i * 17, 26)
    draw.circle(P(xx, yy), radius: 1.5 * u, fill: rgb("#3f2a16"), stroke: none)
  }
  for i in range(0, 9) {
    draw.line(P(124 + i * 12, 180), P(126 + i * 11, 156), stroke: 0.3pt + rgb("#6a4520"))
  }
  // 尾鳍（橙黄）
  draw.line(P(264, 190), P(300, 178), P(322, 190), P(328, 222), P(316, 248), P(296, 252), P(272, 232), close: true, fill: rgb("#d6a04a"), stroke: 0.5pt + rgb("#7a5a20"))
  for i in range(0, 8) {
    draw.line(P(268, 194 + i * 4), P(312 - i * 2, 184 + i * 7), stroke: 0.35pt + rgb("#7a5a20"))
  }
  // 腹鳍与臀鳍
  draw.line(P(150, 226), P(166, 238), P(150, 244), P(134, 236), close: true, fill: rgb("#d8a24a"), stroke: 0.4pt + rgb("#7a5a20"))
  draw.line(P(172, 236), P(190, 246), P(174, 250), P(158, 242), close: true, fill: rgb("#d8a24a"), stroke: 0.4pt + rgb("#7a5a20"))
  draw.line(P(110, 226), P(122, 240), P(104, 242), close: true, fill: rgb("#d8a24a"), stroke: 0.4pt + rgb("#7a5a20"))
  // 鱼身
  draw.line(P(20, 208), P(40, 186), P(80, 176), P(128, 178), P(176, 188), P(216, 198), P(250, 204), P(274, 214), P(268, 232), P(232, 246), P(184, 254), P(136, 258), P(86, 252), P(46, 238), P(24, 222), close: true, fill: rgb("#b5763c"), stroke: 0.6pt + rgb("#4f3018"))
  // 金色背部高光
  draw.line(P(44, 190), P(92, 180), P(154, 184), P(216, 198), P(250, 208), P(220, 210), P(150, 198), P(80, 194), close: true, fill: rgb("#d6a052"), stroke: none)
  // 体侧暗色竖带
  for i in range(0, 9) {
    let xx = 62 + i * 21
    draw.line(P(xx, 196), P(xx - 4, 218), P(xx + 2, 240), stroke: 3.2pt + rgb("#4a3520").transparentize(20%))
  }
  // 腹部浅色
  draw.line(P(60, 232), P(130, 244), P(206, 238), P(250, 226), P(230, 242), P(170, 252), P(100, 250), P(56, 240), close: true, fill: rgb("#e0b47a"), stroke: none)
  // 头部与眼
  draw.line(P(22, 208), P(38, 198), P(46, 212), P(42, 226), P(26, 224), close: true, fill: rgb("#8a5a30"), stroke: 0.4pt + rgb("#4f3018"))
  draw.circle(P(30, 210), radius: 5 * u, fill: rgb("#20180f"), stroke: 0.5pt + rgb("#4f3018"))
  draw.circle(P(31, 208), radius: 1.6 * u, fill: rgb("#e8d8b8"), stroke: none)
  draw.line(P(16, 216), P(26, 216), stroke: 0.6pt + rgb("#4f3018"))
  draw.line(P(18, 220), P(28, 220), stroke: 0.5pt + rgb("#4f3018"))
})
