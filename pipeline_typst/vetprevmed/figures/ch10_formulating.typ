// =====================================================================
// 图 ch10_formulating —— 日粮配制六步（金字塔式 6 个编号框 + 底部金色箭头）
// 原图：ch10_formulating.png（900 × 2380 px）
// =====================================================================
#set page(width: 11cm, height: 2380 / 900 * 11cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 900
#let P(x, y) = (x * u, -y * u)

// 配色
#let maroon = rgb("#7a0f22")
#let gold = rgb("#f2b400")
#let gold-dark = rgb("#d59c00")
#let beige = rgb("#fdf1cf")
#let bullet-col = rgb("#7a0f22")

// 每个步骤：编号圈中心 y、标题、要点列表、框顶/框底 y
#let steps = (
  (cy: 198, top: 157, bot: 505, title: "描述动物", items: (
    "物种、品种、年龄和性别",
    "生产性能/增重速度",
    "妊娠/泌乳阶段",
    "运动/活动量",
    "健康状况",
    "环境条件",
  )),
  (cy: 558, top: 517, bot: 865, title: "描述营养需要", items: (
    "总采食量",
    "能量",
    "蛋白质",
    "纤维与非纤维碳水化合物",
    "常量矿物质",
    "维生素",
  )),
  (cy: 918, top: 877, bot: 1057, title: "描述原料", items: (
    "类型、形态",
    "养分含量、质量、成本",
  )),
  (cy: 1110, top: 1069, bot: 1291, title: "描述饲喂系统", items: (
    "混合及混合顺序",
    "饲喂量、输送与加工",
    "监测输送与采食",
  )),
  (cy: 1344, top: 1303, bot: 1567, title: "描述日粮或饲粮", items: (
    "简单计算:皮尔逊方格",
    "简单计算:皮尔逊方格",
    "线性规划(“最低成本”日粮配方)",
    "最终问题:“我真的会把这份日粮喂给所考虑的动物吗?”",
  )),
  (cy: 1620, top: 1579, bot: 1927, title: "描述结果", items: (
    "机体生长与体况",
    "粪便一致性",
    "行为",
    "家庭生活/经济结果",
    "所产食品质量",
    "环境影响",
  )),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(900, 2380), fill: white, stroke: none)

  // 标题
  draw.content(P(450, 72), anchor: "center", text(size: 20pt, weight: "bold", fill: maroon)[日粮配制])

  // 六个步骤框
  for (i, st) in steps.enumerate() {
    // 浅米色框体
    draw.rect(P(150, st.top), P(852, st.bot), fill: beige, stroke: none)
    // 顶部金色横条
    draw.rect(P(147, st.top), P(854, st.top + 20), fill: gold, stroke: none)
    // 左侧编号金圈 + 深红圆底数字
    draw.circle(P(96, st.cy), radius: 38 * u, fill: gold, stroke: none)
    draw.content(P(96, st.cy), anchor: "center", text(size: 14.5pt, weight: "bold", fill: maroon)[#(i + 1)])
    // 标题
    draw.content(P(500, st.top + 46), anchor: "center", text(size: 13.6pt, weight: "bold", fill: maroon)[#st.title])
    // 要点列表
    for (j, item) in st.items.enumerate() {
      let yy = st.top + 96 + j * 40
      draw.circle(P(190, yy - 1), radius: 4.6 * u, fill: bullet-col, stroke: none)
      draw.content(P(212, yy), anchor: "west", text(size: 8.4pt, fill: maroon)[#item])
    }
  }

  // 底部金色向下箭头（宽 V 形）
  draw.line(
    P(117, 1979), P(854, 1979), P(854, 2022), P(500, 2166), P(450, 2122),
    P(400, 2166), P(117, 2022),
    close: true, fill: gold, stroke: none,
  )
})
