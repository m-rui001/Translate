// =====================================================================
// 图 4.72 —— 多相催化反应装置工艺流程图（P&ID，CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_72.png（1061×1194 px）
//
// 布局（与原图一致）：
//   * 外边框分栏：顶部/底部区号 3 | 2 | 1，左右两侧行号 D/C/B/A；
//   * 上部三个分区标题框：Feed Section、高压段、产品版块；
//   * 左上进料段：高压气瓶 CO、H2、CO&H2 及阀门、流量/压力控制仪表
//     （FFC 11、FI 12、PC），汇入 FI 01 / PIC 06 后进入反应器 C01；
//   * 中部反应器 C01（带搅拌桨与夹套）、控温回路 W01/W02（TIRC 01）、
//     上部 SIRC 02 搅拌电机，压力 150 barg / 100 barg；
//   * 左中下进料罐 B01（烯烃）、B02（催化剂溶胶）、B03（表面活性剂）
//     及进料泵 P01/P02/P03，液位/组分仪表 LIA01、II09、LIA03、SIRC 01；
//   * 右侧产品段：沉淀器 X01（带液面计）、油相缓冲罐 X04、产品罐 B04、
//     排气口 Exhaust，取样阀 VS1~VS4，分析仪表 QI01~03、PI 18/PI 19；
//   * 循环泵 P05/P07/P06 及流量控制 FIC 08/FIC 05/FIC 09；
//   * 底部为原图内嵌的设备代号说明表（中文逐行照录）。
//
// 约定：坐标沿用原图像素值（y 向下），由 P(x, y) 换算为画布 cm 坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1061 : 1194，宽 24 cm
#let u = 24 / 1061
#set page(width: 24cm, height: 1194 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, fill: rgb("#1a1a1a"), lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 线型
// ---------------------------------------------------------------------
#let c-ink = rgb("#1a1a1a")
#let ln  = (paint: c-ink, thickness: 1.0pt, cap: "butt", join: "round")
#let ln2 = (paint: c-ink, thickness: 1.6pt, cap: "butt", join: "round")
#let ln3 = (paint: c-ink, thickness: 2.4pt, cap: "butt", join: "round")

// 细长圆角仪表框（原图仪表位号框为小圆角矩形 + 内嵌文字）
#let inst(cx, cy, w, h, lines) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: white, stroke: ln, radius: 3 * u)
  if lines.len() == 1 {
    draw.content(P(cx, cy), text(size: 9.5pt, lines.at(0)), anchor: "center")
  } else {
    draw.content(P(cx, cy - 7), text(size: 9.5pt, lines.at(0)), anchor: "center")
    draw.content(P(cx, cy + 6), text(size: 9.5pt, lines.at(1)), anchor: "center")
  }
}

// 圆形仪表/电机符号（圆内写位号）
#let circ-inst(cx, cy, r: 13, body) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: ln)
  draw.content(P(cx, cy), text(size: 9pt, body), anchor: "center")
}

// 阀门（对顶双三角，默认实心；fill: white 时为白色空心阀）
#let valve(cx, cy, w: 11, h: 6, vertical: false, fill: c-ink) = {
  if vertical {
    // 竖直管线：上下两个三角形在圆心处对顶，形成蝴蝶结
    draw.line(P(cx - w, cy - h), P(cx, cy), P(cx + w, cy - h), close: true, fill: fill, stroke: ln)
    draw.line(P(cx - w, cy + h), P(cx, cy), P(cx + w, cy + h), close: true, fill: fill, stroke: ln)
  } else {
    draw.line(P(cx - w, cy - h), P(cx + w, cy - h), P(cx, cy), close: true, fill: fill, stroke: ln)
    draw.line(P(cx - w, cy + h), P(cx + w, cy + h), P(cx, cy), close: true, fill: fill, stroke: ln)
  }
}

// 压力控制仪表：横向椭圆 + 中部横线 + 上方 PC 字样（原图 PC 为椭圆框，非正圆）
#let pc-oval(cx, cy) = {
  let pts = ()
  for i in range(0, 28) {
    let th = i * (360deg / 28)
    pts.push(P(cx + 18 * calc.cos(th), cy + 12 * calc.sin(th)))
  }
  draw.line(..pts, close: true, fill: white, stroke: ln)
  draw.line(P(cx - 15, cy + 4), P(cx + 15, cy + 4), stroke: ln)
  draw.content(P(cx, cy - 4), text(size: 8.5pt)[PC], anchor: "center")
}

