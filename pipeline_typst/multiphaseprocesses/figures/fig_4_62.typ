// =====================================================================
// 图 4.62 —— 从收集可用信息到模型更新与参数估算的建模工作流程图
// （CeTZ 手工重绘：四个灰色步骤框、若干白色子框、三个判断菱形与连接箭头）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_62.png（1062×1116 px）
//
// 坐标沿用原图像素值（左上原点、y 向下），由 P(x, y) 换算到画布坐标。
// 文字按原图（含原书 OCR 排印的专名写法：Stheo、Sreal、Modelo、Popt 等）照录。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1062 : 1116，宽 14 cm
#let W = 1062
#let H = 1116
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 样式
// ---------------------------------------------------------------------
#let c-ink  = rgb("#221F20")
#let c-gray = rgb("#C9CBCD") // 灰色步骤容器（取自原图 #C9CBCD 附近）
#let line-stroke = stroke(paint: c-ink, thickness: 0.95pt)
#let thin-stroke = stroke(paint: c-ink, thickness: 0.8pt)
#let box-radius = 10

// 灰色圆角步骤容器
#let container(x0, y0, x1, y1) = draw.rect(
  P(x0, y0), P(x1, y1), radius: 12 * u, fill: c-gray, stroke: none)

// 白色圆角子框
#let wbox(x0, y0, x1, y1) = draw.rect(
  P(x0, y0), P(x1, y1), radius: box-radius * u, fill: white, stroke: none)

// 多行文字：在中心 (cx, cy) 处按行距 lh 垂直排布
#let lines-at(cx, cy, lh, rows) = {
  let n = rows.len()
  for (i, row) in rows.enumerate() {
    let (body, dx, dy) = if type(row) == array { (row.at(0), row.at(1), row.at(2)) } else { (row, 0, 0) }
    draw.content(P(cx + dx, cy + (i - (n - 1) / 2) * lh + dy), anchor: "center", body)
  }
}

// 判断菱形：顶点上、右、下、左
#let diamond(top, right, bottom, left) = draw.line(
  P(..top), P(..right), P(..bottom), P(..left), close: true, stroke: line-stroke)

// 开放式箭头头部：尖端 (x, y)，方向 (dx, dy)
#let arrow-head(x, y, dx, dy, len: 14) = {
  let ang = calc.atan2(dy, dx)
  for s in (-1, 1) {
    let a = ang + s * 28deg + 180deg
    draw.line(P(x, y), P(x + len * calc.cos(a), y + len * calc.sin(a)), stroke: line-stroke)
  }
}

// 文字样式
#let t-sm(body) = text(size: 7.2pt, fill: c-ink, body)
#let t-md(body) = text(size: 8.2pt, fill: c-ink, body)
#let t-lg(body) = text(size: 9.7pt, fill: c-ink, body)
#let t-title(body) = text(size: 8.2pt, fill: c-ink, body)

