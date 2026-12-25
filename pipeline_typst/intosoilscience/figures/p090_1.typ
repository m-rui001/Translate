// =====================================================================
// 图：由实测样点 + 环境协变量栅格拟合土壤属性图的概念流程
// 原图：figures/p090_1.jpg（946×230 px）
// 左：已知采样点的实测值；中：五层协变量栅格；右：预测得到的连续土壤图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PW = 946
#let PH = 230
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, lang: "zh", region: "cn")

// 左侧样点（由原图逐点量取的像素坐标）
#let points = (
  (374,66),(220,64),(143,66),(182,67),(200,67),(218,67),(44,70),(148,70),(168,71),(217,71),
  (196,73),(78,75),(41,76),(112,77),(43,78),(50,80),(72,82),(208,82),(70,85),(16,86),(44,86),
  (14,90),(28,93),(118,93),(74,95),(57,96),(144,100),(65,105),(177,106),(201,108),(172,110),
  (185,110),(71,114),(224,113),(70,116),(21,118),(98,122),(110,122),(152,124),(55,126),
  (107,126),(23,128),(111,130),(162,134),(127,134),(29,135),(140,138),(134,140),(52,140),
  (70,140),(222,144),(231,144),(134,145),(166,151),(34,152),(140,153),(178,153),(196,153),
  (83,154),(161,154),(84,158),(178,162),(27,162),(88,162),(202,162),(212,164),(55,170),
  (105,172),(31,173),(137,174),
)

// 确定性伪随机数（用于纹理，不依赖外部随机源）
#let pr(i, k) = {
  let v = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  v - calc.floor(v)
}