// 虚线信号线（原图仪表/执行机构之间的点线）
#let dot-line(pts) = draw.line(..pts.map(p => P(..p)), stroke: (paint: c-ink, thickness: 0.6pt, dash: "dotted"))

// 卧式/立式圆筒容器：`top`、`bot` 为上下椭圆封头圆心 y；`cyl` 标志是否带椭圆顶
#let tank(cx, top-y, bot-y, w) = {
  let rx = w / 2
  let ry = 10
  // 左右壁
  draw.line(P(cx - rx, top-y), P(cx - rx, bot-y), stroke: ln2)
  draw.line(P(cx + rx, top-y), P(cx + rx, bot-y), stroke: ln2)
  // 顶/底封头（半椭圆弧：顶封头自右端经顶到左端，底封头自左端经底到右端）
  draw.arc(P(cx + rx, top-y), start: 0deg, stop: 180deg, radius: (rx * u, ry * u), stroke: ln2)
  draw.arc(P(cx - rx, bot-y), start: 180deg, stop: 360deg, radius: (rx * u, ry * u), stroke: ln2)
}

// 泵：圆 + 圆内指向叶轮的三角形，旁注位号
#let pump(cx, cy, label, r: 15, ly: 29) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: ln2)
  // 叶轮/流向三角：尖端指向出口（右侧）
  draw.line(P(cx + 11, cy), P(cx + 2, cy - 8), P(cx + 2, cy + 8), close: true, fill: c-ink, stroke: none)
  draw.content(P(cx - 4, cy + ly), text(size: 9.5pt, label), anchor: "center")
}

