// =====================================================================
// 图 6-4 —— 支架上的斜置屏幕影像：屏幕中映出砖墙、彩色马赛克壁画
// 与数名行人（照片以矢量色块示意近似）。
// 原图：figures/fig6-4.png（769×512 px）
// 说明：屏幕呈透视四边形，位于画面中右；下方与上方有黑色支架立杆；
// 屏幕内左侧为灰褐色砖墙，右侧为蓝/白/红/黄马赛克人物壁画，
// 前景有数个深色衣着的人物剪影；墙面与地面为白色展厅。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 769
#let H = 512
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f1f0ee"), stroke: none)
  // 展厅地面斜线
  draw.line(P(0, 430), P(769, 330), stroke: 0.8pt + rgb("#d9d7d4"))
  draw.line(P(0, 470), P(769, 370), stroke: 0.5pt + rgb("#dedcd9"))

  // ---------- 黑色支架（上下立杆） ----------
  draw.rect(P(342, 0), P(362, 74), fill: rgb("#2f2f31"), stroke: none)
  draw.rect(P(336, 60), P(368, 84), fill: rgb("#3a3a3c"), stroke: none)
  draw.rect(P(336, 420), P(364, 452), fill: rgb("#2f2f31"), stroke: none)
  draw.rect(P(330, 448), P(370, 512), fill: rgb("#242426"), stroke: none)

  // ---------- 屏幕（透视四边形） ----------
  let screen = ((150, 96), (652, 34), (652, 472), (150, 382))
  draw.line(..screen.map(((x, y)) => P(x, y)), close: true, fill: rgb("#5f5b54"), stroke: 1.2pt + rgb("#8a8a8a"))

  // 屏幕内背景：砖墙（左半，灰褐色）
  draw.line(P(152, 98), P(400, 68), P(400, 420), P(152, 380), close: true, fill: rgb("#8f8378"), stroke: none)
  // 砖缝
  for i in range(0, 18) {
    let yy = 108 + i * 16
    draw.line(P(152, yy), P(400, yy - 20), stroke: 0.3pt + rgb("#756a60"))
  }
  for i in range(0, 12) {
    let xx = 165 + i * 20
    draw.line(P(xx, 103 - i * 2), P(xx, 382 - i * 2), stroke: 0.25pt + rgb("#7f7469"))
  }

  // 屏幕内右侧：彩色马赛克壁画（色块网格示意）
  draw.line(P(400, 68), P(650, 36), P(650, 470), P(400, 420), close: true, fill: rgb("#6b7f9a"), stroke: none)
  // 马赛克人物：深蓝背景 + 白/红/黄/黑碎片
  let tiles = (
    (430, 96, 24, 22, "#d8d8d2"), (468, 86, 26, 20, "#e2e2dc"), (500, 80, 22, 20, "#3a5a8a"),
    (430, 128, 20, 20, "#e8e8e2"), (454, 118, 26, 22, "#b8382c"), (486, 112, 22, 20, "#f2f2ea"),
    (520, 104, 24, 22, "#333a44"), (548, 98, 24, 20, "#deded8"), (576, 92, 26, 22, "#c8c8c0"),
    (430, 160, 22, 18, "#2d4a7a"), (456, 150, 26, 20, "#e2ddd0"), (488, 144, 22, 20, "#b8382c"),
    (516, 138, 24, 22, "#f0efe6"), (546, 130, 26, 20, "#4a6a9a"), (578, 126, 24, 20, "#e6e4da"),
    (440, 190, 24, 20, "#c9a23a"), (470, 182, 24, 20, "#e8e6dc"), (500, 176, 26, 20, "#334466"),
    (532, 170, 22, 20, "#b8382c"), (560, 164, 26, 20, "#d8d8d0"),
    (430, 222, 26, 20, "#2d4a7a"), (462, 214, 22, 20, "#d0a83a"), (490, 208, 24, 20, "#e6e4da"),
    (520, 202, 26, 20, "#b8382c"), (552, 196, 24, 20, "#4a6a9a"), (582, 192, 24, 20, "#e8e6dc"),
    (440, 254, 22, 20, "#e8e6dc"), (468, 248, 26, 20, "#333a44"), (500, 242, 24, 20, "#d0a83a"),
    (532, 236, 22, 20, "#2d4a7a"), (562, 232, 26, 20, "#f0efe6"),
    (430, 286, 24, 20, "#d8d8d0"), (460, 280, 24, 20, "#b8382c"), (492, 276, 26, 20, "#e8e6dc"),
    (524, 270, 22, 20, "#4a6a9a"), (556, 266, 26, 20, "#d0a83a"), (586, 262, 22, 20, "#333a44"),
    (440, 318, 24, 20, "#2d4a7a"), (470, 314, 26, 20, "#e6e4da"), (502, 310, 24, 20, "#b8382c"),
    (534, 306, 24, 20, "#e8e6dc"), (568, 302, 24, 20, "#4a6a9a"),
    (430, 350, 24, 20, "#e8e6dc"), (462, 346, 26, 20, "#d0a83a"), (494, 342, 24, 20, "#2d4a7a"),
    (526, 338, 26, 20, "#b8382c"), (560, 334, 24, 20, "#e6e4da"), (590, 332, 22, 20, "#d8d8d0"),
    (440, 382, 24, 20, "#333a44"), (472, 378, 26, 20, "#e8e6dc"), (506, 376, 24, 20, "#4a6a9a"),
    (540, 372, 26, 20, "#d0a83a"), (578, 370, 20, 20, "#b8382c"),
    (430, 412, 24, 20, "#d8d8d0"), (462, 408, 26, 20, "#2d4a7a"), (498, 406, 24, 20, "#e6e4da"),
    (532, 404, 24, 20, "#b8382c"), (566, 402, 24, 20, "#4a6a9a"),
  )
  for (x, y, ww, hh, c) in tiles {
    draw.line(P(x, y), P(x + ww, y - 4), P(x + ww, y + hh - 4), P(x, y + hh), close: true, fill: rgb(c), stroke: 0.2pt + rgb("#333a44"))
  }
  // 壁画人物头部（浅褐）与深色斜线轮廓
  draw.circle(P(496, 62), radius: 16 * u, fill: rgb("#c9a23a"), stroke: 0.5pt + rgb("#5a4a2a"))
  draw.line(P(458, 70), P(480, 150), P(520, 250), stroke: 2.4pt + rgb("#2d2d30"))
  draw.line(P(540, 80), P(510, 180), P(470, 300), stroke: 2.0pt + rgb("#e8e6dc"))

  // ---------- 人物剪影（屏幕映出的行人） ----------
  // 左侧蓝衣人
  draw.line(P(178, 158), P(196, 150), P(206, 196), P(202, 250), P(210, 290), P(184, 292), P(176, 240), P(172, 196), close: true, fill: rgb("#3f4f86"), stroke: none)
  draw.line(P(186, 290), P(196, 330), P(206, 332), P(202, 290), close: true, fill: rgb("#2e3a62"), stroke: none)
  draw.circle(P(184, 140), radius: 10 * u, fill: rgb("#6a5a4a"), stroke: none)
  // 中左深色衣服人
  draw.line(P(238, 176), P(262, 168), P(270, 230), P(264, 292), P(240, 294), P(232, 228), close: true, fill: rgb("#34373e"), stroke: none)
  draw.line(P(242, 292), P(248, 336), P(258, 336), P(262, 292), close: true, fill: rgb("#24262b"), stroke: none)
  draw.circle(P(248, 158), radius: 10 * u, fill: rgb("#2b2b2e"), stroke: none)
  // 中景蓝衣与灰衣人
  draw.line(P(270, 190), P(288, 184), P(292, 240), P(288, 286), P(266, 284), P(264, 236), close: true, fill: rgb("#2f4a8a"), stroke: none)
  draw.line(P(272, 284), P(278, 322), P(288, 322), P(286, 284), close: true, fill: rgb("#26365e"), stroke: none)
  draw.circle(P(280, 174), radius: 8 * u, fill: rgb("#8a7a66"), stroke: none)
  draw.line(P(306, 200), P(328, 194), P(332, 244), P(326, 292), P(306, 290), P(302, 240), close: true, fill: rgb("#6a6a6e"), stroke: none)
  draw.line(P(310, 290), P(316, 330), P(326, 330), P(324, 290), close: true, fill: rgb("#4a4a4e"), stroke: none)
  draw.circle(P(318, 184), radius: 8 * u, fill: rgb("#a08a72"), stroke: none)
  // 前方弯腰的长发人物
  draw.line(P(356, 236), P(404, 228), P(424, 268), P(418, 306), P(368, 312), P(346, 278), close: true, fill: rgb("#5a6a4a"), stroke: none)
  draw.line(P(362, 306), P(366, 340), P(378, 340), P(382, 306), close: true, fill: rgb("#2a2a2e"), stroke: none)
  draw.line(P(396, 306), P(400, 338), P(414, 338), P(414, 306), close: true, fill: rgb("#2a2a2e"), stroke: none)
  draw.line(P(372, 228), P(388, 226), P(402, 262), P(392, 284), P(374, 276), P(366, 250), close: true, fill: rgb("#8a5a3a"), stroke: none)
  // 上方俯身深色人物
  draw.line(P(400, 118), P(426, 110), P(444, 164), P(438, 222), P(408, 218), P(396, 166), close: true, fill: rgb("#262a33"), stroke: none)
  draw.circle(P(412, 102), radius: 11 * u, fill: rgb("#1e2026"), stroke: none)
  // 屏幕玻璃反光斜条
  draw.line(P(170, 100), P(300, 84), P(260, 130), P(160, 140), close: true, fill: rgb("#ffffff").transparentize(82%), stroke: none)
  draw.line(P(560, 60), P(650, 48), P(650, 120), P(590, 128), close: true, fill: rgb("#ffffff").transparentize(85%), stroke: none)
})
