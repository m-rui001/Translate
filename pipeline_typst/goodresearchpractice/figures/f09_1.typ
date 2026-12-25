// 图 9.1  临床前研究设计流程示例（考虑性别差异的试验设计）
// 左右两栏：左栏“受试对象选择”，右栏“药理学干预实验设计”
#set page(width: 16cm, height: 12.19cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PXW = 1834
#let PXH = 1397
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let ink = rgb(35, 35, 35)
#let bullet = rgb(90, 90, 90)

// 普通文字（左上锚定）
#let T(x, y, s, sz: 19.5, bold: false, fill: ink) = {
  draw.content(P(x, y), anchor: "north-west",
    text(size: fs(sz), weight: if bold { "bold" } else { "regular" }, fill: fill)[#s])
}
// 多行文字块
#let TL(x, y, lines, sz: 19.5, lh: 27, bold: false, fill: ink) = {
  for (i, s) in lines.enumerate() {
    T(x, y + i * lh, s, sz: sz, bold: bold, fill: fill)
  }
}

// 黑底圆角标题栏
#let header(x0, x1, y0, y1, body, size-px: 30) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: black, stroke: none, radius: 0.28)
  // 压平底部两角，使标题栏与下方内容框衔接
  draw.rect(P(x0, y1 - 14 * u), P(x1, y1), fill: black, stroke: none)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2),
    text(size: fs(size-px), fill: white, weight: "regular", body))
}
// 白底圆角内容框（黑色边框）
#let box(x0, x1, y0, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 1.6pt), radius: 0.28)
}

// 竖向点线分隔
#let vdot(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: (paint: ink, thickness: 1.0pt, dash: (1.1pt, 2.4pt)))
}