// 带箭头的直角管线（`pts` 折线，末端开口箭头）
#let pipe(pts, stroke: ln, tip: none, dir: (0, 0)) = {
  draw.line(..pts.map(p => P(..p)), stroke: stroke)
  if tip != none {
    let (x, y) = tip
    let (dx, dy) = dir
    // 45° 开口箭头
    let arm = 8
    let nx = -dy
    let ny = dx
    draw.line(P(x - dx * arm + nx * arm, y - dy * arm + ny * arm), P(x, y),
      P(x - dx * arm - nx * arm, y - dy * arm - ny * arm), stroke: stroke)
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满原图范围并固定画布边界
  draw.rect(P(0, 0), P(1061, 1194), fill: white, stroke: none)

  // ------------------------------------------------------------------
  // 一、外边框与分栏（区号 3|2|1，行号 D/C/B/A）
  // ------------------------------------------------------------------
  let fx0 = 10
  let fx1 = 1046
  let fy0 = 14
  let fy1 = 978
  draw.line(P(fx0, fy0), P(fx1, fy0), P(fx1, fy1), P(fx0, fy1), close: true, stroke: ln)
  // 顶部/底部区号带
  draw.line(P(fx0, 42), P(fx1, 42), stroke: ln)
  draw.line(P(fx0, 946), P(fx1, 946), stroke: ln)
  // 区号带内的分隔竖线
  for x in (373, 700) {
    draw.line(P(x, fy0), P(x, 42), stroke: ln)
  }
  for x in (373, 700) {
    draw.line(P(x, 946), P(x, fy1), stroke: ln)
  }
  // 顶部区号（自左向右 3、2、1）
  draw.content(P(190, 28), text(size: 12pt)[3], anchor: "center")
  draw.content(P(535, 28), text(size: 12pt)[2], anchor: "center")
  draw.content(P(873, 28), text(size: 12pt)[1], anchor: "center")
  // 底部区号
  draw.content(P(190, 962), text(size: 12pt)[3], anchor: "center")
  draw.content(P(535, 962), text(size: 12pt)[2], anchor: "center")
  draw.content(P(873, 962), text(size: 12pt)[1], anchor: "center")
  // 两侧行号带（左 x 10..36，右 x 1020..1046）
  draw.line(P(36, fy0), P(36, fy1), stroke: ln)
  draw.line(P(1020, fy0), P(1020, fy1), stroke: ln)
  for y in (280, 520, 730, 915) {
    draw.line(P(fx0, y), P(36, y), stroke: ln)
    draw.line(P(1020, y), P(fx1, y), stroke: ln)
  }
  for (y, lab) in ((150, "D"), (400, "C"), (625, "B"), (820, "A")) {
    draw.content(P(23, y), text(size: 12pt, lab), anchor: "center")
    draw.content(P(1033, y), text(size: 12pt, lab), anchor: "center")
  }

  // ------------------------------------------------------------------
  // 二、三个分区标题框
  // ------------------------------------------------------------------
  for (x0, x1, t) in ((123, 308, "进料段"), (474, 694, "高压段"), (816, 1004, "产品版块")) {
    draw.rect(P(x0, 55), P(x1, 82), fill: white, stroke: ln, radius: 8 * u)
    draw.content(P((x0 + x1) / 2, 68.5), text(size: 12pt)[#t], anchor: "center")
  }

  // ------------------------------------------------------------------
  // 三、Feed Section：气瓶、阀门、流量/压力仪表
  // ------------------------------------------------------------------
  // 三只气瓶（CO、H₂、CO & H₂）；下标 2 与原图一致
  let feed-x = (80, 198, 312)
  for (i, cx) in feed-x.enumerate() {
    draw.rect(P(cx - 12, 366), P(cx + 12, 322), fill: white, stroke: ln2, radius: 6 * u)
    draw.rect(P(cx - 6, 322), P(cx + 6, 296), fill: white, stroke: ln2)
    if i == 0 {
      draw.content(P(cx, 344), text(size: 9.5pt)[CO], anchor: "center")
    } else if i == 1 {
      draw.content(P(cx, 344), text(size: 9.5pt)[H#sub[2]], anchor: "center")
    } else {
      // 原图第三瓶分三行竖排：CO / & / H₂
      draw.content(P(cx, 332), text(size: 9.5pt)[CO], anchor: "center")
      draw.content(P(cx, 345), text(size: 9.5pt)[&], anchor: "center")
      draw.content(P(cx, 357), text(size: 9.5pt)[H#sub[2]], anchor: "center")
    }
  }
  // 每路自下而上：白阀 → 黑阀(方形执行器) → 白阀 → 黑阀(圆形执行器) → 顶部汇管
  for (i, cx) in feed-x.enumerate() {
    draw.line(P(cx, 296), P(cx, 264), stroke: ln)
    valve(cx, 258, w: 8, h: 6, vertical: true, fill: white)
    draw.line(P(cx, 252), P(cx, 234), stroke: ln)
    valve(cx, 228, w: 8, h: 6, vertical: true)
    draw.rect(P(cx + 10, 224), P(cx + 18, 232), fill: white, stroke: ln)
    draw.line(P(cx, 222), P(cx, 203), stroke: ln)
    valve(cx, 197, w: 8, h: 6, vertical: true, fill: white)
    draw.line(P(cx, 191), P(cx, 142), stroke: ln)
    valve(cx, 136, w: 8, h: 6, vertical: true)
    draw.circle(P(cx + 13, 136), radius: 4 * u, fill: white, stroke: ln)
    draw.line(P(cx, 126), P(cx, 96), stroke: ln)
    // 两枚 PC 椭圆仪表（上、下各一），以及连到对应阀门的虚线信号
    let pcx = cx + 32
    pc-oval(pcx, 187)
    pc-oval(pcx + 5, 233)
    dot-line(((pcx - 18, 187), (cx + 9, 187), (cx + 9, 197)))
    dot-line(((pcx - 13, 233), (cx + 9, 233), (cx + 9, 258)))
  }
  // 顶部三路汇管（横线）与向下的竖管
  draw.line(P(80, 96), P(360, 96), stroke: ln)
  draw.line(P(360, 96), P(360, 330), stroke: ln)
  // 第二路圆形执行器 → FI 01 的点线信号（原图横跨进料段上方至仪表）
  dot-line(((211, 136), (383, 136), (383, 343), (379, 343)))
  // FFC 11 / FI 12 仪表框与虚线信号线
  inst(120, 163, 42, 22, ([FFC], [11]))
  inst(167, 160, 38, 24, ([FI], [12]))
  // 进料段右侧：FI 01 / PIC 06 与进入反应器的管线
  inst(395, 343, 32, 24, ([FI], [01]))
  inst(466, 360, 44, 24, ([PIC], [06]))
  draw.line(P(360, 330), P(360, 343), P(379, 343), stroke: ln)
  draw.line(P(411, 343), P(432, 343), P(432, 360), P(444, 360), stroke: ln)
  valve(495, 343, w: 10, h: 5)
  draw.line(P(511, 343), P(560, 343), stroke: ln)

  // ------------------------------------------------------------------
  // 四、反应器 C01、搅拌电机、控温回路
  // ------------------------------------------------------------------
  // 反应器主体（带椭圆顶/底封头与夹套）
  // 夹套外壁（左右 + 底部弧线）
  draw.line(P(496, 345), P(496, 440), stroke: ln)
  draw.line(P(640, 345), P(640, 440), stroke: ln)
  draw.arc(P(496, 440), start: 180deg, stop: 360deg, radius: (72 * u, 18 * u), stroke: ln)
  tank(568, 335, 448, 130)
  draw.content(P(568, 434), text(size: 10pt)[C01], anchor: "center")
  // 顶部搅拌电机：M 圆圈 + 电机方箱 + 搅拌轴与锚式桨叶
  draw.rect(P(540, 258), P(574, 290), fill: white, stroke: ln2)
  circ-inst(512, 274, r: 11, [M])
  draw.line(P(523, 274), P(540, 274), stroke: ln2)
  draw.line(P(557, 290), P(557, 390), stroke: ln)
  draw.line(P(522, 390), P(592, 390), stroke: ln)
  draw.line(P(522, 390), P(522, 412), stroke: ln)
  draw.line(P(592, 390), P(592, 412), stroke: ln)
  draw.arc(P(557, 412), start: 180deg, stop: 360deg, radius: (35 * u, 10 * u), stroke: ln)
  // 压力标注与安全阀
  draw.content(P(527, 305), text(size: 10pt)[150 barg], anchor: "center")
  draw.line(P(536, 335), P(536, 318), stroke: ln)
  valve(536, 314, w: 6, h: 5, vertical: true)
  draw.content(P(607, 298), text(size: 10pt)[100 barg], anchor: "center")
  draw.line(P(600, 335), P(600, 315), stroke: ln)
  valve(600, 312, w: 7, h: 5, vertical: true)
  // SIRC 02 搅拌控制（紧贴 M 圆圈左侧）
  inst(481, 274, 42, 24, ([SIRC], [02]))
  draw.line(P(502, 274), P(501, 274), stroke: ln)
  // QI 01（气相色谱采样）
  inst(667, 374, 42, 24, ([QI], [01]))
  draw.line(P(633, 374), P(646, 374), stroke: ln)
  // W01 / W02 控温换热器（圆圈内锯齿线）
  circ-inst(732, 438, r: 22, [])
  draw.line(P(720, 430), P(726, 448), P(732, 430), P(738, 448), P(744, 430), stroke: ln)
  draw.content(P(760, 438), text(size: 10pt)[W01], anchor: "west")
  draw.line(P(633, 405), P(710, 405), P(710, 438), P(710, 438), stroke: ln)
  draw.line(P(754, 438), P(770, 438), P(770, 470), P(568, 470), stroke: ln)
  circ-inst(720, 493, r: 18, [])
  draw.line(P(711, 487), P(716, 500), P(720, 487), P(725, 500), P(729, 487), stroke: ln)
  draw.content(P(744, 493), text(size: 10pt)[W02], anchor: "west")
  draw.line(P(738, 493), P(770, 493), stroke: ln)
  // TIRC 01 / TI 17 / TIRC 02 / PI 18 / QI 03
  inst(666, 436, 42, 24, ([TIRC], [01]))
  draw.line(P(633, 436), P(645, 436), stroke: ln)
  inst(623, 531, 36, 24, ([TI], [17]))
  inst(684, 526, 44, 24, ([TIRC], [02]))
  inst(744, 528, 30, 24, ([PI], [18]))
  inst(824, 530, 34, 24, ([QI], [03]))
  // 反应器底部取样阀 VS1
  draw.line(P(600, 452), P(600, 620), stroke: ln)
  valve(600, 610, w: 7, h: 5, vertical: true)
  draw.content(P(600, 650), text(size: 9.5pt)[VS1], anchor: "center")

  // ------------------------------------------------------------------
  // 五、左侧进料罐 B01/B02/B03、仪表与进料泵 P01/P02/P03
  // ------------------------------------------------------------------
  // 物料名称箭头（烯烃、催化剂、表面活性剂）
  for (y, lab) in ((433, "烯烃"), (590, "催化剂"), (760, "表面活性剂")) {
    draw.line(P(38, y - 12), P(38, y + 12), P(120, y), close: true, fill: white, stroke: ln)
    draw.content(P(80, y), text(size: 10pt)[#lab], anchor: "center")
    draw.line(P(120, y), P(160, y), stroke: ln)
    valve(168, y, w: 12, h: 7)
    draw.line(P(180, y), P(196, y), stroke: ln)
  }
  // 三个进料罐（立式圆筒，带椭圆封头）
  for (cy0, cy1, lab) in ((438, 545, "B01"), (600, 698, "B02"), (768, 878, "B03")) {
    tank(230, cy0, cy1, 52)
    draw.content(P(222, cy1 - 18), text(size: 10pt, lab), anchor: "center")
  }
  // 液位/组分仪表
  inst(160, 497, 38, 26, ([LIA-], [01]))
  inst(160, 655, 38, 26, ([LIA-], [01]))
  inst(158, 794, 34, 24, ([II], [09]))
  inst(160, 836, 40, 26, ([LIA-], [03]))
  // B03 上方的 SIRC 01 与 M 圆圈；M 下方的搅拌轴与桨叶通入 B03（原图可见）
  inst(256, 744, 40, 24, ([SIRC], [01]))
  circ-inst(216, 740, r: 11, [M])
  draw.line(P(227, 740), P(238, 740), stroke: ln)
  draw.line(P(216, 751), P(216, 838), stroke: ln)
  // 原图 B03 内部为横向对顶双三角搅拌桨（非菱形）
  draw.line(P(200, 834), P(200, 842), P(216, 838), close: true, fill: white, stroke: ln)
  draw.line(P(232, 834), P(232, 842), P(216, 838), close: true, fill: white, stroke: ln)
  dot-line(((287, 758), (287, 850)))
  // 进料泵 P01/P02/P03 及相连管线
  draw.line(P(230, 545), P(230, 558), P(278, 558), stroke: ln) // B01 → P01
  draw.line(P(230, 698), P(230, 707), P(278, 707), stroke: ln) // B02 → P02
  draw.line(P(230, 878), P(230, 868), P(278, 868), stroke: ln) // B03 → P03
  pump(293, 558, [P01], ly: -16)
  pump(293, 707, [P02], ly: -16)
  pump(293, 868, [P03])
  // 泵出口汇管与 FIC 仪表
  draw.line(P(308, 558), P(360, 558), P(360, 780), stroke: ln)
  draw.line(P(308, 707), P(360, 707), stroke: ln)
  draw.line(P(308, 868), P(360, 868), P(360, 868), stroke: ln)
  inst(403, 634, 42, 26, ([FIC], [02]))
  inst(407, 678, 42, 26, ([FIC], [03]))
  inst(407, 723, 42, 26, ([FIC], [04]))
  // 三路出口向右汇入反应器底部
  draw.line(P(360, 558), P(490, 558), P(490, 470), stroke: ln)
  draw.line(P(360, 707), P(480, 707), P(480, 470), stroke: ln)
  draw.line(P(360, 868), P(470, 868), P(470, 470), stroke: ln)

  // ------------------------------------------------------------------
  // 六、右侧产品段：X01、X04、B04、Exhaust、取样阀与循环泵
  // ------------------------------------------------------------------
  // X01 沉淀器（卧式圆筒 + 内部圆形液面计）
  draw.rect(P(648, 552), P(772, 607), fill: white, stroke: ln2, radius: 12 * u)
  draw.circle(P(712, 580), radius: 11 * u, fill: white, stroke: ln)
  draw.content(P(678, 580), text(size: 10pt)[X01], anchor: "center")
  inst(615, 619, 36, 26, ([QI], [02]))
  // 与反应器、W02、X04 的连线
  draw.line(P(633, 470), P(633, 552), stroke: ln)
  draw.line(P(720, 511), P(720, 552), stroke: ln)
  draw.line(P(772, 580), P(832, 580), stroke: ln)
  // X04 油相缓冲罐（立式小圆筒）
  tank(843, 556, 646, 22)
  draw.content(P(843, 600), text(size: 10pt)[X04], anchor: "center")
  // 取样阀 VS2/VS3/VS4
  for (x, lab) in ((740, "VS2"), (786, "VS3"), (831, "VS4")) {
    draw.line(P(x, 607), P(x, 745), stroke: ln)
    valve(x, 735, w: 7, h: 5, vertical: true)
    draw.content(P(x, 758), text(size: 9.5pt, lab), anchor: "center")
  }
  draw.line(P(740, 607), P(740, 607), stroke: ln)
  // B04 产品罐与 Exhaust
  tank(982, 672, 762, 46)
  draw.content(P(982, 742), text(size: 10pt)[B04], anchor: "center")
  // B04 内液面计小圆
  draw.circle(P(982, 690), radius: 8 * u, fill: white, stroke: ln)
  draw.line(P(982, 672), P(982, 232), stroke: ln)
  draw.line(P(982, 232), P(972, 216), P(972, 232), close: true, fill: white, stroke: ln)
  draw.content(P(972, 200), rotate(-90deg, reflow: true, text(size: 10pt)[排气]), anchor: "center")
  inst(931, 556, 38, 26, ([PI], [19]))
  // B04 顶部支路 → 取样阀 → PI 19
  draw.line(P(982, 648), P(940, 648), P(940, 569), stroke: ln)
  valve(952, 648, w: 10, h: 6)
  // 循环泵 P05/P07/P06 与 FIC 08/05/09、FI 06
  draw.line(P(712, 607), P(712, 760), stroke: ln)
  draw.line(P(860, 646), P(860, 930), stroke: ln)
  pump(713, 803, [P05], ly: -18)
  pump(713, 855, [P07], ly: -16)
  pump(713, 925, [P06], ly: -16)
  inst(650, 783, 38, 26, ([FIC], [08]))
  inst(650, 843, 38, 26, ([FIC], [05]))
  inst(650, 899, 38, 26, ([FIC], [09]))
  inst(488, 832, 38, 26, ([FI], [06]))
  // 循环泵进出口管线与阀门
  draw.line(P(698, 803), P(600, 803), P(600, 690), stroke: ln)
  draw.line(P(728, 803), P(760, 803), P(760, 930), stroke: ln)
  draw.line(P(698, 855), P(640, 855), P(640, 690), stroke: ln)
  draw.line(P(728, 855), P(760, 855), stroke: ln)
  draw.line(P(698, 925), P(600, 925), P(600, 913), stroke: ln)
  draw.line(P(728, 925), P(860, 925), stroke: ln)
  valve(745, 803, w: 9, h: 6)
  valve(745, 855, w: 9, h: 6)
  valve(745, 925, w: 9, h: 6)
  // 底部汇管与取样支路
  draw.line(P(520, 520), P(520, 870), stroke: ln)
  draw.line(P(520, 870), P(470, 870), stroke: ln)
  draw.line(P(602, 690), P(602, 913), stroke: ln)

  // ------------------------------------------------------------------
  // 七、底部设备代号说明表（中文，原图逐行照录）
  // ------------------------------------------------------------------
  let y0 = 1010
  let dy = 25
  let rows = (
    ("B01", "进料罐：烯烃", "P05/07/06循环泵"),
    ("B02", "进料罐：催化剂溶胶", "Q101", "水/混合物/油"),
    ("B03", "进料罐：表面活性剂", "QI01", "微型气相色谱采样"),
    ("B04", "产品罐", "VS1/2/3/4取样阀"),
    ("C01", "反应器", "W01/02", "控温仪"),
    ("P01/02/03", "进料泵", "X01", "带液面计的沉淀器"),
    ("", "", "X04", "油相缓冲罐"),
  )
  for (i, r) in rows.enumerate() {
    let y = y0 + i * dy
    draw.content(P(43, y), text(size: 11.5pt, r.at(0)), anchor: "west")
    if r.at(1) != "" {
      draw.content(P(112, y), text(size: 11.5pt, r.at(1)), anchor: "west")
    }
    if r.len() == 3 {
      draw.content(P(352, y), text(size: 11.5pt, r.at(2)), anchor: "west")
    } else if r.len() == 4 {
      draw.content(P(352, y), text(size: 11.5pt, r.at(2)), anchor: "west")
      // 右列说明文字原图位于 x≈435，避免与较长的位号（如 W01/02）相碰
      draw.content(P(432, y), text(size: 11.5pt, r.at(3)), anchor: "west")
    }
  }
})
