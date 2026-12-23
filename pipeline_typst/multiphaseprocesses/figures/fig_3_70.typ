// =====================================================================
// 图 3.69 —— 用于测量垂直管中传质系数的降膜装置示意图（CeTZ 手工重绘）
//           (a) 气-液系统管路图；(b) 实验装置照片及下部几何模型
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_70.png（1061×1361 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点，y 向下），由 P(x, y) 换算到画布；
//   * 上部 (a) 为 P&ID 管路图：外框、内循环管路、立式降膜接触器
//     （带液膜、观察窗）、压力/温度仪表、气瓶、泵与阀门；
//   * 上部 (b) 为实验装置照片的矢量重绘（灰阶机械纹理 + 红色虚线椭圆）；
//   * 下部左为同心圆管截面，下部右为降膜速度分布与液膜厚度示意。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1061 : 1361，宽 20 cm
#let u = 20 / 1061
#set page(width: 20cm, height: 1361 * u * 1cm, margin: 0pt)
#let c-ink = rgb("#1A1A1A")
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, fill: c-ink, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板
#let c-red = rgb("#ED1C24")
#let c-gray = rgb("#9FA3A6")
#let c-light = rgb("#D8DBDD")
#let c-dark = rgb("#2E3032")

// 基础描边
#let pipe = stroke(paint: c-ink, thickness: 1pt, cap: "round", join: "round")
#let thin = stroke(paint: c-ink, thickness: 0.7pt, cap: "round", join: "round")
#let red-dash = stroke(paint: c-red, thickness: 1.3pt, cap: "round", dash: (7pt, 5pt))
#let red-line = stroke(paint: c-red, thickness: 1.3pt, cap: "round", join: "round")

// 直线段
#let ln(a, b, st: pipe) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)
// 折线
#let pl(..pts) = {
  let ps = pts.pos()
  for i in range(ps.len() - 1) { ln(ps.at(i), ps.at(i + 1)) }
}
// 文本
#let txt(x, y, body, size: 11pt) = draw.content(P(x, y), [#text(size: size, body)])

// 阀门符号：两对顶三角形
#let valve(x, y, w: 9, h: 7) = {
  draw.line(P(x - w, y - h), P(x, y), P(x - w, y + h), close: true, fill: white, stroke: thin)
  draw.line(P(x + w, y - h), P(x, y), P(x + w, y + h), close: true, fill: white, stroke: thin)
}

// 仪表圆圈（带水平分隔线与编号）
#let gauge(x, y, label, r: 18) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: pipe)
  draw.line(P(x - r, y), P(x + r, y), stroke: thin)
  draw.content(P(x, y - 7), [#text(size: 9pt, label)])
}

// 箭头
#let arrow(a, b, st: red-line, head: 9) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  let bx = b.at(0) - ux * head
  let by = b.at(1) - uy * head
  draw.line(
    P(bx + nx * head * 0.5, by + ny * head * 0.5),
    P(b.at(0), b.at(1)),
    P(bx - nx * head * 0.5, by - ny * head * 0.5),
    stroke: st,
  )
}