// 大号实心块状箭头
#let block-arrow-down(cx, y0, y1) = {
  let sw = 16
  let hw = 40
  let hh = 26
  draw.line(
    P(cx - sw, y0), P(cx + sw, y0), P(cx + sw, y1 - hh), P(cx + hw, y1 - hh),
    P(cx, y1), P(cx - hw, y1 - hh), P(cx - sw, y1 - hh),
    close: true, fill: ink, stroke: none,
  )
}
#let block-arrow-right(y, x0, x1) = {
  let sw = 18
  let hw = 96
  let hh = 46
  draw.line(
    P(x0, y - sw), P(x1 - hw, y - sw), P(x1 - hw, y - 46), P(x1, y),
    P(x1 - hw, y + 46), P(x1 - hw, y + sw), P(x0, y + sw),
    close: true, fill: ink, stroke: none,
  )
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // ========================= 左栏：受试对象选择 =========================
  header(10, 776, 11, 120,
    text(size: fs(40))[受试对象选择] + linebreak() +
    text(size: fs(33))[（表型分析或药理学研究）])

  // Species
  header(10, 776, 132, 190, [种属], size-px: 29)
  box(10, 776, 190, 416)
  T(28, 214, "▪ 健康（非疾病）", bold: true)
  T(58, 246, "○ 品系与亚系选择")
  T(86, 274, "• 近交品系及其亚系*", fill: bullet, sz: 19)
  T(88, 302, "• 遗传多样性品系", fill: bullet)
  vdot(408, 205, 350)
  T(430, 214, "▪ 疾病模型", bold: true)
  T(458, 246, "○ 野生型同窝对照")
  T(458, 276, "○ 品系与亚系选择")
  T(486, 305, "• 近交品系及其亚系*", fill: bullet, sz: 19)
  T(488, 334, "• 遗传多样性品系", fill: bullet)
  T(110, 372, "* 注：不应仅因供应商易获得而选择品系或亚系，", sz: 19, bold: false)
  T(110, 394, "因为遗传差异与亚系相关。", sz: 19)

  block-arrow-down(398, 420, 474)

  // Age
  header(10, 776, 481, 539, [年龄], size-px: 29)
  box(10, 776, 539, 738)
  T(28, 561, "▪ 健康受试动物", bold: true)
  TL(58, 595, ("○ 使相应种属年龄与", "临床人群匹配"))
  T(88, 648, "• 成年大鼠/小鼠 > 8 周龄", fill: bullet)
  T(88, 675, "• 老年大鼠/小鼠 > 18 月龄", fill: bullet)
  T(58, 702, "○ 年龄匹配的同窝对照")
  vdot(408, 552, 700)
  T(430, 561, "▪ 疾病模型", bold: true)
  TL(458, 595, ("○ 通过纵向评估进行", "初步表征，以确认", "疾病进程"))
  T(458, 674, "○ 野生型同窝对照")
  T(458, 705, "○ 年龄匹配的同窝对照")

  block-arrow-down(398, 742, 800)

  // Sex
  header(10, 776, 806, 858, [性别], size-px: 29)
  box(10, 776, 858, 1003)
  T(28, 870, "▪ 雄性与雌性", bold: true)
  T(58, 901, "○ 性别与 WT/同窝对照匹配")
  TL(58, 931, ("○ 仅当疾病为 X/Y 染色体连锁，或在神经内分泌方面",
              "具性别特异性时，才考虑使用单一性别"))

  block-arrow-down(398, 1006, 1065)

  // Housing Considerations
  header(10, 776, 1071, 1123, [饲养条件], size-px: 29)
  box(10, 776, 1123, 1373)
  T(28, 1135, "▪ 断奶时雌雄分笼，以减少意外繁殖", bold: true)
  T(28, 1174, "▪ 群养与单笼饲养", bold: true)
  TL(58, 1208, ("○ 若给药期长，打斗可能需在中途分笼，", "可考虑单笼饲养"))
  TL(58, 1270, ("○ 若担心同笼动物食粪影响药理学研究的", "暴露水平，可考虑单笼饲养"))
  T(58, 1330, "○ 考虑在笼内随机分配处理，以消除笼位效应")

  // 左右栏之间的大箭头
  block-arrow-right(808, 806, 1035)

  // ========================= 右栏：药理学干预实验设计 =========================
  header(1035, 1802, 11, 120,
    text(size: fs(40))[药理学干预的] + linebreak() +
    text(size: fs(40))[实验设计])

  // Pharmacokinetics
  header(1035, 1802, 133, 191, [药代动力学], size-px: 29)
  box(1035, 1802, 191, 418)
  T(1052, 204, "▪ 在药效与药效学评估前先行初步 PK 研究", bold: true)
  TL(1082, 236, ("○ 使用拟定处方与拟定给药途径", "绘制剂量-反应曲线"))
  T(1082, 290, "○ 在雌雄两性中选用疾病状态、相应年龄的动物模型")
  T(1082, 321, "○ 随时间采集血浆与靶组织，以了解 AUC")
  TL(1082, 350, ("○ 通过 PK/PD 建模确定合适剂量范围，使靶组织达到",
                 "目标暴露水平，并确定 PD 研究的给药频率"))

  block-arrow-down(1388, 422, 476)

  // Pharmacodynamics
  header(1035, 1802, 480, 538, [药效动力学], size-px: 29)
  box(1035, 1802, 538, 837)
  TL(1052, 549, ("▪ PD 指标须经初步表型研究验证在雌雄两性中均可靠，",
                 "并通过功效计算确定药效研究的合适样本量"), bold: true)
  T(1052, 637, "▪ 症状性治疗", bold: true)
  T(1448, 637, "▪ 预防性治疗", bold: true)
  vdot(1408, 630, 820)
  T(1082, 667, "○ 预处理时间")
  TL(1112, 695, ("• 足以让注射应激", "效应消退"), fill: bullet)
  TL(1112, 744, ("• 在靶点提供足够时长的", "预测覆盖，以便在试验期间", "观察 PD 效应"), fill: bullet)

  T(1462, 667, "○ 给药持续时间与频率")
  TL(1492, 695, ("• 充分的靶点覆盖，或测试", "可变靶点覆盖"), fill: bullet, sz: 19)
  T(1492, 744, "• 尽量降低峰谷比", fill: bullet, sz: 19)
  TL(1492, 769, ("• 使给药时间与 PD 测定", "锁定"), fill: bullet, sz: 19)

  block-arrow-down(1388, 841, 900)

  // Effects of Sex
  header(1035, 1802, 905, 957, [性别的影响], size-px: 29)
  box(1035, 1802, 957, 1143)
  T(1052, 968, "▪ 分别按性别评估处理效应", bold: true)
  T(1082, 999, "○ PD 测定中的基线表现按性别标准化")
  TL(1082, 1029, ("○ 给药方案与剂量选择应考虑观察到的", "PK 性别差异"))
  TL(1082, 1086, ("○ 样本量足以比较两性，性别作为受试者间", "因素纳入"))

  block-arrow-down(1388, 1147, 1205)

  // Therapeutic Index
  header(1035, 1802, 1211, 1263, [治疗指数], size-px: 29)
  box(1035, 1802, 1263, 1385)
  TL(1052, 1273, ("▪ 确定产生不良反应的剂量范围，", "并对照显示疗效的剂量"), bold: true)
  TL(1082, 1330, ("○ 识别可能混淆的药物诱导行为效应（如多动或镇静），",
                  "以免误判数据"))
})
