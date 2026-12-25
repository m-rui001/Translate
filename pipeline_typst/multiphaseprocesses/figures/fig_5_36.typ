// =====================================================================
// 图 5.36 —— EPF（Elephant Process/Plant Framework）方法学总览（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_36.png（1062×1213 px）
//
// 结构：
//   * 上半部（y 14–565）：三行两列表格——左列 "描述"（步骤描述），
//     右列 "特性"（特征），黑线表头/表尾 + 浅灰行分隔线；
//   * 下半部（y 639–1200）：EPF 方法学的模块地图——
//     蓝色圆角外框分组（Reactor-Network Design、Economic、Multiple Phases、
//     Back-Mixing、Robust Design、Processes、Miscellaneous 以及底部两格），
//     组内为灰/黄圆角卡片（黄色 = EPF 相关/推荐方法，灰色 = 其他方法），
//     每张卡片底部有白色圆角胶囊标注年份；中心青色块为 "EPF 方法"。
//
// 绘制约定：
//   * 全部图形由 CeTZ 代码手工绘制，不使用任何自动描摹；
//   * 坐标沿用原图像素值（左上原点，y 向下），经 P(x, y) 换算到画布（cm）；
//   * 配色取自原图取样；文字与原图逐字一致（含上下标）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// ---------- 画布：按原图比例 1062 : 1213，宽 20 cm ----------
#let u = 20 / 1062
#set page(width: 20cm, height: 1213 * u * 1cm, margin: 0pt)
// 原图为窄体无衬线字体；本机仅有 Arial，用 Arial + 9 pt 近似其字宽
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------- 调色板（逐项取自原图） ----------
#let c-yellow = rgb("#FDBD29") // 黄色卡片（EPF 相关方法）
#let c-gray   = rgb("#BBBDC0") // 灰色卡片（其他方法）
#let c-blue   = rgb("#2EB8E8") // 分组外框的亮蓝色描边
#let c-cyan   = rgb("#0EAEE5") // 中央 "EPF 方法" 色块
#let c-ink    = rgb("#221F20") // 卡片内文字与符号
#let c-black  = rgb("#000000") // 表格文字与黑色粗线
#let c-rule   = rgb("#A6A6A6") // 表格行间浅灰分隔线
#let c-white  = rgb("#FFFFFF") // 胶囊底色 / 分组框底色

// ---------- 通用样式 ----------
#let body-size = 9pt            // 卡片正文与年份字号
#let head-size = 10.5pt         // 分组标题字号
#let table-size = 11pt          // 表格字号
#let box-radius = 6 * u         // 卡片圆角半径（原图约 6 px）
#let frame-radius = 7 * u       // 分组外框圆角半径（原图约 7 px）
#let frame-stroke = stroke(paint: c-blue, thickness: 1.1pt) // 外框 2 px 蓝线
#let line-pitch = 21            // 卡片内两行文字的垂直间距（原图 px）

// ---------------------------------------------------------------------
// 基础图形助手
// ---------------------------------------------------------------------

// 蓝色圆角分组框：白底 + 亮蓝描边
#let group-frame(x0, y0, x1, y1) = {
  draw.rect(
    P(x0, y0), P(x1, y1),
    radius: frame-radius,
    fill: c-white,
    stroke: frame-stroke,
  )
}

// 分组标题（左对齐，位于框内左上角）
#let group-title(x, ymid, body) = {
  draw.content(
    P(x, ymid),
    anchor: "west",
    text(size: head-size, fill: c-ink, body),
  )
}

// 卡片底部白色年份胶囊 + 年份文字
// (px0,py0)-(px1,py1) 为胶囊外接矩形，year 为原文年份字符串
#let year-pill(px0, py0, px1, py1, year) = {
  draw.rect(
    P(px0, py0), P(px1, py1),
    radius: (py1 - py0) / 2 * u,
    fill: c-white,
    stroke: none,
  )
  draw.content(
    P((px0 + px1) / 2, (py0 + py1) / 2),
    anchor: "center",
    text(size: body-size, fill: c-ink, year),
  )
}