// 确定性伪随机
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas({
  draw.rect(P(0, 0), P(1061, 1361), fill: white, stroke: none)

  // ===================================================================
  // 面板角标 (a) / (b) 与 (a) 的外框
  // ===================================================================
  draw.circle(P(227, 32), radius: 16 * u, fill: white, stroke: pipe)
  draw.content(P(227, 33), [#text(weight: "bold", size: 12pt, style: "italic")[a]])
  draw.circle(P(791, 32), radius: 16 * u, fill: white, stroke: pipe)
  draw.content(P(791, 33), [#text(weight: "bold", size: 12pt, style: "italic")[b]])

  // (a) 图外框
  draw.rect(P(12, 68), P(450, 695), stroke: pipe)

  // ===================================================================
  // 上部 (a)：气-液系统管路示意图
  // ===================================================================
  // --- 顶部/左侧循环回路 ---
  ln((67, 95), (67, 600))
  ln((67, 95), (390, 95))
  ln((390, 95), (390, 330))
  ln((67, 600), (289, 600))
  ln((31, 685), (140, 685))
  ln((140, 685), (450, 685))
  // 外框右上的放空口（小 V 形）
  ln((441, 68), (450, 87))
  ln((459, 68), (450, 87))

  // --- 立式降膜接触器（右侧竖管） ---
  ln((433, 100), (433, 330))
  ln((449, 100), (449, 330))
  // 上部各法兰/取样口
  for y in (135, 178, 245, 288) {
    draw.rect(P(424, y), P(458, y + 10), fill: white, stroke: thin)
  }
  // 毛细管 + 液膜区（黑/白段交替）
  draw.rect(P(433, 330), P(449, 605), fill: white, stroke: pipe)
  draw.rect(P(433, 330), P(449, 352), fill: c-dark, stroke: none)
  draw.rect(P(433, 430), P(449, 475), fill: c-dark, stroke: none)
  draw.rect(P(433, 500), P(449, 545), fill: c-dark, stroke: none)
  draw.rect(P(433, 590), P(449, 605), fill: c-dark, stroke: none)
  // 观察窗（右侧窄条）
  draw.rect(P(451, 365), P(460, 448), fill: white, stroke: thin)
  // 下部支管与阀门
  ln((449, 535), (480, 535))
  valve(492, 535, w: 8, h: 7)
  ln((502, 535), (520, 535))
  ln((449, 590), (495, 590))
  // 底部排出管与仪表
  ln((449, 605), (449, 620))
  ln((395, 595), (433, 595))
  gauge(515, 590, [TI], r: 18)

  // --- 上部支路与三根引压/测温支管 ---
  ln((390, 155), (415, 155))
  ln((390, 200), (427, 200))
  ln((390, 260), (427, 260))
  // 支管上的小阀块
  for (x, y) in ((408, 152), (408, 197), (408, 257)) {
    draw.rect(P(x, y), P(x + 12, y + 8), fill: white, stroke: thin)
  }
  // 仪表
  gauge(310, 150, [TI], r: 18)
  ln((328, 150), (390, 150))
  gauge(360, 190, [PI], r: 18)
  ln((378, 190), (390, 190))
  gauge(388, 226, [PI], r: 17)
  gauge(262, 292, [TI], r: 18)
  ln((280, 292), (390, 292))
  gauge(262, 360, [PIC], r: 18)

  // --- 气瓶与压力调节支路 ---
  ln((262, 378), (262, 398))
  ln((262, 398), (190, 398))
  // 气瓶
  draw.rect(P(160, 455), P(200, 543), radius: 8 * u, fill: white, stroke: pipe)
  draw.rect(P(172, 442), P(188, 455), fill: white, stroke: pipe)
  ln((180, 442), (180, 430))
  ln((180, 430), (190, 398))
  // 管线上三个阀与支路阀
  valve(190, 398, w: 9, h: 6)
  valve(280, 398, w: 9, h: 6)
  ln((300, 398), (340, 398))
  ln((340, 398), (340, 330))
  ln((340, 330), (390, 330))
  // 带弹簧的调节阀
  draw.line(P(330, 360), P(344, 338), close: true, fill: white, stroke: thin)
  ln((337, 338), (337, 326))
  ln((330, 326), (344, 326))
  txt(232, 490, [天然气])
  txt(260, 428, [1-36 bar])

  // --- 注射器/泵支路（中部） ---
  txt(250, 553, [注射器])
  txt(240, 576, [泵])
  // 泵（圆 + 内三角）
  draw.circle(P(305, 598), radius: 16 * u, fill: white, stroke: pipe)
  draw.line(P(310, 592), P(310, 604), P(296, 598), close: true, fill: white, stroke: thin)
  ln((321, 598), (360, 598))
  // B1 控制块
  draw.rect(P(358, 568), P(396, 608), fill: white, stroke: pipe)
  txt(377, 576, [B1], size: 9pt)
  draw.line(P(365, 592), P(377, 585), P(377, 599), close: true, fill: white, stroke: thin)
  draw.line(P(389, 592), P(377, 585), P(377, 599), close: true, fill: white, stroke: thin)
  ln((396, 595), (433, 595))

  // --- 底部恒温浴/泵支路 ---
  txt(238, 658, [温度])
  txt(238, 681, [浴室])
  draw.rect(P(270, 655), P(300, 720), fill: white, stroke: pipe)
  ln((300, 660), (450, 660))
  gauge(373, 648, [TI], r: 18)
  ln((373, 660), (373, 666))
  // 左下泵与阀
  valve(70, 685, w: 9, h: 7)
  draw.circle(P(148, 685), radius: 16 * u, fill: white, stroke: pipe)
  draw.line(P(153, 679), P(153, 691), P(139, 685), close: true, fill: white, stroke: thin)

  // --- 右侧标注（液膜开启/毛细管外/观察窗，各带虚线指示箭头） ---
  txt(580, 352, [液膜开启])
  txt(548, 380, [毛细管外])
  draw.line(P(466, 352), P(506, 352), stroke: stroke(paint: c-ink, thickness: 0.9pt, dash: (3pt, 3pt)))
  draw.line(P(506, 352), P(497, 346), stroke: thin)
  draw.line(P(506, 352), P(497, 358), stroke: thin)
  txt(536, 419, [观察窗])
  draw.line(P(466, 419), P(498, 419), stroke: stroke(paint: c-ink, thickness: 0.9pt, dash: (3pt, 3pt)))
  draw.line(P(498, 419), P(489, 413), stroke: thin)
  draw.line(P(498, 419), P(489, 425), stroke: thin)

  // ===================================================================
  // 上部 (b)：实验装置照片（矢量纹理重绘）
  // ===================================================================
  let px0 = 745
  let px1 = 1040
  let py0 = 70
  let py1 = 695
  draw.rect(P(px0, py0), P(px1, py1), fill: rgb("#6E7275"), stroke: none)
  // 照片底色分区：上暗下亮
  draw.rect(P(px0, py0), P(px1, 420), fill: rgb("#3A3D40"), stroke: none)
  draw.rect(P(px0 + 120, 200), P(px1, 420), fill: rgb("#202224"), stroke: none)
  // 金属柱体与法兰（简化机械结构）
  draw.rect(P(820, 90), P(860, 440), fill: c-gray, stroke: none)
  draw.rect(P(860, 180), P(930, 420), fill: rgb("#4A4D50"), stroke: none)
  draw.rect(P(755, 520), P(1030, 600), fill: c-light, stroke: stroke(paint: c-ink, thickness: 0.6pt))
  let ellp = ()
  for i in range(0, 37) {
    let th = i / 36 * 360deg
    ellp.push(P(890 + 140 * calc.cos(th), 610 + 40 * calc.sin(th)))
  }
  draw.line(..ellp, fill: c-gray, stroke: stroke(paint: c-ink, thickness: 0.6pt))
  draw.circle(P(800, 610), radius: 38 * u, fill: rgb("#B9BCBE"), stroke: stroke(paint: c-ink, thickness: 0.7pt))
  draw.circle(P(800, 610), radius: 20 * u, fill: rgb("#2B2D2F"), stroke: stroke(paint: c-ink, thickness: 0.7pt))
  draw.rect(P(940, 590), P(1000, 650), fill: rgb("#C9CCCE"), stroke: stroke(paint: c-ink, thickness: 0.5pt))
  // 细小机械纹理：随机灰点
  for i in range(0, 500) {
    let x = px0 + 3 + rnd(i, 1) * (px1 - px0 - 6)
    let y = py0 + 3 + rnd(i, 2) * (py1 - py0 - 6)
    let g = 30 + 170 * rnd(i, 3)
    let r = 1 + rnd(i, 4) * 2.4
    draw.circle(P(x, y), radius: r * u, fill: rgb(int(g), int(g), int(g + 2)), stroke: none)
  }
  // 红色虚线椭圆（标出降膜接触器区域）
  let ell = ()
  for i in range(0, 73) {
    let th = i / 72 * 360deg
    ell.push(P(901 + 41 * calc.cos(th), 262 + 184 * calc.sin(th)))
  }
  draw.line(..ell, stroke: red-dash)
  // 红色指示箭头（照片 → 文字）
  arrow((765, 103), (704, 132), st: red-line)
  arrow((765, 248), (704, 252), st: red-line)
  // 照片右侧标注
  txt(655, 117, [查看])
  txt(655, 142, [窗口])
  txt(630, 250, [降膜])
  txt(630, 275, [接触器])

  // ===================================================================
  // 图题（两行）
  // ===================================================================
  draw.content(P(13, 757), anchor: "west", [#text(size: 12.5pt)[图3.69：用于测量垂直管中传质系数的降膜装置示意图]])
  draw.content(P(13, 786), anchor: "west", [#text(size: 12.5pt)[气-液系统 (a)，实验装置的照片 (b) [3]。]])

  // ===================================================================
  // 下部左侧 (a)：同心圆管截面
  // ===================================================================
  draw.circle(P(145, 873), radius: 16 * u, fill: white, stroke: pipe)
  draw.content(P(145, 874), [#text(weight: "bold", size: 12pt, style: "italic")[a]])
  draw.circle(P(145, 1100), radius: 122 * u, fill: none, stroke: pipe)
  draw.circle(P(145, 1100), radius: 68 * u, fill: white, stroke: pipe)
  txt(145, 935, [d#sub[film] = δ#sub[L] = d#sub[L]])
  // 外环厚度双箭头
  draw.line(P(145, 1002), P(145, 1042), stroke: thin)
  draw.line(P(139, 1010), P(145, 1002), P(151, 1010), stroke: thin)
  draw.line(P(139, 1034), P(145, 1042), P(151, 1034), stroke: thin)
  // 内径双箭头与文字
  draw.line(P(95, 1100), P(205, 1100), stroke: thin)
  draw.line(P(103, 1094), P(95, 1100), P(103, 1106), stroke: thin)
  draw.line(P(197, 1094), P(205, 1100), P(197, 1106), stroke: thin)
  txt(147, 1092, [毛细管], size: 13pt)
  draw.content(P(15, 1345), anchor: "west", [#text(size: 12pt)[d#sub[毛细管] =1.58e-3 [m]]])

  // ===================================================================
  // 下部右侧 (b)：降膜速度分布与液膜厚度
  // ===================================================================
  draw.circle(P(470, 873), radius: 16 * u, fill: white, stroke: pipe)
  draw.content(P(470, 874), [#text(weight: "bold", size: 12pt, style: "italic")[b]])
  // 左侧管壁（灰条）与右侧气柱壁（灰条）
  draw.rect(P(330, 960), P(372, 1285), fill: c-gray, stroke: none)
  draw.rect(P(572, 945), P(612, 1285), fill: c-gray, stroke: none)
  // 液膜自由界面
  ln((460, 960), (460, 1285))
  // 液膜标注
  txt(413, 958, [液體], size: 12pt)
  txt(413, 982, [film], size: 12pt)
  // 速度分布：近似抛物线边界 + 竖直虚线
  let prof = ()
  for i in range(0, 21) {
    let t = i / 20
    let yy = 992 + t * 78
    let xx = 460 - 30 * (1 - t * t)
    prof.push(P(xx, yy))
  }
  draw.line(..prof, stroke: pipe)
  ln((460, 992), (460, 1070), st: thin)
  ln((460, 992), (430, 992), st: thin)
  for k in range(1, 5) {
    let yy = 992 + k * 15.6
    let xx = 460 - 30 * (1 - (k / 5) * (k / 5))
    ln((xx, yy), (460, yy), st: stroke(paint: c-ink, thickness: 0.6pt, dash: (3pt, 2pt)))
  }
  // 三个向下的小箭头（速度方向）
  for xx in (438, 446, 454) {
    draw.line(P(xx, 1002), P(xx, 1040), stroke: thin)
    draw.line(P(xx - 4, 1033), P(xx, 1040), P(xx + 4, 1033), stroke: thin)
  }
  txt(500, 960, [天然气])
  txt(497, 1056, [速度])
  txt(483, 1160, [接口])
  // 总长 L 双箭头
  draw.line(P(563, 952), P(563, 1285), stroke: thin)
  draw.line(P(557, 962), P(563, 952), P(569, 962), stroke: thin)
  draw.line(P(557, 1275), P(563, 1285), P(569, 1275), stroke: thin)
  txt(556, 1060, [L])
  // 底部管壁与液膜厚度双箭头
  draw.line(P(330, 1285), P(330, 1268), stroke: thin)
  draw.line(P(372, 1285), P(372, 1268), stroke: thin)
  draw.line(P(330, 1268), P(372, 1268), stroke: thin)
  draw.line(P(338, 1262), P(330, 1268), P(338, 1274), stroke: thin)
  draw.line(P(364, 1262), P(372, 1268), P(364, 1274), stroke: thin)
  draw.line(P(460, 1285), P(460, 1272), stroke: thin)
  draw.line(P(460, 1272), P(330, 1272), stroke: thin)
  txt(362, 1312, [毛细管], size: 12pt)
  txt(432, 1280, [δ#sub[L]], size: 12pt)
  draw.content(P(330, 1345), anchor: "west", [#text(size: 12pt)[δ#sub[L]=f(Q#sub[L]), L=0.18[m]]])
})