#canvas({
  // 白底铺满整页（固定画布边界）
  draw.rect((0cm, 0cm), (14cm, -H * u * 1cm), fill: white, stroke: none)

  // ================= 灰色步骤容器 =================
  container(56, 13, 452, 259)   // 步骤 O
  container(512, 13, 965, 259)  // 第 1 步
  container(72, 530, 451, 906)  // 第 2 步
  container(511, 531, 890, 906) // 第 3 步

  // ================= 白色子框 =================
  // 步骤 O
  wbox(64, 74, 442, 149)
  wbox(63, 157, 259, 208)
  wbox(263, 157, 442, 206)
  // 第 1 步
  wbox(521, 74, 956, 110)
  wbox(522, 120, 730, 170)
  wbox(747, 121, 956, 171)
  wbox(521, 209, 956, 247)
  // 第 2 步
  wbox(82, 572, 441, 619)
  wbox(82, 629, 256, 763)
  wbox(267, 629, 441, 763)
  wbox(82, 804, 441, 838)
  wbox(82, 848, 441, 894)
  // 第 3 步
  wbox(521, 596, 881, 684)
  wbox(521, 704, 711, 775)
  wbox(719, 704, 880, 775)
  wbox(521, 820, 881, 875)

  // ================= 容器标题 =================
  draw.content(P(254, 40), anchor: "center", t-title("步骤 O：收集可用信息"))
  draw.content(P(738, 38), anchor: "center", t-title("第 1 步：动力学信息和参数"))
  draw.content(P(738, 61), anchor: "center", t-title("Modelo 的估算"))
  draw.content(P(262, 546), anchor: "center", t-title("第 2 步：影响力识别"))
  draw.content(P(700, 547), anchor: "center", t-title("第 3 步：模型更新和参数"))
  draw.content(P(700, 570), anchor: "center", t-title("Modelreal 的估算"))

  // ================= 步骤 O 文字 =================
  lines-at(252, 96, 22, (
    t-lg("Stheo系统的动力学信息："),
    t-sm("机理模型，微观动力学"),
    t-md("模型。= f(输入 Io、控制 Uo、参数 P。)"),
  ))
  lines-at(161, 172, 22, (t-sm("物理性质  针对"), t-lg("关注系统 Sreal")))
  lines-at(352, 171, 22, (t-sm("可用参数"), t-lg("Modelo套装")))

  // ================= 第 1 步文字 =================
  draw.content(P(738, 91), anchor: "center", t-lg("为系统 SRE 执行实验"))
  draw.content(P(930, 86), anchor: "center", text(size: 6pt, fill: c-ink, "al"))
  lines-at(626, 143, 22, (t-sm("输入变化"), t-md("Modelo 的第 I 组")))
  lines-at(851, 144, 22, (t-sm("控制变量"), t-md("Modelo 的 u 集")))
  draw.content(P(738, 227), anchor: "center", t-lg("执行参数估计并得到 Popt"))

  // ================= 其他建模位（左侧圆角框） =================
  draw.rect(P(12, 292), P(153, 356), radius: 10 * u, fill: white, stroke: line-stroke)
  draw.content(P(82, 314), anchor: "center", t-md("其他建模"))
  draw.content(P(82, 337), anchor: "center", t-md("位"))

  // ================= 三个判断菱形 =================
  // D1：其它模型（分析方法）可用？
  diamond((263, 314), (402, 384), (263, 454), (124, 384))
  // D2：模型描述 Sreal 中的动力学关于 Io、Uo？
  diamond((701, 314), (843, 384), (701, 454), (559, 384))
  // D3：Model_real 描述动力学在 Sreal，关于 I_real、u_real？
  diamond((705, 941), (853, 1021), (705, 1102), (557, 1021))
  // “已完成”圆角框
  draw.rect(P(908, 999), P(1048, 1064), radius: 10 * u, fill: white, stroke: line-stroke)

  // 菱形内文字
  lines-at(263, 398, 23, (t-sm("- 其它模型(分析方法)"), t-lg("可用")))
  lines-at(701, 393, 21, (t-sm("模型  描述"), t-md("Sreal 中的动力学"), t-md("关于Io、Uo?")))
  lines-at(705, 1021, 22, (
    text(size: 8.0pt, fill: c-ink, style: "italic", "Modelreal"),
    t-md("描述动力学"),
    t-md("在Sreal，关于"),
    t-sm(text(style: "italic", "Ireal，ureal") + " ?"),
  ))
  draw.content(P(978, 1021), anchor: "center", t-md("已完成"))

  // ================= 步骤 O 与第 1 步之间的箭头 =================
  draw.line(P(452, 148), P(512, 148), stroke: line-stroke)
  arrow-head(512, 148, 1, 0)

  // ================= 第 1 步内部箭头 =================
  draw.line(P(740, 171), P(740, 209), stroke: line-stroke)
  arrow-head(740, 209, 0, 1)

  // ================= 流程连接线与箭头 =================
  // D1 上 → 步骤 O 底（是）
  draw.line(P(263, 314), P(263, 259), stroke: line-stroke)
  arrow-head(263, 259, 0, -1)
  draw.content(P(282, 303), anchor: "center", t-md("是"))
  // D1 左 → 其他建模位 底（No）
  draw.line(P(124, 384), P(82, 384), P(82, 356), stroke: line-stroke)
  arrow-head(82, 356, 0, -1)
  draw.content(P(122, 375), anchor: "center", t-md("No"))
  // 第 1 步底 → D2 顶
  draw.line(P(704, 259), P(704, 314), stroke: line-stroke)
  arrow-head(704, 314, 0, 1)
  // D2 左 → D1 右（No）
  draw.line(P(559, 384), P(402, 384), stroke: line-stroke)
  arrow-head(402, 384, -1, 0)
  draw.content(P(552, 372), anchor: "center", t-md("No"))
  // D2 底 → 左行 → 下折 → 第 2 步顶（是）
  draw.line(P(701, 454), P(701, 478), P(263, 478), P(263, 530), stroke: line-stroke)
  arrow-head(263, 530, 0, 1)
  draw.content(P(708, 484), anchor: "center", t-md("是"))
  // 第 2 步 → 第 3 步
  draw.line(P(451, 720), P(511, 720), stroke: line-stroke)
  arrow-head(511, 720, 1, 0)
  // 第 3 步底 → D3 顶
  draw.line(P(705, 906), P(705, 941), stroke: line-stroke)
  arrow-head(705, 941, 0, 1)
  // D3 左 → 左行 → 上折 → 第 2 步底（No）
  draw.line(P(557, 1021), P(263, 1021), P(263, 906), stroke: line-stroke)
  arrow-head(263, 906, 0, -1)
  draw.content(P(552, 1008), anchor: "center", t-md("No"))
  // D3 右 → 已完成
  draw.line(P(853, 1021), P(908, 1021), stroke: line-stroke)
  arrow-head(908, 1021, 1, 0)
  draw.content(P(870, 1006), anchor: "center", t-md("是"))

  // ================= 第 2 步文字 =================
  lines-at(262, 596, 20, (t-md("筛查系统Sreal，以获取更多信息"), t-md("对反应动力学的影响")))
  lines-at(160, 696, 22, (
    t-md("催化系统"),
    t-sm("配体类型"),
    t-sm("配体与金属"),
    t-sm("比率"),
    t-sm("▪催化剂"),
    t-md("预平衡"),
  ))
  lines-at(354, 696, 22, (
    t-md("质量传递"),
    t-sm("搅拌转速"),
    t-sm("乳化剂"),
    t-sm("▪ 食物构成"),
    t-sm("系统"),
  ))
  draw.content(P(250, 821), anchor: "center", t-md("已更新输入/控制集 Irs"))
  draw.content(P(412, 818), anchor: "center", t-sm(text(style: "italic", "al, ureal")))
  lines-at(262, 871, 20, (t-md("相关因素的实验定量"), t-md("新影响者")))
  // 第 2 步内部箭头
  draw.line(P(190, 763), P(190, 804), stroke: line-stroke)
  arrow-head(190, 804, 0, 1)

  // ================= 第 3 步文字 =================
  lines-at(700, 632, 22, (
    t-md("调整模型以计入"),
    t-sm("以获得额外影响"),
    text(size: 8.6pt, fill: c-ink, style: "italic", "Model" + box(baseline: -2pt)[real] + " = f(I" + box(baseline: -2pt)[real] + ", u" + box(baseline: -2pt)[real] + ", P" + box(baseline: -2pt)[real] + ")"),
  ))
  lines-at(616, 741, 21, (t-md("代数数学"), t-sm("表达方式"), t-md("到 kineticdata")))
  lines-at(800, 741, 21, (t-md("集成"), t-sm("已更新的套餐"), t-sm(text(style: "italic", "Ireal，ureal"))))
  lines-at(700, 848, 22, (t-md("执行参数估计"), t-md("并获取 Pc非常")))
  // 第 3 步内部箭头
  draw.line(P(715, 775), P(715, 820), stroke: line-stroke)
  arrow-head(715, 820, 0, 1)
})