// 方法卡片：彩色圆角矩形 + 居中多行文字 + 底部年份胶囊
//   x0,y0,x1,y1 : 卡片外接矩形（原图 px）
//   fill        : c-yellow 或 c-gray
//   lines       : 文字行数组（每项为 content，可用 #super / #sub）
//   pill        : (px0, py0, px1, py1, "年份")
#let method-card(x0, y0, x1, y1, fill, lines, pill) = {
  let (px0, py0, px1, py1, year) = pill
  // 1) 卡片底色
  draw.rect(
    P(x0, y0), P(x1, y1),
    radius: box-radius,
    fill: fill,
    stroke: none,
  )
  // 2) 正文：在「卡片顶边 ~ 胶囊顶边」的空白区内垂直居中，
  //    多行时以 21 px 行距上下对称排布
  let cx = (x0 + x1) / 2
  let mid = (y0 + py0) / 2
  let n = lines.len()
  for (i, line) in lines.enumerate() {
    let cy = mid + (i - (n - 1) / 2) * line-pitch
    draw.content(
      P(cx, cy),
      anchor: "center",
      text(size: body-size, fill: c-ink, line),
    )
  }
  // 3) 年份胶囊
  year-pill(px0, py0, px1, py1, year)
}

// 表格文字行：x 为左边界，y 为行垂直中心
#let tline(x, y, body, weight: "regular") = {
  draw.content(
    P(x, y),
    anchor: "west",
    text(size: table-size, fill: c-black, weight: weight, body),
  )
}

