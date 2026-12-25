// =====================================================================
// 共享绘图模块：Antonovsky 健康生成模型（图 3.1 / 5.3 / 56.2 共用）
// 原图像素坐标 1500×1609（宽 15 cm，u = 0.01 cm/px）。
// 画面由上方模型框图与下方 “Key to Figure 1” 双栏说明组成。
// digital / footer 参数用于图 56.2（左侧绿色数字生活世界椭圆）与
// 图 5.3（底部脚注）的差异。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let U = 15.0 / 1500.0
#let P(x, y) = (x * U, -y * U)

#let c-ink = rgb("#111111")
#let st = stroke(paint: c-ink, thickness: 0.9pt)
#let st-bold = stroke(paint: c-ink, thickness: 0.7pt)
#let arrow-mark = (end: "stealth", fill: c-ink, size: 3pt)
#let arrow-mark-less = (end: "stealth", fill: c-ink, size: 2.6pt)

#let txt(body, size: 7.5pt, bold: false, italic: false) = text(
  font: ("Calibri", "Arial"), size: size * 0.65,
  weight: if bold { "bold" } else { "regular" },
  style: if italic { "italic" } else { "normal" },
  fill: c-ink, body,
)

#let box(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), stroke: st, fill: white)

// 居中多行文字
#let lines(x, ys, bodies, size: 7.5pt, bold: false) = {
  for (i, body) in bodies.enumerate() {
    draw.content(P(x, ys.at(i)), txt(body, size: size, bold: bold), anchor: "center")
  }
}

// 左对齐多行文字
#let wlines(x, ys, bodies, size: 7.5pt, bold: false) = {
  for (i, body) in bodies.enumerate() {
    draw.content(P(x, ys.at(i)), txt(body, size: size, bold: bold), anchor: "west")
  }
}

#let arr(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st, mark: arrow-mark)
#let arrless(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st, mark: arrow-mark-less)
#let seg(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)

#let letter(x, y, body) = draw.content(P(x, y), txt(body, size: 8pt, bold: false), anchor: "center")

