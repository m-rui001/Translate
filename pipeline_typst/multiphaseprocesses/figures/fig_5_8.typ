// =====================================================================
// 图 5.8 —— 过程模拟软件 IEDynamic 的方程系统界面截图（CeTZ 手绘）
// 原图：pipeline\_typst/multiphaseprocesses/figures/fig\_5\_8.png（1060×646 px）
//
// 图面结构：
//   * 窗口标题栏（MEDA Creating + 三个圆点按钮）与菜单标签行
//     （模型 / Simulation / 优化 / 工厂设计 / 成本估算 / 杂项 / 其他设置）；
//   * 文件行、Description / 关键字 / 用途、Equation System 行、
//     EQ System 文件行、Generic System（Indexing 实例化系统）、
//     Hierarchy 行（方程 / 功能 / 流程图）；
//   * 左侧树面板：顶部蓝色选中的 moseqs 文件，其下按原图列出
//     进料、泵、换热/压缩、反应器等模型对象（大小字号区分层级）；
//   * 右侧浅蓝边框方程面板：6 行反应速率方程 + 底部反应器焓衡算方程；
//     面板右上角有“EFI 启动”，右下方状态栏有“ITSomr 大小 / Row Height”；
//   * 左下状态栏文字“EDinplay附加连接信息”。
// 所有坐标均沿用原图像素值（左上原点、y 向下），经 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1060 : 646，宽 24 cm
#let u = 24 / 1060
#set page(width: 24cm, height: 646 * u * 1cm, margin: 0pt)
// 界面截图以无衬线字体为主
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink   = rgb("#222222") // 正文文字
#let c-soft  = rgb("#555555") // 次要文字/小字
#let c-blue  = rgb("#4A90D9") // 功能标签蓝底 / 选中行
#let c-lightblue = rgb("#7EC8E3") // 方程面板边框
#let c-line  = rgb("#CCCCCC") // 面板边框与分隔线
#let c-field = rgb("#FFFFFF") // 输入框白底
#let c-win   = rgb("#F5F5F5") // 窗口底色
#let c-bar   = rgb("#E8E8E8") // 标题栏/阴影灰

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 圆角蓝色标签（功能页签）
#let blue-tab(x0, y0, x1, y1, body, size: 6.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 2 * u, fill: c-blue, stroke: none)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 - 0.5), text(size: size, fill: white, body), anchor: "center")
}

// 白底输入框
#let field(x0, y0, x1, y1) = draw.rect(
  P(x0, y0), P(x1, y1), radius: 2 * u, fill: c-field, stroke: stroke(paint: c-line, thickness: 0.8pt),
)

// 左侧文字
#let L(x, y, body, size: 9pt, fill: c-ink, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, body), anchor: "west",
)

// 小型工具栏图标：文件夹 / 放大镜 / 软盘 / 打印机（简化轮廓）
#let icon(kind, x, y) = {
  let s = stroke(paint: c-soft, thickness: 1pt)
  if kind == "folder" {
    draw.line(P(x - 7, y - 5), P(x - 1, y - 5), P(x + 1, y - 3), P(x + 7, y - 3), P(x + 7, y + 5), P(x - 7, y + 5), close: true, stroke: s)
  } else if kind == "search" {
    draw.circle(P(x - 1, y - 1), radius: 4.5 * u, stroke: s)
    draw.line(P(x + 2.5, y + 2.5), P(x + 7, y + 7), stroke: s)
  } else if kind == "save" {
    draw.rect(P(x - 6, y - 6), P(x + 6, y + 6), stroke: s)
    draw.line(P(x - 3, y - 6), P(x - 3, y - 1), P(x + 3, y - 1), P(x + 3, y - 6), stroke: s)
  } else if kind == "print" {
    draw.line(P(x - 5, y - 2), P(x + 5, y - 2), P(x + 6, y + 4), P(x - 6, y + 4), close: true, stroke: s)
    draw.line(P(x - 4, y - 6), P(x + 4, y - 6), P(x + 4, y - 2), stroke: s)
  }
}

// 树面板中的一行：`kind` = "small" | "bold" | "big"
#let tree-row(y, body, kind: "small") = {
  let (size, weight, fill, x) = if kind == "bold" {
    (7.2pt, "bold", rgb("#111111"), 72)
  } else if kind == "big" {
    (8.4pt, "bold", rgb("#111111"), 72)
  } else {
    (5.6pt, "regular", c-soft, 74)
  }
  draw.content(P(x, y), text(size: size, weight: weight, fill: fill, body), anchor: "west")
}

