// =====================================================================
// 图 5.35 —— (上) 图 5.34：流体元在热力学状态空间中沿路径演化的示意
//            + 图注 + (下) 质量通量 / 热通量 / dσ/dt 随时间的三联概念图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_35.png（664×1344 px）
//
// 说明：
//   * 上半部为三维状态空间示意图：三条带箭头坐标轴（x₁、x₂、x₃）交于原点
//     (54,497)，黄色状态面以 x₂ 轴为左边界；灰色流体元（t=t₀、t=t_f）与蓝色
//     流体元（t=t₁）；灰色虚线路径依次穿过 t_f → t₁ → 红点 → t₀；右侧大圆
//     放大插图（圆心 (500,139)，半径 124）展示流体元表面通量（g、j_A,α、q̇_A、
//     w_t、τ_A、ṁ_A、f_V、r_V）；红框给出状态速度定义 ẋ := dx/dt。
//   * 图注 6 行，右端在页面右缘被原图裁切。
//   * 下半部按三种时间/状态区间（浅灰、深灰、黄、红、绿五段色带）绘制三联图：
//     上图为质量通量（橙色峰 + 黑色曲线，含 DSR 反应器），中图为热通量（粗灰线），
//     下图为 dσ/dt（蓝线，含 PFR 与 CSTR 反应器图标及进出箭头）。
//   * 流体元形状、搅拌桨等细节用矢量示意近似；全部坐标自原图逐点实测。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 664×1344，宽 16 cm，保持原图宽高比
#let W = 16
#let u = W / 664
// 裁掉顶部前图 Fig 5.34 及英文图注（原图 y < 809）
#set page(width: W * 1cm, height: 535 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, if y < 809 { -(10000 + 809 - y) * u } else { -(y - 809) * u })

// 颜色（取自原图）
#let c-ink = rgb("#221F20")
#let c-yellow = rgb("#FDBD29")
#let c-gray = rgb("#BBBDC0")
#let c-dgray = rgb("#939597")
#let c-red = rgb("#ED1C24")
#let c-green = rgb("#89C763")
#let c-blue = rgb("#0EAEE5")
#let c-cyc = rgb("#46B1B8") // 放大圆轮廓的青蓝色
#let c-heat = rgb("#6D6E70")
#let c-org = rgb("#F2B33D")

// 开口箭头（尖在 (x1,y1)，两翼到 (bx1,by1)/(bx2,by2)）
#let oa(x0, y0, x1, y1, bx1, by1, bx2, by2, st) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: st)
  draw.line(P(x1, y1), P(bx1, by1), stroke: st)
  draw.line(P(x1, y1), P(bx2, by2), stroke: st)
}
// 实心小箭头（用于通量/流元标注）：自 (x0,y0) 指向 (x1,y1)
// 箭头头部长度 hl、半宽 hw（像素）
#let sa(x0, y0, x1, y1, st, hl: 14, hw: 7) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: st)
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  draw.line(P(x1, y1), P(x1 - hl * ux + hw * uy, y1 - hl * uy - hw * ux), stroke: st)
  draw.line(P(x1, y1), P(x1 - hl * ux - hw * uy, y1 - hl * uy + hw * ux), stroke: st)
}

