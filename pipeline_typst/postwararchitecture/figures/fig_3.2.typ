// ============================================================
// 图 3.2 《伦敦郡规划》（1943）所示的埃尔瑟姆邻里单元（矢量重绘）
// 原图：postwararchitecture/figures/fig_3.2.png（817×389）
// 说明：重绘左页文字、图例、人口表与埃尔瑟姆现状邻里单元地图，
//       以及右侧“分析图”圆圈分析图（地图路网为示意近似）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let H = W * 389 / 817
#let u = W / 817
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")

#let P(x, y) = (x * u, -y * u)
#let trot = rotate

#context canvas({
  import draw: *
  // 满幅纸面色底板
  draw.rect(P(0, 0), P(817, 389), fill: rgb("#f4f2ec"), stroke: none)
  let ink = luma(25)
  let soft = luma(70)

  // ---------- 标题与正文 ----------
  draw.content(P(55, 27), anchor: "west", text(size: 9.6pt, weight: "bold", fill: ink, tracking: 0.04em)[埃尔瑟姆社区])
  let para = (
    "九个各具特色的邻里单位可从道路格局的",
    "变化中辨认出来：铁路与主要交通干道大致",
    "尊重这些分界，仅有两个例外。每个单位",
    "至少有一所学校，社区中心附近还有一所",
    "中学。区域内还设有火车站、主要及辅助",
    "购物中心。各邻里单位内部没有本地购物；",
    "我们在别处的方案为此类购物作了安排，",
    "如分析图所示。埃尔瑟姆的这些单位也小于",
    "重建区建议的规模——那里以 6–10,000 人",
    "的人口为宜。",
  )
  for (i, s) in para.enumerate() {
    draw.content(P(55, 44 + i * 7.5), anchor: "north-west", text(size: 3.25pt, fill: ink, tracking: 0.0em)[#s])
  }

  // ---------- 图例 图例 ----------
  draw.content(P(84, 193), anchor: "west", text(size: 5.6pt, weight: "bold", fill: ink, tracking: 0.05em)[图例])
  let key-y = 205
  let key-label(s, y) = draw.content(P(55, y), anchor: "west", text(size: 3.3pt, weight: "bold", fill: ink)[#s])
  // 次级学校：同心圆
  key-label("中学", key-y)
  draw.circle(P(128, key-y), radius: 3.2 * u, stroke: 0.8pt + ink, fill: none)
  draw.circle(P(128, key-y), radius: 1.5 * u, fill: ink, stroke: none)
  // 学校类别：S / J / I
  let rows = (("高年级 (S)", "S"), ("中年级 (J)", "J"), ("低年级 (I)", "I"))
  for (i, r) in rows.enumerate() {
    let y = key-y + 8 + i * 7.4
    key-label(r.at(0), y)
    draw.content(P(120, y), anchor: "center", text(size: 3.0pt, weight: "bold", fill: ink)[#r.at(1)])
  }
  // 三点学校符号
  draw.circle(P(128, key-y + 15.4), radius: 1.4 * u, fill: ink, stroke: none)
  draw.circle(P(128, key-y + 22.8), radius: 1.4 * u, fill: ink, stroke: none)
  // 购物中心：黑色斜纹短条
  key-label("购物中心", key-y + 30.2)
  draw.rect(P(112, key-y + 27.4), P(140, key-y + 33), fill: ink, stroke: none)
  // 交通道路：双线
  key-label("交通干道", key-y + 37.6)
  draw.line(P(112, key-y + 35.4), P(140, key-y + 35.4), stroke: 1.6pt + ink)
  draw.line(P(112, key-y + 37.6), P(140, key-y + 37.6), stroke: 1.6pt + ink)
  // 铁路：双线加短横
  key-label("铁路", key-y + 45)
  draw.line(P(112, key-y + 43), P(140, key-y + 43), stroke: 1.4pt + ink)
  draw.line(P(112, key-y + 45), P(140, key-y + 45), stroke: 1.4pt + ink)
  // 车站：空心圆
  key-label("火车站", key-y + 52.4)
  draw.circle(P(128, key-y + 52.4), radius: 3.2 * u, stroke: 0.8pt + ink, fill: none)
  draw.circle(P(128, key-y + 52.4), radius: 1.2 * u, fill: ink, stroke: none)
  // 开放空间：点纹方块
  key-label("开敞空间", key-y + 59.8)
  draw.rect(P(112, key-y + 56.8), P(140, key-y + 62.8), fill: rgb("#dddad2"), stroke: 0.5pt + ink)

  // ---------- 人口 人口表 ----------
  draw.content(P(146, 193), anchor: "west", text(size: 5.0pt, weight: "bold", fill: ink, tracking: 0.02em)[人口])
  let pops = ("4500", "4500", "6500", "4000", "3000", "2500", "3000", "1600", "5500")
  for (i, v) in pops.enumerate() {
    let y = 205 + i * 7.2
    draw.content(P(152, y), anchor: "west", text(size: 3.3pt, weight: "bold", fill: ink)[#(i + 1)])
    draw.line(P(164, y), P(176, y), stroke: 0.6pt + ink)
    draw.content(P(181, y), anchor: "west", text(size: 3.3pt, weight: "bold", fill: ink)[#v])
  }

  // ---------- 现状地图（示意近似） ----------
  // 周边点纹
  let dots = (
    (212, 42), (238, 34), (262, 46), (288, 28), (316, 40), (352, 30), (382, 44), (408, 30),
    (428, 60), (440, 96), (436, 128), (444, 164), (438, 204), (442, 240), (434, 274),
    (438, 306), (422, 338), (398, 354), (370, 362), (344, 356), (314, 364), (286, 358),
    (258, 348), (236, 332), (220, 306), (206, 276), (200, 242), (204, 208), (196, 174),
    (204, 140), (218, 108), (224, 78), (240, 62), (300, 52), (332, 48), (372, 58),
    (404, 76), (420, 112), (428, 152), (426, 188), (431, 224), (424, 262), (416, 296),
    (396, 328), (360, 346), (330, 336), (300, 342), (272, 334), (246, 312), (230, 284),
    (218, 252), (222, 220), (214, 186), (224, 154), (242, 126), (268, 104), (308, 88),
    (352, 78), (392, 90), (414, 126),
  )
  for d in dots {
    draw.circle(P(d.at(0), d.at(1)), radius: 0.55 * u, fill: ink, stroke: none)
  }
  // 地图外轮廓
  let outline = (
    (207, 176), (222, 142), (244, 118), (270, 100), (302, 80), (336, 58), (366, 42),
    (396, 36), (424, 48), (418, 86), (408, 120), (420, 158), (428, 196), (424, 238),
    (430, 282), (424, 318), (402, 342), (376, 340), (352, 352), (326, 344), (300, 350),
    (274, 340), (248, 324), (224, 300), (232, 268), (214, 236), (206, 204),
  )
  let outp = outline.map(p => P(p.at(0), p.at(1)))
  draw.line(..outp, outp.first(), stroke: 1.4pt + ink, fill: rgb("#f0eee7"))

  // 主干道（双线）
  let road(pts) = {
    let pp = pts.map(p => P(p.at(0), p.at(1)))
    draw.line(..pp, stroke: 2.0pt + ink)
    draw.line(..pp.map(p => (p.at(0) + 0.025, p.at(1) - 0.03)), stroke: 0.8pt + rgb("#f0eee7"))
  }
  road(((214, 190), (256, 208), (306, 228), (352, 252), (398, 272), (430, 282)))
  road(((334, 62), (332, 130), (330, 196), (332, 262), (330, 342)))
  road(((244, 128), (292, 150), (342, 174), (392, 196), (422, 200)))
  road(((232, 268), (286, 280), (344, 292), (398, 300), (424, 304)))
  road(((306, 228), (290, 192), (278, 158), (270, 116)))
  road(((352, 252), (374, 214), (390, 168), (400, 128)))
  // 铁路（斜向粗线）
  draw.line(P(214, 208), P(270, 224), P(330, 242), P(386, 258), P(426, 268), stroke: 2.6pt + ink)
  // 次级学校（中心附近同心圆）
  draw.circle(P(330, 198), radius: 5 * u, stroke: 1.0pt + ink, fill: rgb("#f0eee7"))
  draw.circle(P(330, 198), radius: 2.4 * u, fill: ink, stroke: none)
  // 购物中心黑条
  draw.line(P(296, 246), P(322, 252), stroke: 4.2pt + ink)
  draw.line(P(364, 292), P(396, 296), stroke: 4.2pt + ink)
  // 开放空间点纹三角
  let os(x, y) = {
    draw.line(P(x, y - 12), P(x + 15, y + 6), P(x - 15, y + 6), close: true, fill: rgb("#d9d5cc"), stroke: 0.6pt + ink)
    draw.content(P(x, y - 1), anchor: "center", text(size: 2.8pt, fill: ink)[O.S.])
  }
  os(340, 222)
  os(282, 262)
  // 单元学校圆点与编号
  let units = (
    (1, 360, 92), (2, 405, 112), (3, 394, 182), (4, 278, 152), (5, 248, 224),
    (6, 300, 270), (7, 384, 258), (8, 404, 320), (9, 330, 322),
  )
  for (n, x, y) in units {
    draw.circle(P(x - 8, y - 2), radius: 2.0 * u, fill: ink, stroke: none)
    draw.content(P(x + 4, y), anchor: "center", text(size: 5.6pt, weight: "bold", fill: ink)[#n])
  }
  // 城市旧村中心标注
  draw.line(P(394, 336), P(430, 336), stroke: 0.6pt + ink)
  draw.content(P(432, 336), anchor: "west", text(size: 3.4pt, fill: ink)[旧村中心])

  // 地图下方说明
  draw.content(P(310, 358), anchor: "center", text(size: 4.4pt, fill: ink, tracking: 0.04em)[现状邻里单位])
  draw.content(P(85, 371), anchor: "center", text(size: 8.6pt, weight: "bold", fill: ink)[图 2])
  draw.content(P(407, 374), anchor: "center", text(size: 6.5pt, fill: ink)[27])

  // ---------- 右侧圆圈分析图 ----------
  let cx = 598
  let cy = 158
  let R = 100
  // 外围点纹
  for k in range(46) {
    let a = (k * 23) * 1deg
    let rr = R + 6 + calc.rem(k * 7, 14)
    draw.circle(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)), radius: 0.5 * u, fill: ink, stroke: none)
  }
  // 大圆边界
  draw.circle(P(cx, cy), radius: R * u, stroke: 1.4pt + ink, fill: rgb("#f4f2ec"))
  // 单元小圆（1..9）
  let units2 = (
    (1, 598, 106, 30), (2, 648, 108, 30), (3, 670, 174, 30),
    (4, 554, 162, 32), (5, 530, 210, 29), (6, 588, 210, 29),
    (7, 652, 210, 29), (8, 626, 246, 29), (9, 570, 246, 29),
  )
  for (n, x, y, r) in units2 {
    draw.circle(P(x, y), radius: r * u, stroke: 1.0pt + ink, fill: none)
  }
  // 单元 4 内的四个小住宅组
  for q in ((538, 168), (562, 158), (566, 180), (544, 190)) {
    draw.circle(P(q.at(0), q.at(1)), radius: 8 * u, stroke: 0.7pt + ink, fill: none)
  }
  // 编号与学校点
  let num2 = ((1, 606, 120), (2, 656, 122), (3, 678, 180), (4, 560, 166), (5, 552, 212), (6, 600, 212), (7, 666, 212), (8, 638, 248), (9, 586, 248))
  for (n, x, y) in num2 {
    draw.circle(P(x - 4, y - 1), radius: 2.6 * u, fill: ink, stroke: none)
    draw.content(P(x + 6, y), anchor: "center", text(size: 7.2pt, fill: ink)[#n])
  }
  // 购物中心短条（黑色斜纹弧）
  let shops = ((610, 84, -15), (654, 88, 15), (688, 162, 55), (534, 232, -70), (588, 232, -20))
  for s in shops {
    let a = s.at(2) * 1deg
    let dx = 7 * calc.cos(a)
    let dy = 7 * calc.sin(a)
    // 两端各一小段黑色斜纹表示购物中心
    draw.line(P(s.at(0) - dx, s.at(1) - dy), P(s.at(0) - dx * 0.25, s.at(1) - dy * 0.25), stroke: 4.2pt + ink)
    draw.line(P(s.at(0) + dx * 0.25, s.at(1) + dy * 0.25), P(s.at(0) + dx, s.at(1) + dy), stroke: 4.2pt + ink)
  }
  // 中心上部次级购物中心（黑色块）
  draw.line(P(590, 146), P(596, 164), stroke: 4.0pt + ink)
  // 横向铁路与车站
  draw.line(P(500, 186), P(560, 184), P(630, 180), P(696, 182), stroke: 2.6pt + ink)
  draw.circle(P(604, 183), radius: 4.0 * u, stroke: 0.9pt + ink, fill: rgb("#f4f2ec"))
  draw.circle(P(611, 196), radius: 3.0 * u, stroke: 0.8pt + ink, fill: rgb("#f4f2ec"))
  draw.content(P(632, 176), anchor: "west", text(size: 3.6pt, weight: "bold", fill: ink)[车站])
  // 主干道：底部横线与纵向线
  draw.line(P(506, 226), P(560, 228), P(630, 226), P(690, 220), stroke: 2.2pt + ink)
  draw.line(P(544, 226), P(562, 270), P(586, 305), stroke: 2.0pt + ink)
  draw.line(P(632, 228), P(626, 270), P(620, 305), stroke: 2.0pt + ink)
  draw.line(P(500, 204), P(535, 240), P(566, 278), stroke: 1.8pt + ink)
  // 主购物中心（底部锯齿黑块）
  draw.line(P(616, 232), P(660, 228), stroke: 8pt + ink)
  for k in range(8) {
    draw.line(P(620 + k * 5, 227), P(624 + k * 5, 234), stroke: 0.8pt + rgb("#f4f2ec"))
  }
  // 次级学校（底部左侧小圆）
  draw.circle(P(580, 238), radius: 3.2 * u, stroke: 0.8pt + ink, fill: rgb("#f4f2ec"))
  // 开放空间三角 O.S.
  let os2(x, y) = {
    draw.line(P(x, y - 16), P(x + 18, y + 8), P(x - 18, y + 8), close: true, fill: rgb("#ddd9cf"), stroke: 0.6pt + ink)
    draw.content(P(x, y - 1), anchor: "center", text(size: 3.4pt, fill: ink)[O.S.])
  }
  os2(614, 160)
  os2(614, 276)

  // 引线与标注
  let lab(x, y, s, boxed: false, anchor: "west") = {
    if boxed {
      let w = measure(text(size: 4.4pt, fill: ink)[#s]).width / 1pt * 0.55 + 8
      draw.rect(P(x - 3, y - 5), P(x + w, y + 5), fill: rgb("#f4f2ec"), stroke: 0.7pt + ink)
      draw.content(P(x + 1.5, y), anchor: "west", text(size: 4.4pt, fill: ink)[#s])
    } else {
      draw.content(P(x, y), anchor: anchor, text(size: 4.4pt, fill: ink)[#s])
    }
  }
  // 左侧 居住单位（框）+ 引线到单元 4
  lab(436, 28, "居住单位", boxed: true)
  draw.line(P(505, 28), P(490, 28), P(490, 120), P(524, 150), stroke: 0.6pt + ink)
  draw.line(P(430, 40), P(430, 176), P(514, 176), stroke: 0.6pt + ink)
  // 顶部标注
  draw.line(P(620, 62), P(620, 30), P(632, 30), stroke: 0.6pt + ink)
  lab(636, 30, "辅助购物中心")
  draw.line(P(640, 46), P(646, 46), stroke: 0.6pt + ink)
  lab(650, 46, "本地购物中心")
  draw.line(P(668, 84), P(700, 84), P(700, 64), stroke: 0.6pt + ink)
  lab(704, 62, "学校")
  // 右侧 铁路
  draw.line(P(694, 182), P(720, 182), stroke: 0.6pt + ink)
  lab(724, 182, "铁路")
  // 左侧 主要道路
  draw.line(P(498, 222), P(468, 222), P(468, 226), stroke: 0.6pt + ink)
  draw.line(P(468, 226), P(430, 226), stroke: 0.6pt + ink)
  lab(426, 226, "主要道路", anchor: "east")
  // 左下 中学
  draw.line(P(578, 240), P(540, 256), P(470, 268), stroke: 0.6pt + ink)
  lab(466, 266, "中学", anchor: "east")
  // 右下 开敞空间
  draw.line(P(640, 262), P(660, 256), P(690, 256), stroke: 0.6pt + ink)
  lab(694, 256, "开敞空间")
  // 右下 邻里单位（框）
  draw.rect(P(668, 282), P(760, 296), fill: rgb("#f4f2ec"), stroke: 0.7pt + ink)
  draw.content(P(714, 289), anchor: "center", text(size: 6.0pt, fill: ink)[邻里单位])
  draw.line(P(668, 289), P(624, 289), P(624, 262), stroke: 0.6pt + ink)
  // 底部 主要购物中心 / 旧村中心
  draw.line(P(640, 310), P(660, 312), P(680, 312), stroke: 0.6pt + ink)
  lab(684, 310, "主要购物中心")
  draw.line(P(640, 324), P(660, 328), P(680, 328), stroke: 0.6pt + ink)
  lab(684, 326, "旧村中心")

  // 底部标题
  draw.content(P(597, 354), anchor: "center", text(size: 5.6pt, fill: ink, tracking: 0.05em)[分析图])
})
