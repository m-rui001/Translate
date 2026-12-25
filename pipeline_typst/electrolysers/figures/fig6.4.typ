// 图 6.4：带气体析出气泡的电解池三维示意（电极—间隙—隔膜）
// 蓝色块为电极（Electrode），中间间隙（Gap）内充满析出气泡，右侧为隔膜（Diaphragm）；
// 尺寸标注 h、l、l_y、dz、z，气体速度 U_g、气体流量 W_g；虚线表示厚度 dz 的微元体。原图 790 × 1053 px
#set page(width: 12cm, height: 12 * 1053 / 790 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 22pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 790
#let H = 1053
#let CW = 12
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-blue = rgb("#bcd6ed")     // 电极蓝色
#let c-bline = rgb("#1a5d8e")    // 气泡描边深蓝
#let c-gray = rgb("#e9e9e9")     // 间隙侧壁/隔膜灰

// 实心箭头
#let _arrow(a, b, thickness: 3.2pt, scale: 1.7) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}
// 双向箭头
#let _darrow(a, b, thickness: 3.0pt, scale: 1.65) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: scale),
           end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

// 间隙内气泡（白色填充、深蓝描边）
#let bubbles = (
    (354, 938, 10), (356, 574, 12), (356, 802, 12), (356, 862, 10), (358, 502, 12),
    (358, 964, 7), (362, 266, 14), (364, 350, 12), (364, 702, 10), (366, 576, 21),
    (366, 660, 10), (366, 890, 8), (368, 758, 10), (368, 842, 8), (368, 918, 9),
    (372, 216, 12), (376, 290, 14), (378, 412, 13), (378, 458, 12), (378, 740, 10),
    (378, 784, 8), (378, 944, 8), (380, 516, 12), (380, 548, 12), (382, 688, 10),
    (384, 596, 9), (386, 642, 14), (386, 804, 10), (388, 232, 15), (390, 580, 12),
    (392, 768, 7), (392, 866, 8), (394, 168, 20), (394, 300, 12), (394, 684, 8),
    (394, 908, 7), (396, 386, 15), (396, 652, 7), (398, 266, 23), (400, 210, 20),
    (400, 350, 12), (404, 272, 12), (406, 490, 14), (408, 730, 8), (412, 820, 12),
    (418, 536, 12), (420, 430, 14), (422, 582, 8), (422, 626, 15), (426, 896, 7),
    (428, 244, 14), (428, 402, 13), (428, 568, 12), (428, 928, 10), (430, 786, 7),
    (436, 138, 18), (436, 358, 18), (436, 866, 8), (438, 834, 8), (442, 898, 8),
    (444, 300, 12), (446, 602, 14), (446, 666, 12), (450, 518, 7), (452, 246, 12),
    (452, 268, 14), (452, 800, 13), (454, 484, 12), (454, 718, 12), (460, 450, 12),
    (460, 886, 8), (462, 846, 9), (462, 910, 8), (464, 134, 10), (466, 206, 18),
    (466, 526, 13), (470, 284, 21), (470, 370, 14), (472, 114, 15), (478, 422, 12),
    (480, 564, 12), (484, 394, 20), (490, 588, 10), (492, 166, 21), (492, 230, 11),
    (498, 138, 14), (498, 258, 18), (500, 458, 12), (504, 306, 21), (506, 536, 14),
    (510, 216, 10), (518, 222, 17), (522, 138, 17), (522, 354, 15), (522, 396, 12),
    (522, 486, 15), (524, 270, 12), (526, 146, 21), (526, 190, 21), (532, 288, 13),
    (532, 438, 12), (534, 120, 13), (546, 236, 15), (550, 166, 13), (556, 370, 12),
    (556, 404, 12), (558, 130, 15), (558, 280, 12), (574, 212, 14), (580, 250, 12),
    (584, 108, 13), (584, 358, 13), (588, 282, 15), (590, 180, 12), (590, 398, 12),
    (594, 222, 11), (598, 306, 12), (608, 124, 12), (642, 110, 12),
    (360, 610, 8), (382, 668, 9), (398, 720, 7), (420, 756, 10), (446, 792, 8),
    (372, 830, 7), (404, 866, 9), (452, 900, 8), (380, 770, 8), (436, 690, 9),
    (470, 640, 7), (466, 800, 7), (476, 900, 6), (414, 640, 7), (428, 930, 7),
)

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 电极（蓝色）：正面 + 顶面 ----
  draw.line(P(125, 152), P(343, 152), P(343, 986), P(125, 986), close: true,
    fill: c-blue, stroke: none)
  draw.line(P(125, 152), P(343, 152), P(474, 86), P(256, 86), close: true,
    fill: c-blue, stroke: none)

  // ---- 间隙（白色背景，顶面斜四边形）----
  draw.line(P(343, 152), P(617, 152), P(748, 86), P(474, 86), close: true,
    fill: white, stroke: none)
  // ---- 间隙左侧竖直灰面（电极侧面）----
  draw.line(P(343, 152), P(474, 152), P(474, 986), P(343, 986), close: true,
    fill: c-gray, stroke: none)
  // ---- 隔膜右侧面（灰色斜四边形）----
  draw.line(P(617, 152), P(748, 86), P(748, 920), P(617, 986), close: true,
    fill: c-gray, stroke: none)
  // ---- 顶部剩余白色区域（间隙顶面）----
  draw.line(P(343, 152), P(474, 152), P(474, 86), close: true, fill: c-gray, stroke: none)

  // ---- 轮廓线 ----
  // 左侧电极外框与顶面边线
  draw.line(P(125, 152), P(125, 986), stroke: 2.2pt + c-ink)
  draw.line(P(125, 986), P(617, 986), stroke: 2.2pt + c-ink)
  draw.line(P(125, 152), P(256, 86), stroke: 2.2pt + c-ink)
  draw.line(P(256, 86), P(748, 86), stroke: 2.2pt + c-ink)
  draw.line(P(256, 86), P(256, 920), stroke: none)
  // 各条竖线
  draw.line(P(343, 152), P(343, 986), stroke: 2.0pt + c-ink)
  draw.line(P(474, 152), P(474, 986), stroke: 2.0pt + c-ink)
  draw.line(P(617, 152), P(617, 986), stroke: 2.0pt + c-ink)
  draw.line(P(748, 86), P(748, 920), stroke: 2.0pt + c-ink)
  // 顶面前缘与斜边
  draw.line(P(125, 152), P(617, 152), stroke: 2.2pt + c-ink)
  draw.line(P(343, 152), P(474, 86), stroke: 1.6pt + c-ink)
  draw.line(P(617, 152), P(748, 86), stroke: 2.2pt + c-ink)
  // 右下底边
  draw.line(P(617, 986), P(748, 920), stroke: 2.0pt + c-ink)

  // ---- 气泡（位置与半径按原图提取）----
  for (cx, cy, r) in bubbles {
    draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 1.5pt + c-bline)
  }

  // ---- 虚线：厚度 dz 的微元体 ----
  let dash = (paint: c-ink, thickness: 1.8pt, dash: (7pt, 6pt))
  // 上层：前缘 y=225（343..617）、左斜边到 y=176、后缘 y=176（474..748）、右斜边
  draw.line(P(343, 225), P(617, 225), stroke: dash)
  draw.line(P(343, 225), P(474, 175), stroke: dash)
  draw.line(P(474, 175), P(748, 175), stroke: dash)
  draw.line(P(617, 225), P(748, 175), stroke: dash)
  // 下层：前缘 y=424（343..617）、左斜边到 y=374、后缘 y=374（474..748）、右斜边
  draw.line(P(343, 424), P(617, 424), stroke: dash)
  draw.line(P(343, 424), P(474, 374), stroke: dash)
  draw.line(P(474, 374), P(748, 374), stroke: dash)
  draw.line(P(617, 424), P(748, 374), stroke: dash)

  // ---- 尺寸与速度箭头 ----
  _darrow(P(80, 160), P(80, 978), thickness: 3.2pt, scale: 1.8)       // h
  _darrow(P(317, 243), P(317, 420), thickness: 3.0pt, scale: 1.6)      // dz
  _arrow(P(405, 329), P(505, 329), thickness: 3.4pt, scale: 1.7)       // U_g
  _arrow(P(535, 130), P(535, 52), thickness: 3.2pt, scale: 1.7)        // W_g
  _darrow(P(310, 150), P(432, 88), thickness: 3.0pt, scale: 1.6)       // l_y
  _darrow(P(341, 1014), P(617, 1014), thickness: 3.2pt, scale: 1.8)    // l
  _arrow(P(344, 895), P(344, 812), thickness: 3.0pt, scale: 1.6)       // z

  // ---- 文字 ----
  draw.content(P(48, 548), text(size: 24pt, style: "italic")[h], anchor: "center")
  draw.content(P(478, 1000), text(size: 24pt, style: "italic")[l], anchor: "center")
  draw.content(P(313, 108), text(size: 22pt)[$l_"y"$], anchor: "center")
  draw.content(P(535, 28), text(size: 22pt)[$W_"g"$], anchor: "center")
  draw.content(P(565, 330), text(size: 22pt)[$U_"g"$], anchor: "center")
  draw.content(P(272, 332), text(size: 22pt)[dz], anchor: "center")
  draw.content(P(312, 838), text(size: 22pt)[$z$], anchor: "center")
  draw.content(P(240, 580), text(size: 20pt, rotate(-90deg, reflow: true)[电极]), anchor: "center")
  draw.content(P(560, 565), text(size: 20pt, rotate(-90deg, reflow: true)[间隙]), anchor: "center")
  draw.content(P(675, 550), text(size: 20pt, rotate(-90deg, reflow: true)[隔膜]), anchor: "center")
})