#let gold = rgb(223, 167, 62)
#let red = rgb(190, 45, 60)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左：采样点面板 ----------
  draw.rect(P(1, 62), P(389, 176), fill: rgb(247, 247, 247), stroke: 0.6pt + rgb(215, 215, 215))
  for (x, y) in points {
    draw.circle(P(x, y), radius: 0.95 * u, fill: rgb(110, 110, 110), stroke: none)
  }

  // ---------- 加号 ----------
  draw.rect(P(252, 98), P(336, 121), fill: gold, stroke: none)
  draw.rect(P(283, 68), P(305, 151), fill: gold, stroke: none)

  // ---------- 中：五层协变量栅格（由后向前叠放，各自裁剪到栅格范围） ----------
  // 1) 灰色航片/正射影像纹理
  draw.clip({ draw.rect(P(353, 31), P(497, 111)) }, {
    draw.rect(P(353, 31), P(497, 111), fill: rgb(184, 184, 184), stroke: none)
    for k in range(0, 11) {
      let x = 353 + k * 14
      draw.line(P(x, 31), P(x + 2, 111), stroke: (0.5 + 0.5 * pr(k, 30)) * 1pt + rgb(105, 105, 105))
    }
    for k in range(0, 5) {
      let y = 36 + k * 16
      draw.line(P(353, y), P(497, y + 3), stroke: 0.8pt + rgb(120, 120, 120))
    }
    for k in range(0, 14) {
      let x = 356 + pr(k, 1) * 130
      let y = 34 + pr(k, 2) * 70
      draw.rect(P(x, y), P(x + 8 + 14 * pr(k, 3), y + 4 + 6 * pr(k, 4)), fill: rgb(140, 140, 140).transparentize(20%), stroke: none)
    }
    for k in range(0, 8) {
      let x = 358 + pr(k, 5) * 124
      let y = 38 + pr(k, 6) * 62
      draw.line(P(x, y), P(x + 12 * (pr(k, 7) - 0.5), y + 10), stroke: 1.4pt + rgb(75, 75, 75))
    }
  })

  // 2) 淡蓝栅格（水分/地形协变量）
  draw.clip({ draw.rect(P(379, 53), P(524, 132)) }, {
    draw.rect(P(379, 53), P(524, 132), fill: rgb(209, 229, 247), stroke: none)
    for k in range(0, 14) {
      let x = 382 + pr(k, 5) * 130
      let y = 56 + pr(k, 6) * 72
      draw.rect(P(x, y), P(x + 14 + 24 * pr(k, 7), y + 6 + 12 * pr(k, 8)), fill: rgb(170, 205, 236).transparentize(35%), stroke: none)
      draw.rect(P(x + 4, y + 2), P(x + 20, y + 10), fill: rgb(232, 243, 253).transparentize(30%), stroke: none)
    }
    for k in range(0, 6) {
      draw.circle(P(386 + pr(k, 9) * 124, 58 + pr(k, 10) * 64), radius: (2 + 2 * pr(k, 11)) * u, fill: rgb(105, 165, 220).transparentize(20%), stroke: none)
    }
  })

  // 3) 橙色栅格（有机质/土壤质地协变量）
  draw.clip({ draw.rect(P(409, 74), P(553, 154)) }, {
    draw.rect(P(409, 74), P(553, 154), fill: rgb(246, 163, 78), stroke: none)
    for k in range(0, 12) {
      let x = 412 + pr(k, 12) * 128
      let y = 78 + pr(k, 13) * 70
      draw.rect(P(x, y), P(x + 18 + 26 * pr(k, 14), y + 8 + 12 * pr(k, 15)), fill: rgb(250, 205, 112).transparentize(28%), stroke: none)
    }
    for k in range(0, 10) {
      draw.circle(P(414 + pr(k, 16) * 130, 80 + pr(k, 17) * 68), radius: (1.5 + 2.5 * pr(k, 18)) * u, fill: rgb(253, 231, 170).transparentize(15%), stroke: none)
    }
    // 中部一小块偏绿的斑
    draw.rect(P(496, 112), P(526, 126), fill: rgb(222, 214, 130).transparentize(35%), stroke: none)
  })

  // 4) 黑白斑块栅格（遥感指数/分类栅格）
  draw.clip({ draw.rect(P(437, 97), P(581, 176)) }, {
    draw.rect(P(437, 97), P(581, 176), fill: rgb(250, 250, 250), stroke: none)
    for k in range(0, 460) {
      let x = 438 + pr(k, 19) * 142
      let y = 98 + pr(k, 20) * 77
      let r = 0.8 + 1.9 * pr(k, 21)
      draw.circle(P(x, y), radius: r * u, fill: rgb(20, 20, 20), stroke: none)
    }
    for k in range(0, 70) {
      let x = 440 + pr(k, 22) * 138
      let y = 100 + pr(k, 23) * 72
      draw.circle(P(x, y), radius: (2.6 + 2.2 * pr(k, 24)) * u, fill: rgb(15, 15, 15), stroke: none)
    }
    // 左侧与上部带状的黑色聚集区
    for k in range(0, 18) {
      let y = 100 + k * 4.2
      draw.rect(P(440 + 6 * pr(k, 25), y), P(468 + 10 * pr(k, 26), y + 5), fill: rgb(15, 15, 15), stroke: none)
    }
  })

  // 5) 灰度地形阴影/航片栅格（最前层）
  draw.clip({ draw.rect(P(464, 117), P(609, 197)) }, {
    draw.rect(P(464, 117), P(609, 197), fill: rgb(142, 142, 142), stroke: none)
    // 左上与右下较暗
    draw.line(P(464, 117), P(555, 117), P(609, 138), P(609, 197), P(548, 197), P(464, 170), close: true, fill: rgb(96, 96, 96).transparentize(18%), stroke: none)
    // 横贯中部的较亮波状带
    draw.line(P(464, 172), P(500, 155), P(545, 145), P(580, 148), P(609, 140), P(609, 157), P(575, 162), P(538, 158), P(500, 172), P(464, 184), close: true, fill: rgb(203, 203, 203).transparentize(12%), stroke: none)
    // 波状带内两条暗/亮细流线
    draw.line(P(466, 165), P(505, 150), P(545, 143), P(582, 146), P(608, 143), stroke: 2.6pt + rgb(118, 118, 118))
    draw.line(P(472, 152), P(510, 143), P(548, 139), P(585, 142), stroke: 1.6pt + rgb(72, 72, 72))
    draw.line(P(475, 187), P(515, 178), P(555, 177), P(590, 183), P(609, 188), stroke: 2.2pt + rgb(68, 68, 68))
    // 若干纵向浅沟
    for k in range(0, 9) {
      let x = 472 + k * 15 + 4 * pr(k, 27)
      draw.line(P(x, 120), P(x + 4 * (pr(k, 28) - 0.5), 168 + 8 * pr(k, 29)), stroke: 1.2pt + rgb(88, 88, 88).transparentize(40%))
    }
  })

  // 顶部红色引线（指向协变量层）
  draw.line(P(369, 0), P(398, 31), stroke: 0.9pt + red)

  // 右下红色箭头（由栅格指向建模结果）
  draw.line(P(537, 161), P(592, 212), stroke: 1.1pt + red)
  draw.line(P(592, 212), P(578, 207), stroke: 1.1pt + red)
  draw.line(P(592, 212), P(586, 199), stroke: 1.1pt + red)

  // ---------- 等号 ----------
  draw.rect(P(650, 85), P(710, 98), fill: gold, stroke: none)
  draw.rect(P(650, 117), P(710, 130), fill: gold, stroke: none)

  // ---------- 右：预测的连续土壤属性图（裁剪在地图边框内） ----------
  draw.clip({ draw.rect(P(771, 33), P(945, 198)) }, {
    draw.rect(P(771, 33), P(945, 198), fill: rgb(227, 241, 220), stroke: none)
    // 左侧中绿过渡
    draw.circle(P(790, 68), radius: 42 * u, fill: rgb(205, 232, 198).transparentize(35%), stroke: none)
    draw.circle(P(818, 100), radius: 38 * u, fill: rgb(172, 213, 162).transparentize(30%), stroke: none)
    // 左侧深绿楔形
    draw.line(P(771, 78), P(795, 96), P(808, 125), P(796, 152), P(771, 158), close: true, fill: rgb(64, 140, 82).transparentize(25%), stroke: none)
    draw.circle(P(788, 122), radius: 18 * u, fill: rgb(36, 118, 62).transparentize(12%), stroke: none)
    // 右上深绿大斑块
    draw.circle(P(905, 64), radius: 46 * u, fill: rgb(36, 128, 62).transparentize(10%), stroke: none)
    draw.circle(P(928, 50), radius: 40 * u, fill: rgb(20, 102, 46).transparentize(6%), stroke: none)
    draw.circle(P(882, 104), radius: 22 * u, fill: rgb(60, 145, 78).transparentize(14%), stroke: none)
    // 上中部浅色高值区
    draw.circle(P(826, 60), radius: 26 * u, fill: rgb(244, 250, 240).transparentize(10%), stroke: none)
    draw.circle(P(820, 80), radius: 18 * u, fill: rgb(232, 244, 226).transparentize(20%), stroke: none)
    // 中部与左下浅色带
    draw.circle(P(835, 138), radius: 28 * u, fill: rgb(236, 247, 231).transparentize(20%), stroke: none)
    draw.circle(P(795, 180), radius: 34 * u, fill: rgb(236, 246, 230).transparentize(25%), stroke: none)
    // 右下深绿斑块与中绿过渡
    draw.circle(P(888, 160), radius: 26 * u, fill: rgb(48, 138, 76).transparentize(12%), stroke: none)
    draw.circle(P(878, 155), radius: 15 * u, fill: rgb(26, 108, 56).transparentize(8%), stroke: none)
    draw.circle(P(934, 178), radius: 26 * u, fill: rgb(140, 190, 126).transparentize(20%), stroke: none)
    draw.circle(P(900, 190), radius: 22 * u, fill: rgb(120, 180, 116).transparentize(28%), stroke: none)
  })
  draw.rect(P(771, 33), P(945, 198), fill: none, stroke: 0.6pt + rgb(160, 180, 155))
})