// 绘制整个模型与 Key；digital: 是否加绿色数字生活世界椭圆；footer: 是否加底部脚注
#let antonovsky-model(digital: false, footer: false) = {
  // ================= 上方模型框图 =================
  // ---- 各大矩形框 ----
  box(916, 2, 1270, 317)          // Potential Endogenic and Exogenic Stressors
  box(1408, 85, 1491, 244)        // Public and Private Health Measures
  box(183, 133, 361, 883)         // Major Psychosocial GRRs
  box(183, 883, 361, 1011)        // Genetic and Constitutional GRRs
  box(0, 395, 77, 580)            // The Socio Cultural and Historical context
  box(93, 384, 158, 473)          // child rearing patterns
  box(89, 508, 158, 594)          // social-role complexes
  box(94, 629, 159, 717)          // idiosyncratic factors
  box(94, 754, 159, 843)          // chance
  box(390, 519, 512, 853)         // Life Experiences
  box(540, 519, 748, 853)         // Sense of Coherence（大框）
  box(802, 440, 879, 510)         // Sense of Coherence（小框）
  box(913, 545, 1001, 664)        // State of Tension
  box(802, 726, 885, 830)         // Successful Tension Management
  box(988, 698, 1118, 805)        // Unsuccessful Tension Management
  box(1195, 698, 1274, 805)       // State of Stress
  box(1340, 701, 1451, 803)       // Pathogens and Weak Links
  box(1189, 856, 1357, 1089)      // Health Ease/Dis-ease Continuum

  // ---- Stressors 框内文字 ----
  lines(1093, (32,), ([潜在的内源性和外源性应激源],), size: 8.5pt, bold: true)
  draw.content(P(932, 88), txt([A. 社会心理压力源], size: 8pt, bold: true), anchor: "west")
  let s-left = (
    [1. 事故和幸存者], [2.别人的经历],
    [3.历史的恐怖，], [直接和间接],
    [4. 物理内部冲突], [5. 害怕被攻击],
    [6. 世界立即发生变化], [7. 特定阶段的危机],
  )
  let s-left-y = (126, 147, 170, 192, 218, 241, 266, 291)
  for (i, body) in s-left.enumerate() {
    draw.content(P(932, s-left-y.at(i)), txt(body, size: 7pt), anchor: "west")
  }
  let s-right = (
    [8.其他规范], [危机], [9. 冲突], [社会关系],
    [10. 目标与手段的差距],
  )
  let s-right-y = (142, 163, 190, 211, 242)
  for (i, body) in s-right.enumerate() {
    draw.content(P(1118, s-right-y.at(i)), txt(body, size: 7pt), anchor: "west")
  }
  // 虚线分隔与 B 类标题
  draw.line(P(1118, 264), P(1248, 264), stroke: (paint: c-ink, thickness: 0.8pt, dash: "dashed"))
  draw.content(P(932, 290), txt([B. 物理和生化], size: 8pt, bold: true), anchor: "west")
  draw.content(P(1008, 307), txt([压力源], size: 8pt, bold: true), anchor: "west")

  // ---- Public and Private Health Measures 框内文字 ----
  lines(1449.5, (113, 136, 159, 182, 205), (
    [公共], [和], [私人], [健康], [措施],
  ), size: 7.5pt)

  // ---- Sources of GRRs（顶部开口括号与三行文字）----
  draw.line(P(88, 208), P(88, 184), P(158, 184), P(158, 208), stroke: st-bold)
  lines(123, (210, 233, 256),
    ([来源], [的], [GRR]), size: 8.5pt, bold: true)

  // ---- Major Psychosocial GRRs 列表 ----
  draw.content(P(195, 170), txt([主要心理社会], size: 8pt, bold: true), anchor: "west")
  draw.content(P(195, 190), txt([广义的], size: 8pt, bold: true), anchor: "west")
  draw.content(P(195, 210), txt([抵抗资源], size: 8pt, bold: true), anchor: "west")
  let grrs = (
    [1、材质],
    [2.知识，], [智力],
    [3.自我认同],
    [4、应对策略：], [理性、灵活、], [有远见的],
    [5. 社会支持、联系],
    [6. 承诺：持续-], [凝聚力、凝聚力、], [控制],
    [7. 文化稳定],
    [8. 魔法],
    [9.宗教、哲学、], [艺术：一套稳定的], [答案],
  )
  let grrs-y = (250, 300, 322, 365, 410, 432, 454, 500, 545, 568, 590, 640, 690, 730, 753, 775)
  for (i, body) in grrs.enumerate() {
    draw.content(P(195, grrs-y.at(i)), txt(body, size: 7.3pt), anchor: "west")
  }
  // 第 10 项（位于大框下半部）
  draw.content(P(195, 805), txt([10. 预防保健], size: 7.3pt), anchor: "west")
  draw.content(P(195, 826), txt([方向], size: 7.3pt), anchor: "west")

  // ---- Genetic and Constitutional GRRs ----
  lines(272, (915, 938, 961), (
    [遗传和体质], [教程广义], [抵抗资源],
  ), size: 7.5pt, bold: true)

  // ---- 左侧 socio-cultural 框内文字 ----
  lines(38.5, (440, 462, 484, 506, 528), (
    [的], [社会], [文化], [和], [历史],
  ), size: 7.5pt)
  lines(38.5, (552,), ([上下文],), size: 7.5pt)
  lines(125.5, (408, 431, 454), ([孩子], [饲养], [图案],), size: 7.5pt)
  lines(123.5, (532, 556, 580), ([社会-], [角色], [复合体],), size: 7.5pt)
  lines(126.5, (648, 672, 696), ([idio-], [合一的], [因素],), size: 7.5pt)
  draw.content(P(126.5, 798), txt([机会], size: 7.5pt), anchor: "center")

  // ---- Life Experiences 框 ----
  lines(451, (548, 570), ([生活经历], [特点是]), size: 7.5pt, bold: false)
  draw.content(P(402, 600), txt([1.一致性], size: 7pt), anchor: "west")
  draw.content(P(402, 645), txt([2. 参与], size: 7pt), anchor: "west")
  draw.content(P(402, 667), txt([在塑造中], size: 7pt), anchor: "west")
  draw.content(P(402, 689), txt([结果], size: 7pt), anchor: "west")
  draw.content(P(402, 735), txt([3.欠载-], size: 7pt), anchor: "west")
  draw.content(P(402, 757), txt([过载], size: 7pt), anchor: "west")
  draw.content(P(402, 779), txt([平衡], size: 7pt), anchor: "west")

  // ---- Sense of Coherence 大框 ----
  lines(644, (548,), ([连贯感],), size: 8.5pt, bold: true)
  let soc-text = (
    [全球定位],
    [压到什么程度],
    [一个人有一种普遍的、持久的],
    [虽然动态的感觉],
    [对自己内在的信心],
    [和外部环境是],
    [可以预测并且有一个],
    [事情的概率很大],
    [会成功的],
    [合理预期],
  )
  for (i, body) in soc-text.enumerate() {
    draw.content(P(555, 596 + i * 21.5), txt(body, size: 7pt), anchor: "west")
  }

  // ---- Sense of Tension 小框 ----
  lines(840.5, (467, 489), ([感觉], [连贯性]), size: 7.2pt)

  // ---- 作用路径与编号 (1)(2)(3) ----
  // 小括号列表与括号线
  seg(((802, 243), (802, 393)))
  seg(((802, 250), (812, 250)))
  seg(((802, 330), (812, 330)))
  seg(((802, 393), (812, 393)))
  draw.content(P(815, 262), txt([(1)避免], size: 7pt), anchor: "west")
  draw.content(P(815, 352), txt([(2)], size: 7pt), anchor: "west")
  draw.content(P(815, 420), txt([(3) 管理：], size: 7pt), anchor: "west")
  draw.content(P(820, 450), txt([a.保持动作], size: 7pt), anchor: "west")
  draw.content(P(820, 472), txt([b.克服], size: 7pt), anchor: "west")
  draw.content(P(820, 494), txt([压力源], size: 7pt), anchor: "west")
  draw.content(P(902, 365), txt([(2) 定义为非压力源], size: 7pt), anchor: "west")
  letter(838, 262, [J])
  letter(870, 312, [K])
  letter(870, 368, [M])

  // ---- State of Tension / Tension Management / Stress / Pathogens / Health ----
  lines(957, (577, 599, 621), ([状态], [的], [张力]), size: 7.5pt)
  lines(843.5, (757, 780, 803), ([成功], [张力], [管理],), size: 7.5pt)
  lines(1053, (731, 754, 777), ([不成功], [张力], [管理],), size: 7.5pt)
  lines(1234.5, (735, 757, 779), ([状态], [的], [压力]), size: 7.5pt)
  lines(1395.5, (737, 760), ([病原体], [和],), size: 7.5pt)
  draw.content(P(1395.5, 800), txt([“薄弱环节”], size: 7.5pt), anchor: "center")
  lines(1273, (888, 910), ([健康], [缓解/疾病]), size: 7.5pt)
  draw.content(P(1273, 932), txt([连续体], size: 7.5pt), anchor: "center")
  draw.line(P(1189, 957), P(1357, 957), stroke: (paint: c-ink, thickness: 0.9pt, dash: "dashed"))
  lines(1273, (1000, 1022), ([其他缓解/疾病], [康体佳]), size: 7.5pt)

  // ---- 箭头与连线 ----
  // F：GRR 来源 → Stressors
  arr(((122, 184), (122, 85), (916, 85)))
  letter(158, 72, [F])
  letter(700, 72, [F])
  letter(862, 72, [F])
  // B：Stressors → Major GRRs
  arr(((916, 186), (361, 186)))
  letter(402, 164, [B])
  letter(730, 164, [B])
  letter(800, 164, [B])
  // I：Public health measures → Stressors
  arr(((1408, 164), (1270, 164)))
  letter(1345, 145, [I])
  draw.content(P(1268, 194), txt([（避免或中和）], size: 7pt), anchor: "west")
  // A：Life experiences → Sense of Coherence
  arr(((512, 640), (540, 640)))
  letter(525, 625, [A])
  // C：Life experiences 框左侧标注
  letter(376, 640, [C])
  // D：GRRs ↔ SOC（上方说明线与下方斜线）
  arr(((361, 378), (800, 378)))
  draw.content(P(366, 356), txt([（强烈的）一致性感调动 GRR 和 SRR 来], size: 7.2pt), anchor: "west")
  letter(400, 404, [D])
  letter(655, 404, [D])
  arr(((361, 410), (800, 508)))
  // E：左侧因素 → GRRs（四路）
  arr(((158, 430), (183, 430)))
  arr(((158, 550), (183, 550)))
  arr(((159, 675), (183, 675)))
  arr(((159, 800), (183, 800)))
  letter(170, 410, [E])
  letter(170, 530, [E])
  letter(170, 655, [E])
  letter(170, 780, [E])
  // Socio-cultural context → child rearing / social role
  arr(((77, 520), (93, 430)))
  arr(((77, 520), (89, 550)))
  // L：Stressors → State of Tension
  arr(((1168, 317), (1168, 640), (1001, 640)))
  letter(1150, 470, [L])
  letter(1012, 620, [L])
  // M：(3) manage → State of Tension
  arr(((860, 430), (945, 545)))
  // O：Successful TM → Health continuum
  arr(((885, 795), (1189, 900)))
  letter(1045, 820, [O])
  // N：Successful TM → Sense of Coherence
  arr(((802, 780), (748, 780)))
  letter(775, 762, [N])
  // 虚线：Successful TM → State of Tension / Unsuccessful TM
  draw.line(P(880, 730), P(957, 664), stroke: (paint: c-ink, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(885, 750), P(988, 750), stroke: (paint: c-ink, thickness: 0.9pt, dash: "dashed"))
  // Unsuccessful TM → State of Stress
  arr(((1118, 750), (1195, 750)))
  // H：Stressors → State of Stress
  arr(((1254, 317), (1254, 690)))
  letter(1238, 430, [H])
  // G：Stressors → Health continuum
  arr(((1228, 317), (1228, 750), (1466, 750), (1466, 900), (1357, 900)))
  letter(1245, 790, [G])
  letter(1478, 850, [G])
  // Q：State of Stress → Pathogens
  arr(((1274, 750), (1340, 750)))
  letter(1300, 730, [Q])
  // P：Q → Health continuum
  arr(((1305, 754), (1305, 856)))
  letter(1318, 810, [P])
  // R：Health continuum → Genetic GRRs
  arr(((1189, 1000), (465, 1000), (465, 930), (361, 930)))
  letter(485, 982, [R])
  letter(800, 982, [R])
  letter(1100, 982, [R])
  // R 下方支线（健康 → 遗传 GRRs 底边）
  arr(((1189, 1060), (465, 1060), (465, 990), (361, 990)))
  letter(1140, 1040, [R])

  // ---- 绿色数字生活世界椭圆（图 56.2 专用）----
  if digital {
    draw.circle(
      P(74, 487), radius: (74 * U, 294 * U),
      stroke: stroke(paint: rgb("#2E9E5B"), thickness: 0.8pt), fill: none,
    )
    for (i, body) in ([的], [数字化], [生活世界]).enumerate() {
      draw.content(P(57, 442 + i * 24), txt(body, size: 7.5pt), anchor: "center")
    }
  }

  // ================= 下方 Key to Figure 1 =================
  draw.content(P(484, 1073), txt([图 1 的要点], size: 10pt, bold: true), anchor: "center")

  let left-key = (
    (1134, ([箭头A：],), ([生活经历塑造了连贯感。],), true),
    (1167, ([箭头B：],), ([压力源会影响一个人可以使用的广义抵抗资源。],), false),
    (1198, ([C线：],), ([根据定义，GRR 为人们提供了一系列有意义、连贯的生活], [经验。]), true),
    (1256, ([箭头D：],), ([强烈的一致性感可以调动个人的 GRR 和 SRR], [处置。]), true),
    (1315, ([箭头E：],), ([育儿模式、社会角色复合体、特质因素以及], [有机会积累 GRR。]), true),
    (1372, ([箭头F：],), ([GRR 的来源也会产生压力源。],), false),
    (1400, ([箭头G：],), ([创伤性物理和生化压力源会影响健康状况], [正确地；健康状况影响社会心理暴露程度], [压力源。]), false),
    (1488, ([箭头H：],), ([物理和生化应激源与内源性病原体相互作用], [和“薄弱环节”以及影响健康状况的压力。]), false),
    (1540, ([箭头一：],), ([公共和私人健康措施可以避免或消除压力源。],), false),
    (1575, ([J线：],), ([强烈的一致性感，动员 GRRS 和 SRR，避免], [压力源。]), false),
  )
  for item in left-key {
    let (y, lead, bodies, bold) = item
    draw.content(P(64, if digital and y >= 1480 { y - 22 } else { y }), txt(lead.at(0), size: 7.2pt), anchor: "west")
    for (i, body) in bodies.enumerate() {
      draw.content(P(132, (if digital and y >= 1480 { y - 22 } else { y }) + i * 24), txt(body, size: 7.5pt, bold: bold), anchor: "west")
    }
  }

  let right-key = (
    (1167, ([K线：],), ([强烈的连贯感，调动 GRRS 和 SRR，定义刺激], [作为非压力源。])),
    (1223, ([箭头L：],), ([无处不在的压力源会造成紧张状态。],)),
    (1259, ([箭头中号：],), ([动员的 GRR（和 SRR）与紧张状态相互作用，], [管理保持行动和克服压力源。])),
    (1328, ([箭头N：],), ([成功的紧张管理可以增强一致性。],)),
    (1360, ([箭头O：],), ([成功的紧张管理可以保持一个人的健康地位], [缓解/疾病连续体。])),
    (1418, ([箭头P：],), ([应激状态与病原体和“弱”之间的相互作用], [链接”会对健康状况产生负面影响。])),
    (1476, ([箭头问：],), ([压力是与现有潜力相互作用的一般前兆], [内源性和外源性病原体以及“薄弱环节”。])),
    (1544, ([箭头R：],), ([良好的健康状况有利于获得其他GRR。],)),
  )
  for item in right-key {
    let (y, lead, bodies) = item
    draw.content(P(869, if digital and y >= 1480 { y - 22 } else { y }), txt(lead.at(0), size: 7.2pt), anchor: "west")
    for (i, body) in bodies.enumerate() {
      draw.content(P(940, (if digital and y >= 1480 { y - 22 } else { y }) + i * 24), txt(body, size: 7.5pt), anchor: "west")
    }
  }
  draw.content(
    P(877, if digital { 1570 } else { 1592 }),
    txt([注：粗体表述代表有益健康模型的核心。], size: 7.5pt, bold: true),
    anchor: "west",
  )

  if footer {
    draw.content(
      P(72, 1605),
      txt([安东诺夫斯基 1979 年出版的《健康有益模型》。], size: 7.5pt),
      anchor: "west",
    )
  }
}
