// =====================================================================
// 图 6.57 —— 岩壁浮雕/线刻画：人物对峙与神庙建筑
// 原图：figures/fig_6.57.jpg（951×352）
// 说明：黑白线描。左为手持弓的立像；中为二人持弓相向/前倾与一名匍匐
//       人物；右为带四柱、城齿顶与两侧翼状卷角的建筑立面，台基前有
//       四座堆体（石榴/器物），檐下有一排椭圆纹饰。无文字，底部有地线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 951
#let H = 352
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)

#let ink = rgb("#141414")
#let ln = (paint: ink, thickness: 2.2pt)
#let med = (paint: ink, thickness: 1.4pt)
#let thin = (paint: ink, thickness: 0.9pt)

// 人物头部（带轮廓与五官）
#let head(cx, cy, r: 17, dir: 1) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: med)
  // 鼻/下巴（朝向 dir）
  draw.line(P(cx + dir * r * 0.7, cy - 2), P(cx + dir * r * 1.15, cy + 4), P(cx + dir * r * 0.6, cy + 9), stroke: med)
  // 眼
  draw.circle(P(cx + dir * r * 0.3, cy - 3), radius: 2 * u, fill: ink, stroke: none)
  // 头发
  draw.line(P(cx - dir * r * 0.2, cy - r), P(cx - dir * r * 0.9, cy + r * 0.4), stroke: med)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 地线 =================
  draw.line(P(20, 300), P(920, 300), stroke: med)
  draw.line(P(30, 310), P(910, 310), stroke: thin)

  // ================= 左：持弓立像 =================
  // 头
  head(122, 78, r: 22, dir: 1)
  // 躯干（长裙）
  let body1 = ((108, 108), (150, 104), (166, 140), (176, 190), (186, 250), (176, 290),
    (130, 292), (118, 250), (104, 190), (94, 150))
  draw.line(..body1.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  // 双腿与足
  draw.line(P(130, 292), P(128, 306), P(150, 310), stroke: med)
  draw.line(P(158, 292), P(162, 306), P(182, 308), stroke: med)
  // 手臂（屈于胸前端弓）
  draw.line(P(146, 128), P(176, 150), P(214, 152), stroke: ln)
  draw.line(P(160, 168), P(206, 172), P(244, 168), stroke: ln)
  // 弓（双曲弧）
  draw.hobby(P(250, 108), P(274, 150), P(278, 196), P(262, 232), P(238, 250), stroke: (paint: ink, thickness: 2.6pt))
  draw.line(P(250, 108), P(238, 250), stroke: med)
  // 弓弦/箭
  draw.line(P(210, 160), P(300, 152), stroke: med)
  draw.line(P(300, 152), P(316, 150), P(308, 162), P(300, 152), stroke: med)
  // 衣纹
  for k in range(3) { draw.line(P(122 + k * 16, 180), P(130 + k * 16, 286), stroke: thin) }
  draw.line(P(112, 132), P(150, 126), stroke: med)

  // ================= 中：前倾持弓者 1 =================
  // 头（面向左）
  head(392, 78, r: 20, dir: -1)
  // 头巾/长发
  draw.line(P(410, 62), P(434, 100), P(420, 130), stroke: med)
  // 躯干前倾
  let body2 = ((368, 118), (404, 104), (430, 138), (430, 180), (410, 212), (378, 206),
    (360, 172), (352, 142))
  draw.line(..body2.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  // 前伸双臂
  draw.line(P(356, 160), P(310, 172), P(282, 190), stroke: ln)
  draw.line(P(374, 196), P(330, 212), P(296, 204), stroke: ln)
  // 弓
  draw.hobby(P(300, 160), P(276, 190), P(268, 224), stroke: (paint: ink, thickness: 2.4pt))
  draw.line(P(300, 160), P(268, 224), stroke: thin)
  // 双腿（跨步）
  draw.line(P(372, 206), P(330, 240), P(300, 270), stroke: ln)
  draw.line(P(332, 244), P(352, 282), P(392, 288), stroke: ln)
  draw.line(P(408, 208), P(436, 242), P(458, 262), stroke: ln)
  draw.line(P(438, 246), P(420, 282), P(384, 292), stroke: ln)
  // 足
  draw.line(P(300, 270), P(276, 274), P(286, 284), stroke: med)
  draw.line(P(458, 262), P(482, 262), P(470, 274), stroke: med)
  // 衣纹
  draw.line(P(384, 142), P(404, 168), stroke: thin)
  draw.line(P(372, 168), P(390, 190), stroke: thin)

  // ================= 中：前倾者 2（其右侧，后腿） =================
  // 头
  head(462, 96, r: 18, dir: -1)
  // 躯干
  let body3 = ((468, 122), (506, 120), (524, 152), (512, 190), (482, 186), (454, 160))
  draw.line(..body3.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  // 双臂前伸
  draw.line(P(470, 150), P(436, 166), P(410, 180), stroke: ln)
  draw.line(P(486, 180), P(452, 198), P(424, 200), stroke: ln)
  // 弓
  draw.hobby(P(424, 168), P(400, 190), P(392, 224), stroke: (paint: ink, thickness: 2.2pt))
  draw.line(P(424, 168), P(392, 224), stroke: thin)
  // 双腿
  draw.line(P(482, 186), P(450, 228), P(420, 262), stroke: ln)
  draw.line(P(452, 232), P(472, 270), P(456, 288), stroke: ln)
  draw.line(P(512, 190), P(540, 222), P(572, 234), stroke: ln)
  draw.line(P(542, 226), P(546, 262), P(570, 278), stroke: ln)
  // 足
  draw.line(P(420, 262), P(396, 268), P(408, 280), stroke: med)
  draw.line(P(570, 278), P(596, 276), P(582, 288), stroke: med)
  // 头巾
  draw.line(P(478, 82), P(496, 114), P(486, 142), stroke: med)

  // ================= 中下：匍匐人物 =================
  // 头（朝右）
  head(600, 224, r: 17, dir: 1)
  // 躯干水平
  let body4 = ((530, 246), (566, 230), (596, 250), (592, 278), (550, 284), (524, 270))
  draw.line(..body4.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  // 前臂支撑
  draw.line(P(590, 250), P(614, 262), P(626, 282), stroke: ln)
  draw.line(P(564, 268), P(590, 284), P(612, 290), stroke: ln)
  // 后腿弯曲
  draw.line(P(530, 262), P(496, 254), P(474, 272), stroke: ln)
  draw.line(P(474, 272), P(490, 290), P(520, 288), stroke: ln)
  draw.line(P(536, 280), P(506, 292), P(480, 292), stroke: ln)
  // 足
  draw.line(P(474, 272), P(452, 268), P(462, 282), stroke: med)

  // ================= 右：神庙/塔庙立面 =================
  // 台基（多道水平线）
  draw.line(P(654, 252), P(676, 246), P(884, 246), P(906, 254), P(908, 286), P(880, 296),
    P(680, 296), P(654, 286), close: true, fill: white, stroke: ln)
  draw.line(P(660, 264), P(902, 264), stroke: med)
  draw.line(P(660, 278), P(902, 278), stroke: med)
  // 台基上四堆体（堆/袋状）
  for k in range(4) {
    let x = 700 + k * 54
    draw.circle(P(x, 240), radius: 13 * u, fill: white, stroke: med)
    draw.line(P(x - 8, 238), P(x, 228), P(x + 8, 238), stroke: med)
    // 下方方形孔/标记
    draw.rect(P(x - 10, 250), P(x + 10, 262), fill: white, stroke: med)
    draw.circle(P(x, 256), radius: 3.5 * u, fill: ink, stroke: none)
  }
  // 主体建筑（高台）
  draw.line(P(676, 64), P(884, 60), P(888, 246), P(674, 246), close: true, fill: white, stroke: ln)
  // 城齿顶（顶部一排方齿）
  for k in range(9) {
    let x = 680 + k * 23
    draw.rect(P(x, 48), P(x + 12, 64), fill: white, stroke: med)
  }
  draw.line(P(674, 64), P(886, 60), stroke: ln)
  // 檐下椭圆纹饰（一排小椭圆）
  for k in range(8) {
    let x = 702 + k * 22
    draw.circle(P(x, 86), radius: 7 * u, fill: white, stroke: med)
    draw.line(P(x - 2, 82), P(x + 2, 90), stroke: thin)
  }
  // 四立柱
  for x in (714, 762, 810, 856) {
    draw.rect(P(x - 8, 104), P(x + 8, 244), fill: white, stroke: ln)
    draw.line(P(x, 108), P(x, 240), stroke: thin)
    // 柱头
    draw.rect(P(x - 12, 96), P(x + 12, 108), fill: white, stroke: med)
  }
  // 中央门（梯形+内门框）
  draw.line(P(772, 128), P(800, 126), P(804, 244), P(768, 244), close: true, fill: white, stroke: ln)
  draw.rect(P(780, 142), P(794, 240), fill: white, stroke: med)
  draw.line(P(780, 156), P(794, 156), stroke: thin)
  draw.line(P(780, 170), P(794, 170), stroke: thin)
  // 门内小方格纹
  for k in range(4) { draw.rect(P(782, 180 + k * 12), P(792, 188 + k * 12), fill: none, stroke: thin) }
  // 建筑顶部小塔尖/旗杆
  draw.line(P(860, 60), P(860, 24), stroke: med)
  draw.line(P(860, 24), P(872, 32), P(860, 36), stroke: med)
  // 两侧翼状卷角（每侧 3 道弯曲）
  for k in range(3) {
    let y0 = 96 + k * 44
    // 左侧
    draw.hobby(P(674, y0), P(634, y0 - 8), P(616, y0 + 20), P(634, y0 + 44), P(662, y0 + 40),
      stroke: (paint: ink, thickness: 2.4pt))
    // 右侧
    draw.hobby(P(888, y0 + 4), P(928, y0 - 4), P(946, y0 + 24), P(928, y0 + 48), P(900, y0 + 44),
      stroke: (paint: ink, thickness: 2.4pt))
  }
  // 左上角点状小装饰（虚线点阵）
  for k in range(4) { for j in range(2) {
    draw.circle(P(650 + k * 8, 64 + j * 8), radius: 1.6 * u, fill: ink, stroke: none)
  } }
  for k in range(5) { draw.circle(P(886 + k * 9, 58 + k * 2), radius: 1.6 * u, fill: ink, stroke: none) }
})
