// ============================================================
// 图 2.2 描绘 1896 年日内瓦国家博览会“瑞士村”的明信片（矢量重绘）
// 原图：postwararchitecture/figures/fig_2.2.png（817×520）
// 说明：彩色石印明信片按版面重绘：标题、阿尔卑斯山、教堂、瑞士木屋、
//       溪流小舟、马车、人物、花草、“VILLAGE SUISSE”缎带与左侧出版印记。
//       为示意近似（原图为手绘彩色石印画）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let H = W * 520 / 817
#let u = W / 817
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "en")

#let P(x, y) = (x * u, -y * u)
#let trot = rotate

#context canvas({
  import draw: *
  // 满幅旧纸底色
  draw.rect(P(0, 0), P(817, 520), fill: rgb("#f2ebd3"), stroke: none)
  // 纸面泛黄斑与细边框
  draw.line(P(6, 7), P(811, 7), P(811, 513), P(6, 513), close: true, stroke: 0.7pt + rgb("#c9bfa2"))

  // ---------- 顶部标题 ----------
  draw.content(P(428, 36), anchor: "center", text(size: 15.2pt, fill: rgb("#4a3b33"), tracking: 0.04em)[EXPOSITION NATIONALE  SUISSE  GENÈVE  1896.])

  // ---------- 远山 ----------
  let mountain(pts, col) = {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: col, stroke: none)
  }
  mountain(((140, 150), (180, 108), (228, 82), (270, 88), (310, 108), (350, 118), (410, 110), (470, 94), (520, 102), (570, 128), (600, 150)), rgb("#b9b0ae"))
  // 山体亮面与阴影
  mountain(((180, 108), (228, 82), (250, 100), (215, 118), (192, 132)), rgb("#d8c7c0"))
  mountain(((228, 82), (270, 88), (286, 108), (262, 118), (246, 106)), rgb("#a89ba0"))
  mountain(((410, 110), (470, 94), (492, 112), (452, 126), (426, 124)), rgb("#a8a0a6"))
  mountain(((470, 94), (520, 102), (552, 126), (510, 132), (488, 120)), rgb("#c4b3b0"))

  // 远景草坡与天空过渡
  draw.line(P(140, 150), P(240, 142), P(350, 150), P(480, 140), P(600, 150), stroke: 1.5pt + rgb("#b8bf9a"))

  // ---------- 左侧树 ----------
  draw.line(P(78, 172), P(76, 236), stroke: 3.2pt + rgb("#6a5a44"))
  draw.line(P(74, 200), P(58, 180), stroke: 2.0pt + rgb("#6a5a44"))
  draw.line(P(76, 206), P(96, 178), stroke: 2.0pt + rgb("#6a5a44"))
  for q in ((62, 148, 24), (82, 132, 26), (104, 142, 24), (92, 164, 26), (64, 172, 22), (112, 166, 20), (80, 186, 22)) {
    draw.circle(P(q.at(0), q.at(1)), radius: q.at(2) * u, fill: rgb("#a8b06a"), stroke: none)
  }
  for q in ((70, 140, 10), (92, 130, 10), (108, 152, 9), (70, 180, 9)) {
    draw.circle(P(q.at(0), q.at(1)), radius: q.at(2) * u, fill: rgb("#d8c46a"), stroke: none)
  }

  // ---------- 左侧瑞士木屋 ----------
  let chalet(x, y, w, h, roof-col) = {
    // 墙体
    draw.rect(P(x, y), P(x + w, y + h), fill: rgb("#e6d2ae"), stroke: 0.6pt + rgb("#6a5440"))
    // 深色木构阳台
    draw.rect(P(x + w * 0.08, y + h * 0.30), P(x + w * 0.92, y + h * 0.44), fill: rgb("#7a4a34"), stroke: none)
    for k in range(7) {
      draw.line(P(x + w * (0.14 + k * 0.11), y + h * 0.30), P(x + w * (0.14 + k * 0.11), y + h * 0.44), stroke: 0.8pt + rgb("#d8b888"))
    }
    // 窗户
    for k in range(3) {
      draw.rect(P(x + w * (0.18 + k * 0.26), y + h * 0.58), P(x + w * (0.34 + k * 0.26), y + h * 0.78), fill: rgb("#5a4a3a"), stroke: 0.5pt + rgb("#e8d8b8"))
    }
    // 屋顶（出檐）
    draw.line(P(x - w * 0.10, y + h * 0.12), P(x + w * 0.50, y - h * 0.30), P(x + w * 1.10, y + h * 0.12), P(x + w * 1.06, y + h * 0.22), P(x + w * 0.50, y - h * 0.16), P(x - w * 0.06, y + h * 0.22), close: true, fill: roof-col, stroke: 0.6pt + rgb("#4a3a2e"))
  }
  chalet(90, 118, 78, 62, rgb("#8a6a4e"))
  chalet(168, 128, 42, 46, rgb("#6a5a48"))
  chalet(390, 140, 82, 60, rgb("#8a5a44"))

  // ---------- 中央教堂 ----------
  // 教堂主体
  draw.rect(P(322, 152), P(398, 214), fill: rgb("#eedec0"), stroke: 0.6pt + rgb("#6a5440"))
  draw.line(P(318, 152), P(360, 120), P(402, 152), close: true, fill: rgb("#9a5a44"), stroke: 0.6pt + rgb("#4a3a2e"))
  // 门廊三角山墙与入口
  draw.line(P(326, 196), P(352, 166), P(380, 196), close: true, fill: rgb("#e2cfa8"), stroke: 0.7pt + rgb("#6a5440"))
  draw.rect(P(346, 190), P(360, 214), fill: rgb("#6a3e30"), stroke: none)
  draw.rect(P(332, 174), P(342, 188), fill: rgb("#7a4a3a"), stroke: none)
  // 钟楼塔身
  draw.rect(P(282, 96), P(322, 214), fill: rgb("#ead9b8"), stroke: 0.7pt + rgb("#6a5440"))
  draw.rect(P(284, 100), P(296, 116), fill: rgb("#d8c49e"), stroke: none)
  draw.rect(P(286, 88), P(318, 98), fill: rgb("#8a6a4a"), stroke: none)
  // 钟面
  draw.circle(P(302, 112), radius: 8.5 * u, fill: rgb("#f4ead2"), stroke: 1.0pt + rgb("#5a4a3a"))
  draw.line(P(302, 112), P(302, 106), stroke: 0.8pt + rgb("#5a4a3a"))
  draw.line(P(302, 112), P(307, 114), stroke: 0.8pt + rgb("#5a4a3a"))
  // 尖塔
  draw.line(P(302, 42), P(278, 90), P(326, 90), close: true, fill: rgb("#8a5a48"), stroke: 0.7pt + rgb("#4a3a2e"))
  draw.line(P(302, 42), P(302, 30), stroke: 1.0pt + rgb("#5a4a3a"))
  draw.line(P(297, 35), P(307, 35), stroke: 1.0pt + rgb("#5a4a3a"))
  // 塔身装饰横线
  draw.line(P(282, 126), P(322, 126), stroke: 0.8pt + rgb("#8a7a5a"))
  draw.line(P(282, 168), P(322, 168), stroke: 0.6pt + rgb("#a89a7a"))

  // ---------- 右侧木屋群 ----------
  chalet(440, 132, 46, 56, rgb("#7a5a46"))
  chalet(492, 118, 72, 70, rgb("#8a6a50"))
  chalet(566, 100, 92, 104, rgb("#7a5a44"))
  // 最右大木屋立面细节
  draw.rect(P(598, 132), P(650, 190), fill: rgb("#6a4636"), stroke: 0.6pt + rgb("#3a2a22"))
  for k in range(5) {
    draw.line(P(602 + k * 10, 132), P(602 + k * 10, 190), stroke: 0.8pt + rgb("#b89a6a"))
  }
  draw.rect(P(606, 200), P(646, 216), fill: rgb("#8a6a4a"), stroke: 0.5pt + rgb("#3a2a22"))
  // 烟囱
  draw.rect(P(622, 84), P(634, 104), fill: rgb("#d8c8a8"), stroke: 0.6pt + rgb("#6a5440"))

  // ---------- 中景草地与道路 ----------
  draw.line(P(150, 190), P(300, 186), P(420, 190), P(600, 200), P(640, 230), P(560, 248), P(430, 244), P(300, 236), P(180, 220), close: true, fill: rgb("#e6d2ae"), stroke: none)
  // 中央黄绿树
  draw.line(P(360, 236), P(362, 180), stroke: 2.6pt + rgb("#6a5a44"))
  for q in ((346, 158, 26), (374, 150, 28), (394, 168, 22), (356, 182, 24), (380, 184, 22)) {
    draw.circle(P(q.at(0), q.at(1)), radius: q.at(2) * u, fill: rgb("#c8c46a"), stroke: none)
  }
  for q in ((350, 150, 10), (378, 148, 10), (392, 160, 9)) {
    draw.circle(P(q.at(0), q.at(1)), radius: q.at(2) * u, fill: rgb("#e2d482"), stroke: none)
  }

  // ---------- 溪流、石岸与小桥 ----------
  // 水面
  draw.line(P(70, 240), P(230, 250), P(360, 270), P(460, 300), P(420, 340), P(280, 350), P(150, 330), P(80, 290), close: true, fill: rgb("#a8c4a8"), stroke: none)
  // 水波高光
  for j in range(7) {
    let y = 276 + j * 9
    draw.line(P(130 + calc.rem(j, 3) * 22, y), P(190 + calc.rem(j, 3) * 18, y + 2), stroke: 1.4pt + rgb("#d2e2cc"))
    draw.line(P(250 + calc.rem(j, 2) * 26, y + 4), P(320 + calc.rem(j, 2) * 22, y + 6), stroke: 1.2pt + rgb("#c4d8be"))
  }
  // 石岸（左）
  let rocks = ((96, 226, 12), (112, 236, 10), (128, 228, 11), (142, 244, 12), (160, 240, 10), (176, 252, 11), (196, 246, 9), (88, 244, 9))
  for r in rocks {
    draw.circle(P(r.at(0), r.at(1)), radius: r.at(2) * u, fill: rgb("#b8aa98"), stroke: 0.5pt + rgb("#7a6e60"))
    draw.circle(P(r.at(0) - 2, r.at(1) - 2), radius: r.at(2) * 0.55 * u, fill: rgb("#d2c6b4"), stroke: none)
  }
  // 小溪上的木桥
  draw.line(P(112, 220), P(206, 214), stroke: 4.2pt + rgb("#7a5238"))
  draw.line(P(112, 226), P(206, 220), stroke: 1.6pt + rgb("#5a3e2a"))
  for k in range(7) {
    draw.line(P(118 + k * 14, 200), P(118 + k * 14, 220), stroke: 1.6pt + rgb("#6a4a34"))
  }
  draw.line(P(112, 200), P(206, 194), stroke: 2.2pt + rgb("#6a4a34"))

  // ---------- 溪中小舟与船夫 ----------
  draw.line(P(290, 284), P(330, 300), P(402, 292), P(422, 278), P(350, 282), close: true, fill: rgb("#7a5a3e"), stroke: 0.7pt + rgb("#4a3424"))
  draw.line(P(300, 286), P(392, 288), stroke: 1.0pt + rgb("#c4a878"))
  // 船夫（站立，白衬衫深裤）
  draw.circle(P(368, 242), radius: 5.6 * u, fill: rgb("#e8c8a8"), stroke: none)
  draw.line(P(368, 240), P(370, 238), stroke: 3.2pt + rgb("#4a3a2c"))
  draw.rect(P(361, 250), P(376, 280), fill: rgb("#e8e2d2"), stroke: none)
  draw.line(P(364, 280), P(362, 296), stroke: 3.2pt + rgb("#4a4038"))
  draw.line(P(374, 280), P(376, 296), stroke: 3.2pt + rgb("#4a4038"))
  // 船桨
  draw.line(P(360, 270), P(342, 300), stroke: 1.6pt + rgb("#5a4632"))
  draw.line(P(342, 300), P(368, 292), stroke: 3.0pt + rgb("#8a6a48"))
  // 船夫2（坐姿，浅色）
  draw.circle(P(340, 262), radius: 4.8 * u, fill: rgb("#e8c8a8"), stroke: none)
  draw.rect(P(332, 268), P(348, 286), fill: rgb("#d8d2c2"), stroke: none)
  // 倒影
  draw.line(P(350, 300), P(372, 320), stroke: 1.6pt + rgb("#7a8a6a"))
  draw.line(P(362, 298), P(380, 316), stroke: 1.4pt + rgb("#7a8a6a"))

  // ---------- 右侧人物与马车 ----------
  let person(x, y, col) = {
    draw.circle(P(x, y), radius: 3.8 * u, fill: rgb("#e0be9c"), stroke: none)
    draw.line(P(x, y + 3), P(x, y + 20), stroke: 6.0pt + col)
    draw.line(P(x, y + 20), P(x - 3, y + 34), stroke: 2.4pt + rgb("#4a3e34"))
    draw.line(P(x, y + 20), P(x + 3, y + 34), stroke: 2.4pt + rgb("#4a3e34"))
  }
  person(424, 204, rgb("#6a7a9a"))
  person(438, 204, rgb("#8a5a4a"))
  person(452, 206, rgb("#5a6a5a"))
  // 马车
  draw.line(P(510, 208), P(552, 206), stroke: 5.0pt + rgb("#c8b45a"))
  draw.line(P(512, 208), P(512, 226), stroke: 1.6pt + rgb("#7a5a3a"))
  draw.line(P(550, 206), P(550, 224), stroke: 1.6pt + rgb("#7a5a3a"))
  draw.circle(P(510, 228), radius: 8 * u, stroke: 1.4pt + rgb("#5a4a3a"), fill: none)
  draw.circle(P(552, 226), radius: 8 * u, stroke: 1.4pt + rgb("#5a4a3a"), fill: none)
  // 马
  draw.line(P(566, 204), P(590, 202), stroke: 7.0pt + rgb("#6a5644"))
  draw.line(P(588, 202), P(596, 192), stroke: 5.0pt + rgb("#6a5644"))
  draw.line(P(568, 208), P(566, 226), stroke: 1.8pt + rgb("#4a3a2e"))
  draw.line(P(580, 208), P(582, 226), stroke: 1.8pt + rgb("#4a3a2e"))
  draw.line(P(552, 214), P(568, 206), stroke: 1.0pt + rgb("#4a3a2e"))

  // ---------- “VILLAGE SUISSE”黄色缎带 ----------
  draw.line(P(92, 300), P(190, 296), P(290, 300), P(288, 322), P(190, 318), P(94, 322), close: true, fill: rgb("#e8d48a"), stroke: 0.7pt + rgb("#c8b060"))
  draw.content(P(190, 310), anchor: "center", text(size: 14.2pt, fill: rgb("#d07a52"), tracking: 0.04em)[VILLAGE SUISSE])

  // ---------- 左下角花束 ----------
  // 绿茎叶
  for q in ((64, 356, 30, 16), (84, 372, 34, 18), (112, 376, 30, 18), (150, 360, 34, 16), (60, 330, 26, 14)) {
    draw.line(P(q.at(0) - 18, q.at(1) + 4), P(q.at(0) + 18, q.at(1) - 3), stroke: 4.2pt + rgb("#7a8a52"))
  }
  // 白色雏菊（花瓣 + 黄心）
  let daisy(cx, cy, r) = {
    for k in range(10) {
      let a = k * 36deg
      draw.line(P(cx, cy), P(cx + r * calc.cos(a), cy + r * calc.sin(a)), stroke: 4.2pt + rgb("#f4f0e0"))
    }
    draw.circle(P(cx, cy), radius: r * 0.30 * u, fill: rgb("#e2b84a"), stroke: none)
  }
  daisy(92, 322, 26)
  daisy(142, 336, 24)
  daisy(182, 340, 20)
  // 粉色与蓝色小花
  for q in ((86, 352), (104, 362), (122, 352), (158, 366), (210, 332), (224, 342)) {
    draw.circle(P(q.at(0), q.at(1)), radius: 8 * u, fill: rgb("#e0a0a0"), stroke: none)
    draw.circle(P(q.at(0), q.at(1)), radius: 3 * u, fill: rgb("#f2d070"), stroke: none)
  }
  for q in ((140, 360), (168, 350), (232, 336)) {
    for k in range(5) {
      draw.circle(P(q.at(0) + 7 * calc.cos(k * 72deg), q.at(1) + 7 * calc.sin(k * 72deg)), radius: 5 * u, fill: rgb("#9aaad0"), stroke: none)
    }
    draw.circle(P(q.at(0), q.at(1)), radius: 3 * u, fill: rgb("#f0e0a0"), stroke: none)
  }

  // 缎带文字置于花草之上，保证完整可读
  draw.line(P(92, 300), P(190, 296), P(290, 300), P(288, 322), P(190, 318), P(94, 322), close: true, fill: rgb("#e8d48a"), stroke: 0.7pt + rgb("#c8b060"))
  draw.content(P(190, 310), anchor: "center", text(size: 14.2pt, fill: rgb("#d07a52"), tracking: 0.04em)[VILLAGE SUISSE])

  // ---------- 左侧竖排出版印记 ----------
  draw.content(P(30, 388), anchor: "center", text(size: 5.0pt, fill: rgb("#5a5048"), tracking: 0.08em)[
    #trot(-90deg, reflow: true)[MÜLLER & TRÜB AARAU, DÉPOSÉ. N.° 53.]
  ])
})