#context canvas({
  // 白色满幅底板，固定画布范围
  draw.rect(P(0, 0), P(664, 1344), fill: white, stroke: none)

  // ===================================================================
  // 一、上图：流体元在热力学状态空间中的演化
  // ===================================================================

  // 黄色状态面：以 x₂ 轴（原点→(344,338)）为左边界，下边 y=492，
  // 右上角 (644,338) 竖直至 (644,425)，右下切角斜至 (576,492)
  draw.line(
    P(64, 492), P(344, 338), P(644, 338), P(644, 425), P(576, 492), close: true,
    fill: c-yellow, stroke: none,
  )
  // 连接 t=t₁ 流体元与放大圆插图的黄色喇叭形（蓝边）
  draw.line(
    P(254, 252), P(390, 194), P(460, 260), P(262, 306), close: true,
    fill: c-yellow, stroke: stroke(paint: c-blue, thickness: 2.0pt),
  )

  // 虚线演化路径（灰色虚线，先画，被流体元遮住中段）
  let dsh = stroke(paint: rgb("#8C8C8E"), thickness: 1.5pt, dash: (5pt, 3.5pt))
  // t_f 底部 → 左下弯 → 从左侧穿入 t₁
  let path1 = (
    (198, 152), (168, 162), (140, 178), (120, 202), (110, 232), (110, 258),
    (122, 278), (142, 288), (168, 290), (190, 290),
  )
  draw.line(..path1.map(p => P(p.at(0), p.at(1))), stroke: dsh)
  // t₁ 右侧穿出 → 右行下弯 → 红点 → 左下至 t₀ 右上
  let path2 = (
    (262, 288), (300, 294), (342, 302), (374, 311), (400, 326), (412, 340),
    (410, 358), (396, 376), (370, 388), (346, 402), (322, 414), (302, 420),
  )
  draw.line(..path2.map(p => P(p.at(0), p.at(1))), stroke: dsh)

  // 右侧圆形放大插图（黄色圆 + 青蓝轮廓）
  draw.circle(P(500, 139), radius: 124 * u, fill: c-yellow, stroke: stroke(paint: c-cyc, thickness: 2.2pt))
  // 圆内灰色流体元
  draw.line(
    P(402, 152), P(406, 138), P(418, 126), P(432, 118), P(448, 114), P(460, 98),
    P(474, 90), P(490, 88), P(510, 94), P(528, 104), P(540, 120), P(547, 142),
    P(546, 162), P(540, 178), P(530, 192), P(522, 207), P(512, 220), P(498, 229),
    P(478, 234), P(462, 229), P(448, 219), P(435, 207), P(422, 193), P(411, 175),
    close: true, fill: c-dgray, stroke: none,
  )
  // 圆内蓝色局部面元（右上方）
  draw.line(
    P(467, 118), P(472, 105), P(482, 98), P(500, 96), P(520, 98), P(534, 108),
    P(538, 126), P(532, 142), P(518, 152), P(500, 153), P(484, 148), P(472, 138),
    close: true, fill: c-blue, stroke: none,
  )

  // 三条坐标轴（粗线 + 开口大箭头），交点 (54,497)
  let ax = stroke(paint: c-ink, thickness: 2.6pt)
  oa(54, 497, 54, 36, 42, 56, 66, 56, ax) // x₃ 轴（竖直向上）
  oa(54, 497, 613, 497, 591, 487, 591, 507, ax) // x₁ 轴（水平向右）
  oa(54, 497, 338, 340, 310, 352, 326, 362, ax) // x₂ 轴（斜向右上）

  // 三个流体元（不规则圆润团块）
  // t = t_f（灰）
  draw.line(
    P(193, 112), P(196, 90), P(208, 68), P(228, 60), P(247, 63), P(258, 82),
    P(268, 95), P(275, 112), P(272, 132), P(258, 148), P(236, 153), P(216, 147),
    P(203, 133), close: true, fill: c-dgray, stroke: stroke(paint: c-ink, thickness: 1.4pt),
  )
  // t = t₀（灰）
  draw.line(
    P(236, 430), P(238, 408), P(250, 398), P(268, 396), P(286, 401), P(304, 412),
    P(316, 428), P(318, 448), P(308, 466), P(290, 478), P(268, 481), P(248, 472),
    close: true, fill: c-dgray, stroke: stroke(paint: c-ink, thickness: 1.4pt),
  )
  // t = t₁（蓝）
  draw.line(
    P(185, 285), P(190, 262), P(205, 250), P(222, 247), P(238, 252), P(252, 262),
    P(262, 278), P(268, 298), P(262, 318), P(246, 332), P(222, 338), P(202, 330),
    P(188, 316), close: true, fill: c-blue, stroke: stroke(paint: c-ink, thickness: 1.4pt),
  )

  // 指向流体元的小黑箭头（每个流体元 3 支）
  let sm = stroke(paint: c-ink, thickness: 1.8pt)
  for (x0, y0, x1, y1) in (
    (172, 45, 202, 73), (183, 170, 208, 147), (297, 157, 270, 130),   // 指向 t_f
    (188, 222, 208, 255), (145, 320, 182, 303), (293, 337, 262, 308), // 指向 t₁
    (185, 435, 225, 430), (203, 490, 233, 465), (358, 462, 322, 443), // 指向 t₀
  ) {
    sa(x0, y0, x1, y1, sm, hl: 15, hw: 7)
  }

  // ---- 圆内通量标注与箭头 ----
  let sf = 12pt
  draw.content(P(390, 133), anchor: "center", text(size: sf, style: "italic", fill: c-ink)[g])
  draw.content(P(424, 72), anchor: "center", text(size: sf, style: "italic", fill: c-ink)[j#sub[A,α]])
  draw.content(P(487, 52), anchor: "center", text(size: sf, style: "italic", fill: c-ink)[q̇#sub[A]])
  draw.content(P(558, 73), anchor: "center", text(size: sf, style: "italic", fill: c-ink)[w#sub[t]])
  draw.content(P(575, 127), anchor: "center", text(size: sf, style: "italic", fill: c-ink)[τ#sub[A]])
  draw.content(P(573, 188), anchor: "center", text(size: sf, style: "italic", fill: c-ink)[ṁ#sub[A]])
  draw.content(P(505, 191), anchor: "center", text(size: sf, style: "italic", fill: c-ink)[f#sub[V]])
  draw.content(P(502, 133), anchor: "center", text(size: 11pt, style: "italic", fill: c-ink)[r#sub[V]])

  // 外方向内指的黑色箭头（j_A,α、q̇_A、w_t、τ_A、ṁ_A）
  let s2 = stroke(paint: c-ink, thickness: 1.8pt)
  sa(448, 42, 466, 92, s2, hl: 15, hw: 8) // j_A,α
  sa(515, 40, 499, 90, s2, hl: 15, hw: 8) // q̇_A
  sa(579, 71, 545, 112, s2, hl: 15, hw: 8) // w_t
  sa(606, 137, 557, 163, s2, hl: 15, hw: 8) // τ_A
  sa(582, 215, 532, 195, s2, hl: 15, hw: 8) // ṁ_A
  // 蓝色面元内的 4 支小箭头（自 r_V 向外）
  let s3 = stroke(paint: c-ink, thickness: 1.5pt)
  sa(497, 130, 480, 104, s3, hl: 9, hw: 5)
  sa(502, 125, 522, 107, s3, hl: 9, hw: 5)
  sa(487, 125, 474, 142, s3, hl: 9, hw: 5)
  sa(520, 137, 530, 150, s3, hl: 9, hw: 5)

  // 灰色流体元内部向下的大箭头（f_V）与圆点
  draw.circle(P(479, 159), radius: 4.5 * u, fill: c-ink, stroke: none)
  draw.line(P(479, 161), P(479, 219), stroke: stroke(paint: c-ink, thickness: 2.4pt))
  draw.line(P(479, 224), P(466, 210), stroke: stroke(paint: c-ink, thickness: 2.4pt))
  draw.line(P(479, 224), P(492, 210), stroke: stroke(paint: c-ink, thickness: 2.4pt))

  // 放大插图引出线 + Surface Area 标签
  draw.line(P(466, 208), P(512, 272), stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.content(P(545, 274), anchor: "west", text(size: 13.5pt, fill: c-ink)[Surface])
  draw.content(P(545, 308), anchor: "west", text(size: 13.5pt, fill: c-ink)[Area])

  // 红色状态速度点与红色箭头（指向右上方）
  draw.line(P(376, 383), P(421, 349), stroke: stroke(paint: c-red, thickness: 2.4pt))
  draw.line(P(421, 347), P(407, 354), stroke: stroke(paint: c-red, thickness: 2.4pt))
  draw.line(P(421, 347), P(416, 362), stroke: stroke(paint: c-red, thickness: 2.4pt))
  draw.circle(P(370, 388), radius: 5.5 * u, fill: c-red, stroke: none)
  // 红框公式 ẋ := dx/dt
  draw.rect(P(408, 378), P(496, 436), fill: white, stroke: stroke(paint: c-red, thickness: 2.2pt))
  draw.content(P(452, 407), anchor: "center", text(size: 15pt, fill: c-red)[$dot(x) := frac(d x, d t)$])

  // 坐标轴与时刻文字
  draw.content(
    P(25, 269), anchor: "center",
    box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 12.5pt, style: "italic", fill: c-ink)[State Variable x#sub[3]])),
  )
  draw.content(
    P(176, 419), anchor: "center",
    box(inset: 0pt, rotate(-29deg, reflow: true, text(size: 12.5pt, style: "italic", fill: c-ink)[State Variable x#sub[2]])),
  )
  draw.content(P(450, 471), anchor: "center", text(size: 12.5pt, style: "italic", fill: c-ink)[State Variable x#sub[1]])
  draw.content(P(230, 107), anchor: "center", text(size: 12.5pt, style: "italic", fill: c-ink)[t = t#sub[f]])
  draw.content(P(226, 294), anchor: "center", text(size: 12.5pt, style: "italic", fill: c-ink)[t = t#sub[1]])
  draw.content(P(282, 434), anchor: "center", text(size: 12.5pt, style: "italic", fill: c-ink)[t = t#sub[0]])

  // ===================================================================
  // 二、图注（6 行，左对齐，右端在页面右缘裁切）
  // ===================================================================
  let cap = 11.3pt
  let lines = (
    (562.0, [Schematic representation of a fluid element traver], true),
    (595.5, [thermodynamic state space, from #text(style: "italic")[x(t#sub[0])] to #text(style: "italic")[x(t#sub[f])]. The path of the], false),
    (628.0, [internal reaction flux #text(style: "italic")[r#sub[V]] and can be influenced by the volume fo], false),
    (661.5, [over the surface #text(style: "italic")[j#sub[A,α]], the total mass flux #text(style: "italic")[ṁ#sub[A]], heat fluxes #text(style: "italic")[q̇#sub[A]], te], false),
    (694.5, [#text(style: "italic")[τ#sub[A]], and the rate of geometrical change of the fluid element #text(style: "italic")[g]. P], false),
    (725.0, [volume-related fluxes and all A indices represent surface-relat], false),
  )
  for (yc, txt, bold) in lines {
    if bold {
      draw.content(P(8, yc), anchor: "west", text(size: cap, fill: c-ink)[#text(weight: "bold")[Figure 5.34:] #txt])
    } else {
      draw.content(P(8, yc), anchor: "west", text(size: cap, fill: c-ink, txt))
    }
  }

  // ===================================================================
  // 三、下图：三联通量概念图（y 845–1328）
  // ===================================================================
  // 五个色带（x 区间实测；y 845–1328）
  draw.rect(P(60, 845), P(161, 1328), fill: c-gray, stroke: none)
  draw.rect(P(164, 845), P(196, 1328), fill: c-dgray, stroke: none)
  draw.rect(P(199, 845), P(266, 1328), fill: c-yellow, stroke: none)
  draw.rect(P(269, 845), P(359, 1328), fill: c-red, stroke: none)
  draw.rect(P(362, 845), P(560, 1328), fill: c-green, stroke: none)
  // 色带分界细线与上下左右边界
  let bd = stroke(paint: c-ink, thickness: 0.8pt)
  for xb in (162.5, 197.5, 267.5, 360.5) {
    draw.line(P(xb, 845), P(xb, 1328), stroke: bd)
  }
  draw.line(P(58, 845), P(561, 845), stroke: bd)
  draw.line(P(58, 1328), P(561, 1328), stroke: bd)
  draw.line(P(561, 845), P(561, 1328), stroke: bd)

  // 纵轴（左侧竖线 + 三个向上箭头，箭头位于各面板顶端）
  let axs = stroke(paint: c-ink, thickness: 2.4pt)
  draw.line(P(58, 822), P(58, 1328), stroke: stroke(paint: c-ink, thickness: 1.8pt))
  for (ty, wy) in ((822, 836), (1002, 1014), (1167, 1182)) {
    draw.line(P(58, ty), P(44, wy), stroke: axs)
    draw.line(P(58, ty), P(72, wy), stroke: axs)
  }
  // 三条水平时间轴（带箭头）与 t 标签
  for yy in (973.5, 1144.5, 1272.5) {
    oa(58, yy, 619, yy, 597, yy - 9, 597, yy + 9, axs)
    draw.content(P(604, yy + 22), anchor: "center", text(size: 13pt, style: "italic", fill: c-ink)[t])
  }
  // 纵轴标题（旋转）
  draw.content(P(25, 912), anchor: "center", box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 13pt, fill: c-ink)[Mass Fluxes])))
  draw.content(P(25, 1086), anchor: "center", box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 13pt, fill: c-ink)[Heat Fluxes])))
  draw.content(P(26, 1222), anchor: "center", box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 12.5pt)[$frac(d sigma, d t)$])))
  draw.content(P(40.5, 1273), anchor: "center", text(size: 12pt, fill: c-ink)[0])

  // ---- 面板 1：质量通量 ----
  // 橙色峰（浅灰区，起于轴上 (71,972)，峰在 (110,881)）
  let org = (
    (71, 972), (74, 962), (80, 944), (86, 918), (92, 900), (98, 889), (104, 883),
    (110, 881), (116, 887), (122, 899), (128, 915), (134, 930), (140, 940),
    (146, 948), (152, 954), (158, 959), (164, 963), (168, 965),
  )
  draw.line(..org.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-org, thickness: 2.6pt))
  // 黑色曲线（黄-红-绿区，起于轴上 (199,967)，峰在 (220,889)，平台约 y=946）
  let blk = (
    (199, 967), (201, 951), (205, 930), (209, 911), (214, 895), (219, 889),
    (224, 889), (229, 893), (234, 899), (239, 906), (244, 915), (249, 924),
    (254, 932), (259, 938), (265, 942), (272, 945), (285, 946), (320, 946),
    (360, 946), (400, 946), (440, 946), (480, 946), (520, 946), (562, 947),
  )
  draw.line(..blk.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-ink, thickness: 2.2pt))

  // DSR 反应器（白色胶囊 + 顶部 5 支向下进料箭头 + 左右进出箭头）
  draw.rect(P(309, 894), P(442, 935), radius: 20 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.content(P(376, 915), anchor: "center", text(size: 13pt, fill: c-ink)[DSR])
  let ar = stroke(paint: c-ink, thickness: 1.5pt)
  // 左右水平箭头（均向右）
  sa(267, 914, 305, 914, ar)
  sa(445, 914, 480, 914, ar)
  // 顶部 5 支向下进料箭头（V 形箭头首尾相接成锯齿）
  for xx in (323, 349, 375, 401, 427) {
    draw.line(P(xx, 855), P(xx, 889), stroke: ar)
    draw.line(P(xx, 889), P(xx - 12, 878), stroke: ar)
    draw.line(P(xx, 889), P(xx + 12, 878), stroke: ar)
  }

  // ---- 面板 2：热通量（粗灰线） ----
  let gry = (
    (62, 1064), (87, 1066), (112, 1064), (137, 1065), (162, 1066), (187, 1069),
    (212, 1072), (237, 1076), (262, 1082), (287, 1088), (312, 1096), (337, 1105),
    (362, 1115), (387, 1093), (412, 1070), (437, 1062), (462, 1062), (487, 1062),
    (512, 1062), (537, 1062), (562, 1062),
  )
  draw.line(..gry.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-heat, thickness: 3.2pt))

  // ---- 面板 3：dσ/dt（粗蓝线）与 PFR / CSTR 图标 ----
  let bcl = (
    (62, 1274), (75, 1277), (87, 1280), (112, 1291), (137, 1300), (162, 1306),
    (187, 1309), (212, 1310), (237, 1309), (262, 1305), (287, 1299), (312, 1292),
    (337, 1282), (362, 1268), (387, 1254), (412, 1238), (437, 1233), (462, 1235),
    (487, 1239), (512, 1245), (537, 1253), (562, 1265),
  )
  draw.line(..bcl.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-blue, thickness: 3.0pt))
  // PFR 胶囊（位于零轴上方）
  draw.rect(P(133, 1211), P(267, 1253), radius: 21 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.content(P(200, 1232), anchor: "center", text(size: 13pt, fill: c-ink)[PFR])
  sa(95, 1232, 129, 1232, ar)
  sa(271, 1232, 305, 1232, ar)
  // CSTR：平顶、圆底槽体 + 顶插搅拌轴与弧形桨叶
  draw.line(
    P(445, 1161), P(524, 1161), P(524, 1200), P(520, 1212), P(512, 1222),
    P(500, 1228), P(469, 1228), P(457, 1222), P(449, 1212), P(445, 1200),
    close: true, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt),
  )
  draw.content(P(486, 1213), anchor: "center", text(size: 13pt, fill: c-ink)[CSTR])
  // 搅拌轴与弧形桨叶
  draw.line(P(485, 1152), P(485, 1198), stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.line(
    P(464, 1182), P(464, 1188), P(468, 1193), P(476, 1197), P(485, 1198),
    P(494, 1197), P(502, 1193), P(506, 1188), P(506, 1182),
    stroke: stroke(paint: c-ink, thickness: 1.8pt),
  )
  // 左右进出箭头（均向右）
  sa(412, 1184, 443, 1184, ar)
  sa(526, 1184, 561, 1184, ar)
})