// =====================================================================
#canvas({
  // 铺满整页的白色底矩形，固定画布边界，避免坐标漂移
  draw.rect((0pt, 0pt), (20cm, -1213 * u * 1cm), fill: c-white, stroke: none)

  // ===================================================================
  // 一、上半部表格（y 14 – 565）
  // ===================================================================
  // 顶线、表头下线、底线：3 px 黑色粗线
  draw.line(P(12, 14),  P(1049, 14),  stroke: stroke(paint: c-black, thickness: 1.4pt))
  draw.line(P(12, 63),  P(1049, 63),  stroke: stroke(paint: c-black, thickness: 1.4pt))
  draw.line(P(12, 564), P(1049, 564), stroke: stroke(paint: c-black, thickness: 1.4pt))
  // 行间浅灰分隔线（位于 Step 1/2 之间与 Step 2/3 之间）
  draw.line(P(12, 210.5), P(1049, 210.5), stroke: stroke(paint: c-rule, thickness: 0.7pt))
  draw.line(P(12, 386.5), P(1049, 386.5), stroke: stroke(paint: c-rule, thickness: 0.7pt))

  // ---- 表头 ----
  tline(100, 40, text(weight: "bold", "描述"))
  tline(579, 40, text(weight: "bold", "特性"))

  // ---- Step 1 ----
  // 左列：步骤号 + 描述
  tline(14, 90.5, "第 1 步")
  tline(100, 90.5, "确定状态空间中的最优路线")
  tline(100, 123.5, "空间")
  // 右列：两条以短横线开头的特征
  tline(581, 90.5, "–")
  tline(623, 90.5, "无限的外部通量")
  tline(581, 123.5, "–")
  tline(623, 123.5, "识别最大潜力")
  tline(623, 156, "反应体系（最佳路线")
  tline(623, 189.5, "状态空间）")

  // ---- Step 2 ----
  tline(14, 236.5, "第2步")
  tline(100, 236.5, "将时间范围细分为")
  tline(100, 269, "特色部分及关联")
  tline(100, 302.5, "理想反应器类型")
  tline(581, 236.5, "–")
  tline(623, 236.5, [控制曲线 $u(t)$ 被细分])
  tline(623, 269, "基于理想的关键特征")
  tline(623, 302.5, "反应器单元")
  tline(581, 333, "–")
  tline(623, 333, "每个通量剖面部分都是相关联的")
  tline(623, 368.5, "具有一种理想的反应器类型")

  // ---- Step 3 ----
  tline(14, 412.5, "第 3 步")
  tline(100, 412.5, "反应器网络候选方案评估")
  tline(581, 412.5, "–")
  tline(623, 412.5, "步骤 2 中的反应器网络是")
  tline(623, 445, "严格建模")
  tline(581, 476, "–")
  tline(623, 476, "候选反应堆网络是")
  tline(623, 509, "评估和比较的方面")
  tline(623, 544.5, "性能和经济可行性")

  // ===================================================================
  // 二、下半部 EPF 方法学模块地图
  // ===================================================================

  // ---------- 左列分组外框 ----------
  group-frame(12, 639, 427, 760)   // Reactor-(Separator)-Network Design
  group-frame(12, 778, 427, 901)   // Economic
  group-frame(13, 915, 427, 1108)  // Multiple Phases

  // ---------- 中列分组外框 ----------
  group-frame(443, 639, 609, 831)  // Back-Mixing
  group-frame(449, 933, 609, 1108) // Miscellaneous
  group-frame(394, 1115, 652, 1200) // 底部两格（Bilevel Opt. / Heat Integration）

  // ---------- 右列分组外框 ----------
  group-frame(627, 639, 1037, 757)  // Robust Design
  group-frame(627, 763, 1037, 1108) // Processes

  // ---------- 分组标题 ----------
  group-title(24, 658, "反应器-（分离器）-网络设计")
  group-title(24, 795, "经济的")
  group-title(24, 936, "多相")
  group-title(456, 658, "Back-Mixing")
  group-title(640, 658, "稳健设计")
  group-title(640, 783, "流程")
  group-title(456, 952, "各种各样的")

  // ---------- 中央青色块：EPF Methodology ----------
  draw.rect(
    P(443, 846), P(609, 919),
    radius: box-radius,
    fill: c-cyan,
    stroke: none,
  )
  draw.content(
    P(526, 868.5),
    anchor: "center",
    text(size: 10.5pt, weight: "bold", fill: c-ink, "EPF"),
  )
  draw.content(
    P(526, 894.5),
    anchor: "center",
    text(size: 10.5pt, weight: "bold", fill: c-ink, "方法学"),
  )

  // ===================================================================
  // 三、各分组内的卡片
  // ===================================================================

  // ---------- Reactor-(Separator)-Network Design（4 张） ----------
  method-card(21, 677, 113, 744, c-gray, (
    [连续的], [Approx.#super[n]],
  ), (26, 722, 108, 740, "2010"))
  method-card(121, 677, 212, 744, c-yellow, (
    [Flux-Profile], [Analysis#super[a]],
  ), (126, 723, 207, 740, "2017"))
  method-card(219, 677, 299, 744, c-yellow, (
    [离散], [Removal#super[b]],
  ), (228, 723, 290, 740, "2019"))
  method-card(305, 677, 419, 744, c-gray, (
    [连续的], [Discretization#super[c]],
  ), (311, 722, 413, 740, "2019/2020"))

  // ---------- Economic（3 张） ----------
  method-card(24, 815, 116, 882, c-gray, (
    [OPEX#super[f]], [(SO#sub[2])],
  ), (29, 861, 111, 878, "2010"))
  method-card(142, 815, 233, 882, c-gray, (
    [OPEX], [(EO)],
  ), (146, 861, 228, 878, "2012"))
  method-card(260, 816, 414, 882, c-yellow, (
    [OPEX & CAPEX#super[g]], [（Hyfo 1-十二碳烯）],
  ), (306, 861, 368, 878, "2014"))

  // ---------- Multiple Phases（5 张） ----------
  method-card(25, 952, 152, 1019, c-yellow, (
    [Gas / Liquid#super[l]], [（使用相）],
  ), (57, 997, 119, 1014, "2012"))
  method-card(158, 952, 286, 1019, c-yellow, (
    [Gas / Liquid#super[k]], [（EOS：PC-Saft）],
  ), (191, 997, 252, 1014, "2014"))
  method-card(290, 952, 418, 1019, c-gray, (
    [Gas / Liquid#super[l]], [（质量传递）],
  ), (323, 997, 385, 1015, "2018"))
  method-card(26, 1028, 168, 1094, c-gray, (
    [Gas / Solid#super[o]], [（简化）],
  ), (66, 1073, 128, 1090, "2018"))
  method-card(219, 1028, 419, 1094, c-gray, (
    [G/S & G/L#super[p]], [（准非均相）],
  ), (288, 1073, 350, 1090, "2019"))

  // ---------- Back-Mixing（2 张） ----------
  method-card(467, 676, 582, 744, c-yellow, (
    [储存], [Tanks#super[a]],
  ), (494, 722, 556, 739, "2017"))
  method-card(467, 751, 582, 818, c-gray, (
    [Rigorous#super[d]],
  ), (493, 796, 556, 814, "2018"))

  // ---------- Miscellaneous（2 张） ----------
  method-card(467, 969, 582, 1036, c-gray, (
    [催化剂], [失活],
  ), (493, 1014, 556, 1032, "2018"))
  method-card(467, 1045, 582, 1112, c-gray, (
    [能量], [效率],
  ), (493, 1090, 556, 1108, "2018"))

  // ---------- Robust Design（3 张） ----------
  method-card(637, 676, 762, 744, c-yellow, (
    [不确定性 &], [Non-Idealities#super[e]],
  ), (669, 722, 731, 739, "2016"))
  method-card(769, 676, 894, 744, c-gray, (
    [点估计], [Back-Off],
  ), (801, 722, 863, 739, "2018"))
  method-card(902, 676, 1027, 744, c-gray, (
    [场景], [Flexibility#super[m]],
  ), (933, 722, 996, 739, "2019"))

  // ---------- Processes（12 张，4 行 × 3 列） ----------
  // 第 1 行
  method-card(640, 803, 731, 869, c-gray, (
    [SO#sub[2]], [Oxidation#super[f]],
  ), (644, 848, 726, 865, "2010"))
  method-card(757, 801, 894, 869, c-gray, (
    [EO], [合成],
  ), (761, 848, 889, 865, "2011/2012/2018"))
  method-card(923, 803, 1023, 869, c-yellow, (
    [加氢甲酰化], [1-octene#super[h]],
  ), (927, 848, 1019, 865, "2012/2014"))
  // 第 2 行
  method-card(640, 878, 768, 945, c-yellow, (
    [加氢甲酰化], [1-dodecene#super[i]],
  ), (642, 923, 766, 941, "2014/2016/2017"))
  method-card(777, 878, 908, 945, c-gray, (
    [催化部分], [氧化],
  ), (801, 923, 883, 941, "2010"))
  method-card(917, 879, 1022, 945, c-gray, (
    [CO#sub[2]], [甲烷化],
  ), (929, 924, 1011, 941, "2017"))
  // 第 3 行
  method-card(640, 953, 768, 1019, c-gray, (
    [制药], [合成],
  ), (656, 998, 750, 1015, "2017/2018"))
  method-card(779, 953, 918, 1020, c-gray, (
    [甲醇], [Synthesis#super[c]],
  ), (783, 998, 914, 1016, "2018/2019/2020"))
  method-card(931, 953, 1022, 1019, c-gray, (
    [CO#sub[2]], [吸收],
  ), (937, 999, 1019, 1016, "2018"))
  // 第 4 行
  method-card(640, 1027, 727, 1094, c-gray, (
    [HCN], [Synthesis#super[c]],
  ), (656, 1073, 709, 1091, "2019"))
  method-card(732, 1027, 873, 1094, c-gray, (
    [马来酸酐], [Synthesis#super[m]],
  ), (773, 1073, 826, 1091, "2019"))
  method-card(878, 1027, 1022, 1094, c-gray, (
    [甲醇/水], [分离],
  ), (924, 1073, 977, 1091, "2019"))

  // ---------- 底部两格（Bilevel Opt. / Heat Integration） ----------
  method-card(404, 1124, 519, 1192, c-gray, (
    [双层], [最优 (dFBA)],
  ), (430, 1170, 493, 1187, "2018"))
  method-card(526, 1124, 642, 1192, c-gray, (
    [热量], [Integration#super[c]],
  ), (534, 1170, 634, 1187, "2019/2020"))
})
