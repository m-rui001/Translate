// 图 17.2  Nature Research 报告摘要清单（Reporting Summary Checklist）
#set page(width: 13cm, height: 17.49cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let PXW = 1397
#let PXH = 1880
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let c-red = rgb(200, 34, 38)
#let c-blue = rgb(20, 100, 190)
#let c-gray = rgb(110, 110, 110)
#let c-tint = rgb(228, 235, 247)

// 正文行
#let L(x, y, s, sz: 23, fill: black, bold: false, italic: false) = {
  draw.content(P(x, y), anchor: "north-west",
    text(size: fs(sz), fill: fill, weight: if bold { "bold" } else { "regular" }, style: if italic { "italic" } else { "normal" })[#s])
}
// 节标题 + 红色横线
#let section(y, title) = {
  draw.content(P(45, y - 10), anchor: "north-west", text(size: fs(34), fill: c-red, weight: "regular")[#title])
  draw.line(P(45, y + 38), P(1250, y + 38), stroke: (paint: c-red, thickness: 1.3pt))
}
// 复选方框
#let cb(x, y) = {
  draw.rect(P(x, y), P(x + 18, y + 18), fill: rgb(245, 245, 245), stroke: (paint: rgb(120, 120, 120), thickness: 1.5pt))
}
// 灰色提示文本框
#let hint(x0, y0, x1, y1, s, sz: 22) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: c-tint, stroke: none)
  draw.content(P(x0 + 10, (y0 + y1) / 2), anchor: "west",
    text(size: fs(sz), fill: rgb(150, 150, 150), style: "italic")[#s])
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 右侧红色边栏与竖排文字
  rect(P(1310, 0), P(1397, 1880), fill: c-red, stroke: none)
  content(P(1352, 260), angle: 90deg, text(size: fs(26), fill: white, weight: "bold")[nature research｜报告摘要])
  content(P(1352, 1560), angle: 90deg, text(size: fs(24), fill: white)[2017 年 10 月])
  content(P(1360, 1840), text(size: fs(26), fill: white)[1])

  // 刊头
  content(P(45, 76), anchor: "north-west", text(size: fs(76), fill: c-red, font: ("Georgia", "Times New Roman"))[nature])
  content(P(292, 74), anchor: "north-west", text(size: fs(72), fill: black, font: ("Georgia", "Times New Roman"))[research])
  L(700, 118, "通讯作者：", sz: 22)
  hint(870, 90, 1248, 142, "双盲评审：此处填 DBPR 与稿件号，不填姓名", sz: 20)
  L(700, 180, "作者最后更新：", sz: 22)
  hint(970, 162, 1248, 202, "YYYY-MM-DD", sz: 21)

  // 标题
  content(P(45, 208), anchor: "north-west", text(size: fs(44), fill: c-red)[报告摘要])
  line(P(45, 286), P(1250, 286), stroke: (paint: c-red, thickness: 1.3pt))
  L(45, 300, "Nature Research 希望提高所发表工作的可重复性。本表旨在使报告")
  L(45, 326, "保持一致性与透明度。政策详情请见：")
  // 蓝色下划线链接（用蓝色文字示意）
  L(888, 326, "作者与审稿人", fill: c-blue, sz: 22)
  L(1035, 326, "编辑政策清单", fill: c-blue, sz: 22)
  L(45, 356, "请勿用“不适用”或 n/a 填写任何字段；项目与本研究无关时请参考提示文字。", fill: c-gray, sz: 22)
  L(45, 382, "最终提交前请仔细核对回答的准确性；提交后将无法更改。", fill: c-gray, sz: 22)

  // ============ Statistics ============
  section(430, "统计学")
  L(45, 478, "对所有统计分析，请确认以下内容出现在图注、表注、正文或方法部分中。")
  L(45, 505, "n/a", sz: 21, bold: true)
  L(145, 505, "已确认", sz: 21, bold: true)
  let st = (
    (545, "各实验组/条件的准确样本量 (n)，以离散数值及测量单位给出", ""),
    (582, "说明测量来自不同样本，还是对同一样本重复测量", ""),
    (620, "所用的统计检验及单侧/双侧", "常见检验可仅写名称；较复杂方法请在方法部分说明。"),
    (678, "所检验的全部协变量的说明", ""),
    (716, "任何假设或校正的说明，如正态性检验及多重比较校正", ""),
    (752, "统计参数的完整说明，包括集中趋势（如均值）或其他基本估计（如回归系数）", "以及变异（如标准差）或不确定性估计（如置信区间）"),
    (822, "原假设检验：检验统计量（如 F、t、r）及置信区间、效应量、自由度和 P 值", "适当时给出 P 值的精确数值。"),
    (888, "贝叶斯分析：先验选择的信息及马尔可夫链蒙特卡洛设置", ""),
    (925, "分层与复杂设计：确定合适的检验层级并完整报告结果", ""),
    (962, "效应量估计（如 Cohen's d、Pearson's r）并说明其计算方法", ""),
  )
  for (y, s, sub) in st {
    cb(55, y + 2)
    cb(105, y + 2)
    L(135, y, s, sz: 22)
    if sub != "" {
      L(135, y + 28, sub, sz: 19, fill: c-gray)
    }
  }
  L(460, 1000, "面向生物学家的统计专题网页涵盖上述许多要点。", sz: 20, fill: c-gray, italic: true)

  // ============ Software and code ============
  section(1045, "软件与代码")
  L(45, 1097, "计算机代码政策信息", sz: 19)
  L(45, 1122, "数据采集", sz: 23, bold: true)
  hint(240, 1100, 1250, 1160, "描述用于采集本研究数据的所有商业、开源及自编代码，注明所用版本；若未使用软件请说明。", sz: 20)
  L(45, 1180, "数据分析", sz: 23, bold: true)
  hint(240, 1158, 1250, 1218, "描述用于分析本研究数据的所有商业、开源及自编代码，注明所用版本；若未使用软件请说明。", sz: 20)
  L(45, 1232, "若稿件使用了对研究至关重要但尚未在文献中描述的自编算法或软件，须向编辑/审稿人提供该软件。", sz: 21)
  L(45, 1262, "我们强烈建议将代码存入社区仓库（如 GitHub）。详情见 Nature Research 代码与软件提交指南。", sz: 21)

  // ============ Data ============
  section(1300, "数据")
  L(45, 1350, "关于数据可获取性的政策信息")
  L(45, 1375, "所有稿件须包含数据可获取性声明，并酌情提供以下信息：", sz: 22, bold: true)
  L(75, 1402, "— 登录号、唯一标识符或公开数据集的网页链接", sz: 21)
  L(75, 1424, "— 附有原始数据的图件清单", sz: 21)
  L(75, 1446, "— 数据可获取性任何限制的说明", sz: 21)
  hint(45, 1472, 1250, 1512, "请在此填写数据可获取性声明。", sz: 21)

  // ============ Field-specific reporting ============
  section(1545, "领域特定报告")
  L(45, 1595, "请选择最符合本研究的一项；若不确定，请先阅读相应章节。", sz: 22)
  for (x, s) in ((55, "生命科学"), (340, "行为与社会科学"), (620, "生态、进化与环境科学")) {
    cb(x, 1628)
    L(x + 28, 1626, s, sz: 23)
  }
})