// 方程行（左对齐的数学公式）
#let eq-row(y, body) = draw.content(
  P(404, y),
  text(size: 6.6pt, fill: c-ink, body),
  anchor: "west",
)

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图范围 (0,0)~(1060,646)
  draw.rect(P(0, 0), P(1060, 646), fill: white, stroke: none)

  // ---------------- 窗口阴影与底部衬底 ----------------
  draw.rect(P(38, 565), P(1026, 601), radius: 4 * u, fill: c-bar, stroke: none)
  draw.line(P(60, 599), P(1004, 599), stroke: stroke(paint: rgb("#A8A8A8"), thickness: 2pt))

  // ---------------- 窗口主体 ----------------
  draw.rect(P(33, 23), P(1030, 570), radius: 5 * u, fill: c-win, stroke: stroke(paint: rgb("#BDBDBD"), thickness: 1pt))
  // 标题栏
  draw.rect(P(33, 23), P(1030, 42), radius: 5 * u, fill: rgb("#ECECEC"), stroke: none)
  draw.rect(P(33, 36), P(1030, 42), fill: rgb("#ECECEC"), stroke: none)
  // 三个圆点按钮
  for (dx, col) in ((48, rgb("#E2645C")), (58, rgb("#E8C25A")), (68, rgb("#6CC06A"))) {
    draw.circle(P(dx, 32), radius: 4 * u, fill: col, stroke: none)
  }
  draw.content(P(526, 32), text(size: 6pt, fill: c-soft)[MEDA Creating], anchor: "center")

  // ---------------- 菜单标签行 ----------------
  draw.rect(P(300, 43), P(352, 57), radius: 3 * u, fill: white, stroke: stroke(paint: c-line, thickness: 0.8pt))
  draw.content(P(326, 50), text(size: 9pt, fill: c-ink)[模型], anchor: "center")
  draw.rect(P(355, 43), P(420, 57), radius: 3 * u, fill: c-blue, stroke: none)
  draw.content(P(387.5, 50), text(size: 8pt, fill: white)[Simulation], anchor: "center")
  L(424, 50, [优化])
  L(468, 50, [工厂设计])
  L(546, 50, [成本估算])
  L(620, 50, [杂项])
  L(682, 50, [其他设置])

  // ---------------- 文件行 ----------------
  L(70, 66, [File], size: 7.5pt)
  field(90, 57, 1006, 77)
  L(93, 67, [06\_全系统/ 319188 \[2019.06.12\] 全模型厂模拟.moseva], size: 9.5pt)
  // 右侧工具按钮（白色小按钮 + 图标）
  draw.rect(P(838, 58), P(866, 76), radius: 3 * u, fill: white, stroke: stroke(paint: c-line, thickness: 0.8pt))
  icon("folder", 852, 67)
  icon("save", 888, 67)
  icon("print", 918, 67)
  icon("search", 952, 67)

  // ---------------- Description 行 ----------------
  blue-tab(450, 81, 511, 94, [Description])
  field(515, 80, 1006, 97)
  L(526, 88, [关键字], size: 9pt)
  L(596, 88, [用途], size: 9pt)

  // ---------------- Equation System 行 ----------------
  blue-tab(402, 96, 490, 109, [Equation System])
  field(494, 95, 1006, 111)
  L(503, 103, [Specifications], size: 9pt)
  L(600, 103, [Scaling], size: 9pt)
  L(665, 103, [Evaluation], size: 9pt)

  // ---------------- EQ System 行 ----------------
  L(75, 120, [EQ System], size: 8.5pt)
  field(136, 110, 1006, 129)
  L(146, 120, [111843\_ \[2019.03.25\] Full Model\_Plant.moseqs], size: 9.5pt)
  icon("save", 855, 120)
  icon("print", 890, 120)
  icon("search", 925, 120)
  icon("folder", 958, 120)

  // ---------------- Generic System / Hierarchy ----------------
  blue-tab(419, 166, 496, 180, [Generic System])
  L(503, 173, [Indexing实例化系统], size: 10pt, weight: "bold")
  blue-tab(402, 179, 475, 192, [Hierarchy])
  L(487, 187, [方程], size: 9.5pt)
  L(545, 187, [功能], size: 9.5pt)
  L(610, 187, [流程图], size: 9.5pt)
  L(377, 199, [互联住宅], size: 9.5pt, weight: "bold")

  // ---------------- 左侧树面板 ----------------
  draw.rect(P(67, 200), P(370, 552), radius: 3 * u, fill: white, stroke: stroke(paint: c-line, thickness: 1pt))
  // 顶部蓝色选中行
  draw.rect(P(69, 201), P(367, 214), radius: 2 * u, fill: c-blue, stroke: none)
  draw.content(P(80, 207.5), text(size: 8pt, fill: white)[113843\_ \[2019.03.25\] Full Model\_Plant.moseqs], anchor: "west")

  // 树节点列表（与原图逐行对应；小字为子对象，粗体为模型/模块对象）
  {
    let rows = (
      ("small", [0 - |-| S0823: 2018 01 22 01 Feed Tanks\_Pumps.moseqs]),
      ("bold", [0--15092Z: MB\_进料\_罐1.mosequ]),
      ("small", [1 - |-| S0923: MB\_Feed\_Tank2.mosequ]),
      ("small", [2 - |-| S0923: MB\_Feed\_Tank3.mosequ]),
      ("small", [3 - |-| S4200: MB\_Feed\_mixer.mosequ]),
      ("bold", [4-1-150924: CE\_进料\_泵1 模拟.mosequ]),
      ("bold", [5-i-150925: CE\_进料\_泵2 模拟.mosequ]),
      ("bold", [61i-150926: CE\_进料\_泵3, 模拟.mosequ]),
      ("small", [7 - |-| S0927: HC\_Comp-Mass\_Flow\_Feed1.mosequ]),
      ("small", [8 - |-| S0928: HC\_Comp-Mass\_Flow\_Feed2.mosequ]),
      ("small", [9 - |-| S0929: HC\_Comp-Mass\_Flow\_Feed3.mosequ]),
      ("small", [10 - |-| S0931: HC\_Def\_HU\_Feed\_Tank1.mosequ]),
      ("small", [11 - |-| S0932: HC\_Def\_HU\_Feed\_Tank2.mosequ]),
      ("small", [12 - |-| S0934: HC\_Def\_HU\_Feed\_Tank3.mosequ]),
      ("small", [13 - |-| S4198: SR\_sS.mosequ]),
      ("small", [tt-12176461: 蒸汽密度 mosequ]),
      ("small", [\*f163196363: DIPPR105 液体 密度 mosequ]),
      ("bold", [1-D-196576: 2018 01 22 02 反应器 moseqs]),
      ("bold", [- 0 -ji-195859: (2018.01.09)\_02.1\_气体溶解度.moseqs]),
      ("small", [0 - p-183924: HC\_摩尔分数LH2 polymod mosequ]),
      ("bold", [1-D-183924: HC\_摩尔分数LH2 polymod mosequ]),
      ("big", [h2-D-183944: HC\_浓度\_Co\_溶解.mosequ]),
      ("small", [3 - |-| S3941: MC\_MixtureLiquid\_MC\_... mosequ]),
      ("small", [4 - |-| S1943: HC Moles liquid phase.mosequ]),
      ("bold", [1--195M9: 2018\_01\_09\_02\_反应动力学, mosegs]),
      ("small", [3 - |-| S1945: ... reaction.mosegu]),
      ("bold", [3-11-154282: CE\_气体\_进料\_反应器, mosequ]),
      ("small", [4 - |-| S1946: CE\_Gas\_Inlet\_Reactor.mosequ]),
    )
    for (i, (kind, body)) in rows.enumerate() {
      tree-row(224.5 + i * 11.7, body, kind: kind)
    }
  }
  // 右侧竖向滚动条与底部横向滚动条
  draw.rect(P(360, 218), P(368, 537), radius: 3 * u, fill: rgb("#EDEDED"), stroke: none)
  draw.rect(P(361, 220), P(367, 300), radius: 2 * u, fill: rgb("#9A9A9A"), stroke: none)
  draw.rect(P(72, 540), P(358, 549), radius: 3 * u, fill: rgb("#EDEDED"), stroke: none)
  draw.rect(P(74, 541), P(128, 548), radius: 2 * u, fill: rgb("#8A8A8A"), stroke: none)

  // ---------------- 右侧方程面板 ----------------
  draw.rect(P(376, 201), P(989, 545), radius: 5 * u, fill: white, stroke: stroke(paint: c-lightblue, thickness: 1.5pt))

  // 方程行号 (32)–(38)（原图左侧行号）
  for (i, y) in (246, 292, 338, 386, 432, 478, 521).enumerate() {
    draw.content(P(398, y), text(size: 6.6pt, fill: c-ink)[#("(32)", "(33)", "(34)", "(35)", "(36)", "(37)", "(38)").at(i)], anchor: "east")
  }
  // 第 1 行：r\_a,1 主方程（含三个求和项、括号比值与指数/Logistic 因子）
  eq-row(246, $ r_(a,1) = (1 + K_(r=1,L=1) C_(a=9,1) + K_(r=1,L=2) C_(a=9,2)) = (R_(n=12,a=9) / (A_(n=9) L_(n=9)))^"Ref1" dot (1 + (R_(n=11,a=9) K_(r=1)^(L M)) / (1 + exp(-(K^(L M) - R_(n=11,a=9) / R_(n=10,a=9)) dot P_(r=1)^"eq"))) dot psi_(r=1)^"EFI" $)
  // 第 2 行：Arrhenius 形式项
  eq-row(292, $ r_(a,2) = (R_(n=12,a=9) / (A_(n=9) L_(n=9)))^"Ref2" dot psi_"cat" dot K_(r=2)^("ref") exp(-E_(r=2) / R (1 / T_(r=9) - 1 / T^"ref")) dot C_(a=9,1=2) dot C_(a=9,6) $)
  // 第 3 行
  eq-row(338, $ r_(a,3) = (1 + K_(r=3,L=1) C_(a=9,1) + K_(r=3,L=2) C_(a=9,2) + K_(r=3,L=3) C_(a=9,3)) = (R_(n=12,a=9) / (A_(n=9) L_(n=9)))^"Ref3" dot psi_"cat" K_(r=3)^("ref") exp(-E_(r=3) / R (1 / T_(r=9) - 1 / T^"ref")) $)
  // 第 4 行
  eq-row(386, $ r_(a,4) = (R_(n=12,a=9) / (A_(n=9) L_(n=9)))^"Ref4" dot (1 + (R_(n=11,a=9) K_(r=4)^(L M)) / (1 + exp(-(K^(L M) - R_(n=11,a=9) / R_(n=10,a=9)) dot P_(r=4)^"eq"))) dot psi_"cat" dot K_(r=4)^"ref" exp(-E_(r=4) / R (1 / T_(r=9) - 1 / T^"ref")) dot C_(a=9,1=2) dot C_(a=9,6) $)
  // 第 5 行
  eq-row(432, $ r_(a,5) = (1 + K_(r=5,L=1) C_(a=9,1) + K_(r=5,L=2) C_(a=9,2) + K_(r=5,L=3) C_(a=9,3)) = (R_(n=12,a=9) / (A_(n=9) L_(n=9)))^"Ref5" dot (1 + (R_(n=11,a=9) K_(r=5)^(L M)) / (1 + exp(-(K^(L M) - R_(n=11,a=9) / R_(n=10,a=9)) dot P_(r=5)^"eq"))) $)
  // 第 6 行
  eq-row(478, $ r_(a,6) = (R_(n=12,a=9) / (A_(n=9) L_(n=9)))^"Ref6" dot (1 + (R_(n=11,a=9) K_(r=6)^(L M)) / (1 + exp(-(K^(L M) - R_(n=11,a=9) / R_(n=10,a=9)) dot P_(r=6)^"eq"))) dot psi_"cat" K_(r=6)^"ref" exp(-E_(r=6) / R (1 / T_(r=9) - 1 / T^"ref")) dot C_(a=9,1=2) $)
  // 第 7 行（底部）：反应器焓衡算方程
  eq-row(521, $ (dif "HU"^"Reactor") / (dif t) = F_(0,i) dot F_i - F_(1,i) + F_(2,i) - F_(3,i) - F_"Sample,i"^"Reactor" + M_i dot L_(n=9) dot A_(n=9) dot r_i dot 60 $)

  // 面板右上角按钮文字
  L(922, 170, [EFI 启动], size: 11pt, weight: "bold")

  // ---------------- 底部状态栏 ----------------
  L(73, 559, [EDinplay附加连接信息], size: 9.5pt)
  // 右侧小图标 + ITSomr 大小 / Row Height
  draw.rect(P(808, 555), P(822, 565), radius: 2 * u, fill: white, stroke: stroke(paint: c-soft, thickness: 0.9pt))
  draw.line(P(811, 558), P(819, 558), stroke: stroke(paint: c-soft, thickness: 0.9pt))
  draw.line(P(811, 561), P(819, 561), stroke: stroke(paint: c-soft, thickness: 0.9pt))
  L(827, 560, [ITSomr 大小], size: 6.5pt)
  draw.rect(P(888, 555), P(902, 565), radius: 2 * u, fill: white, stroke: stroke(paint: c-soft, thickness: 0.9pt))
  draw.line(P(891, 558), P(899, 558), stroke: stroke(paint: c-soft, thickness: 0.9pt))
  draw.line(P(891, 561), P(899, 561), stroke: stroke(paint: c-soft, thickness: 0.9pt))
  L(906, 560, [Row Height], size: 6.5pt)
})
