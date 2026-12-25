#import "../template.typ": *
// ============================================================
//  第 4 章　诊断与筛查
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1f2a30")
#let teal = rgb("#17546e")
#let ac = rgb("#2f8f7f")
#let amber = rgb("#b46a1c")
#let softb = rgb("#edf4f7")
#let softy = rgb("#fbf4e8")
#let colA = rgb("#5b8aa8")
#let colB = rgb("#c99a2e")
#let colC = rgb("#c0563b")
#let colD = rgb("#5f8b5a")

#let nbox(x, y, w, h, body, fill: white, sc: teal, size: 7.8pt) = {
  draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2),
    fill: fill, stroke: (paint: sc, thickness: 0.75pt), radius: 0.05)
  draw.content((x, y), box(width: (w - 0.22) * 1cm, align(center, text(size: size, fill: ink, body))), anchor: "center")
}
#let arr(a, b, col: ac, dashed: false, trim: 0.0) = {
  let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let d = calc.sqrt(dx * dx + dy * dy)
  let u = (a.at(0) + dx / d * trim, a.at(1) + dy / d * trim)
  let v = (b.at(0) - dx / d * trim, b.at(1) - dy / d * trim)
  let st = if dashed { (paint: col, thickness: 0.8pt, dash: "dashed") } else { (paint: col, thickness: 0.8pt) }
  draw.line(u, v, stroke: st, mark: (end: "stealth", scale: 0.4, fill: col))
}
#let bl(..items) = block(width: 100%, grid(
  columns: (0.75em, 1fr), column-gutter: 0.22em, row-gutter: 0.14em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(size: 7pt, fill: ac)[•], text(size: 7.6pt, it))).flatten()
))
#let hcell(body) = table.cell(fill: c-soft, align: center + horizon, text(size: 7.5pt, weight: "bold", fill: c-main-d, body))
#let lcell(body) = table.cell(fill: c-soft2, align: left + horizon, text(size: 7.5pt, weight: "bold", fill: c-main-d, body))
#let tcell(body, size: 8pt) = table.cell(align: center + horizon, text(size: size, body))
#let ccell(body, col, size: 9.5pt) = table.cell(fill: col, align: center + horizon, text(size: size, weight: "bold", fill: white, body))

// 小飞镖靶：靶心 + 若干投镖点
#let dartboard(points, target: true) = canvas({
  import draw: *
  let c = (1.1, 1.1)
  draw.circle(c, radius: 0.95, fill: rgb("#f7f8f8"), stroke: 0.7pt + luma(110))
  draw.circle(c, radius: 0.62, fill: rgb("#eef2f3"), stroke: 0.5pt + luma(140))
  draw.circle(c, radius: 0.30, fill: rgb("#e2eaec"), stroke: 0.5pt + luma(140))
  draw.circle(c, radius: 0.08, fill: rgb("#c0563b"), stroke: none)
  for (dx, dy) in points {
    draw.circle((c.at(0) + dx, c.at(1) + dy), radius: 0.045, fill: rgb("#1f596f"), stroke: none)
  }
})

= 第 4 章　诊断与筛查

诊断与筛查试验是一级和二级预防工具（见 1.1 节）。

我们用它做什么？

#glist(
  [判断患者是否可能患有某种疾病或病症
    #glist2([有病与无病], [阳性与阴性], [高风险与低风险], [暴露与未暴露])],
  [描述疾病或病症在人群中的负担（患病率）],
)

在临床医学中，诊断与筛查试验帮助我们回答三个问题：

#glist(
  [我们如何治疗个体患者？],
  [我们在研究中使用的试验如何影响研究结果？],
  [在我们审阅的研究中，假阳性和假阴性是否使结果产生偏倚？],
)

诊断与筛查试验的一个可能问题是，它们可能不正确或给出错误结果。错误可能导致患者在本不需要治疗时接受治疗，或在需要治疗时得不到治疗。它还可能导致不可逆的决定（例如因出生缺陷而选择性流产、因 HIV 检测阳性而自杀），并且可能不被所服务的人群接受。

== 4.1　筛查试验

疾病筛查是通过应用能够快速实施的试验、检查或其他程序，对尚未被认识的疾病或缺陷作出推定识别。筛查结果阳性后，会进行诊断性试验以确认实际疾病。例如，如果新生儿在出生时苯丙酮尿症（PKU）筛查中呈阳性，接下来会使用苯丙氨酸负荷试验来确认 PKU 的存在。常见筛查试验包括巴氏涂片、乳腺 X 线摄影、血压筛查、胆固醇检测、视力检查和尿液分析。当我们开展疾病筛查时，有三个非常重要的考虑因素：社会、科学和伦理影响。

#block(width: 100%, breakable: false, above: 0.75em, below: 0.85em)[
  #set par(first-line-indent: 0pt)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.8em,
    block(width: 100%, fill: softb, inset: 8pt, radius: 2pt)[
      #set par(first-line-indent: 0pt, leading: 0.74em)
      #text(size: 9.2pt, weight: "bold", fill: teal)[社会]
      #v(0.25em)
      #bl([健康问题应对个人和社区都重要。], [所有需要者都应能获得诊断随访和干预。], [应具有有利的成本—效益比。], [公众接受度必须高。])
    ],
    block(width: 100%, fill: rgb("#e8f3ea"), inset: 8pt, radius: 2pt)[
      #set par(first-line-indent: 0pt, leading: 0.74em)
      #text(size: 9.2pt, weight: "bold", fill: teal)[科学]
      #v(0.25em)
      #bl([应充分了解该病症的自然史。这种知识有助于识别疾病早期阶段和适当的进展生物学标志物。], [已有关于预防效果和副作用发生的知识基础。], [疾病或病症的患病率高。])
    ],
    block(width: 100%, fill: softy, inset: 8pt, radius: 2pt)[
      #set par(first-line-indent: 0pt, leading: 0.74em)
      #text(size: 9.2pt, weight: "bold", fill: teal)[伦理]
      #v(0.25em)
      #bl([该计划能显著改变相当比例受筛查者的自然史。始终问问自己能否对改变疾病进程做些什么；如果不能，筛查可能弊大于利。], [应有适合且可接受的筛查与诊断试验，以及可接受、有效的预防方法。])
    ],
  )
]

#exbox([示例：筛查], [
  一个筛查计划示例：在参赛前筛查中，用运动员心电图（ECG）在参赛前发现心脏问题#super[1]。
])

== 4.2　良好筛查试验的特征

筛查试验应当：

#glist(
  [*简单*——易于学习和操作。],
  [*快速*——实施迅速，结果可快速获得。],
  [*便宜*——良好的成本—效益比。],
  [*安全*——对参与者无害。],
  [*可接受*——对目标人群可接受。],
)

一项试验未必满足全部五项标准，但这应是一个目标。

#exbox([示例：心电图筛查], [
  #glist(
    [简单#super[2]：有培训计划教人如何成为心电图技师，医生和护士的临床培训中也包括这项技能。所有心脏病专科医生都能进行这项检查。],
    [快速#super[3]：包括连接和取下电极的时间在内，不到 10 分钟。结果通常在 24 小时内可获得。],
    [便宜：对于心脏问题风险高于低风险者，成本—效益比良好；对于低风险者成本—效益比差。还需要更多数据#super[4]，因为费用取决于保险，但通常低于 300 美元。],
    [安全：风险#super[5] 极小且罕见。],
    [可接受：无创性使筛查更容易被接受。],
  )
])

== 4.3　效度与信度

在筛查试验或测量方面，我们关注效度和信度。*内部效度*是准确性，描述测量工具给出真实测量的能力。只有当存在一种公认的、独立的确认试验测量的方法时，才能评估内部效度。这种公认且独立的方法称为*金标准*。*信度*是精确性，描述测量工具在重复试验中给出一致结果的能力。当我们测量这些重复测量的信度时，我们寻找的是同一个人在多次场合重复测量之间的一致程度。

在图 4.1 中，我们看到关于精确性（信度）和准确性（效度）的信息。在“视觉表示”一列下，我们看到四个飞镖靶。我们的第一行“精确性”包含两个靶。在每个靶中，飞镖都投在一起，反复命中同一位置——投得很精确。第二行“准确性”中还有两个靶。第一个靶中，飞镖不仅投得精确，而且准确地投中了靶心。这直观地展示了我们希望研究达到的状态：既精确又准确。最后一个靶展示了飞镖既不落在同一个地方（不精确），也不落在靶心（不准确）的例子。这直观展示的正是我们不希望研究发生的情况。

#figt("4.1", [精确性与准确性], block(width: 100%)[
  #set text(size: 7.5pt)
  #table(
    columns: (13%, 30%, 33%, 24%),
    align: (left + top, left + top, left + top, center + top),
    stroke: tstroke-full,
    inset: (x: 4pt, y: 4pt),
    table.header(thl([记忆法]), thl([它是什么]), thl([需要记住]), thl([视觉表示])),
    [*精确性*], [精确性＝信度、可重复性], bl([试验的一致性与可重复性], [试验中没有随机变异], [随机误差降低试验的精确性], [精确性↑ → 标准差↓], [精确性↑ → 统计功效（1−β）↑]),
    [], [], [], grid(columns: (1fr, 1fr), column-gutter: 0.4em,
      dartboard(((0.42, 0.38), (0.50, 0.30), (0.35, 0.28), (0.46, 0.20), (0.28, 0.36))),
      dartboard(((-0.4, -0.32), (-0.3, -0.25), (-0.35, -0.42), (-0.22, -0.36), (-0.45, -0.20))),
    ),
    [*准确性*], [准确性＝效度], bl([试验结果与真实值的接近程度], [试验中没有系统误差], [系统误差降低试验的准确性]),
    [], [], [], grid(columns: (1fr, 1fr), column-gutter: 0.4em,
      dartboard(((0.04, 0.03), (-0.03, 0.02), (0.02, -0.04), (-0.02, -0.02), (0.01, 0.05))),
      dartboard(((0.55, 0.50), (-0.55, 0.45), (0.50, -0.50), (-0.48, -0.52), (0.05, 0.72))),
    ),
  )
])

哪些因素会导致测量不可靠或无效？

*测量偏倚*是指由有缺陷的测量装置引入的恒定误差。这往往会降低测量的信度。一个例子是校准错误的血压计。

*光环效应*是指观察者对被测个体特征的知觉对观察结果的影响。这包括观察者对先前某次发现的回忆或知识所产生的影响。例如，医疗提供者可能根据自己对患者特征的看法，以某种特定方式评价患者的性行为，而没有获得关于当前或过去性行为的具体信息。

*社会期许*是指回答者以符合社会期望规范的方式回答问题。例如，十几岁男孩在关于性行为的筛查访谈中夸大性活动频率，因为这在同伴群体中可能被视为社会期许或很酷。

== 4.4　测量效度与信度

当我们想测量一种测量工具（包括筛查试验）的效度时，我们使用四种不同的测量：敏感性、特异性、阳性预测值和阴性预测值。计算这些测量时，使用表格会很有帮助。这个表格类似于第 3 章中的 2×2 表。在图 4.2 和图 4.3 中，列表示金标准提供的结果，行表示新（或比较）试验提供的结果。表格本身帮助我们计算试验表现如何。

如果一个人患病（图 4.4），我们的目标是试验能正确告诉我们这一点。试验表现越好，我们的敏感性就越高（定义见下）。试验越好，我们就越确定如果某人检测阴性就没有患病，因此我们说高敏感性有助于*排除*疾病。我们同时希望试验能正确告诉我们某人没有患病。试验在这方面的表现越好，我们说特异性越高。特异性越高，我们就越觉得如果某人检测阳性就可以*纳入*疾病。我们必须平衡这两项，以制定最佳试验，但如下文所述，有时我们牺牲一项来改善另一项。

#figt("4.2", [四格（2×2）表], block(width: 100%)[
  #set text(size: 7.6pt)
  #table(
    columns: (16%, 21%, 21%, 20%, 22%),
    align: center + horizon,
    stroke: tstroke-full,
    inset: (x: 3.5pt, y: 3pt),
    table.cell(colspan: 5, fill: c-soft, text(size: 7.8pt, weight: "bold", fill: c-main-d)[金标准判定的患病情况]),
    [], hcell([患病（有）]), hcell([无病（无）]), hcell([合计]), [],
    lcell([试验阳性]), ccell([A], colA), ccell([B], colB), tcell([A＋B]), [PV（+）＝$A\/(A+B)$],
    lcell([试验阴性]), ccell([C], colC), ccell([D], colD), tcell([C＋D]), [PV（−）＝$D\/(C+D)$],
    [*合计*], tcell([A＋C]), tcell([B＋D]), tcell([A＋B＋C＋D]), [],
    table.cell(colspan: 2, fill: c-soft2, text(size: 7.6pt)[敏感性＝$A\/(A+C)$]), table.cell(colspan: 2, fill: c-soft2, text(size: 7.6pt)[特异性＝$D\/(B+D)$]), [],
  )
])

#figt("4.3", [简化表], block(width: 100%)[
  #set text(size: 7.6pt)
  #table(
    columns: (16%, 21%, 21%, 20%, 22%),
    align: center + horizon,
    stroke: tstroke-full,
    inset: (x: 3.5pt, y: 3pt),
    [], hcell([患病（+）]), hcell([无病（−）]), hcell([合计]), [],
    lcell([试验（+）]), ccell([真阳性 TP], colA, size: 8pt), ccell([假阳性 FP], colB, size: 8pt), tcell([TP＋FP]), [PV（+）＝$"TP"\/("TP"+"FP")$],
    lcell([试验（−）]), ccell([假阴性 FN], colC, size: 8pt), ccell([真阴性 TN], colD, size: 8pt), tcell([FN＋TN]), [PV（−）＝$"TN"\/("TN"+"FN")$],
    table.cell(colspan: 2, fill: c-soft2, text(size: 7.6pt)[敏感性＝$"TP"\/("TP"+"FN")$]), table.cell(colspan: 2, fill: c-soft2, text(size: 7.6pt)[特异性＝$"TN"\/("TN"+"FP")$]), [],
    table.cell(colspan: 5, fill: c-soft2, text(size: 7.5pt)[患病率＝$("TP"+"FN")\/("TP"+"FN"+"FP"+"TN")$]),
  )
])

#figt("4.4", [敏感性与特异性], block(width: 100%)[
  #set par(first-line-indent: 0pt)
  #set text(size: 8pt)
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em,
    block(width: 100%, fill: rgb("#eef4f6"), inset: 8pt, radius: 2pt)[
      #text(weight: "bold", fill: teal)[患有该病症的所有个体]
      #v(0.35em)
      #grid(columns: (60%, 40%), column-gutter: 0.2em,
        block(width: 100%, fill: colA, inset: 6pt, align(center)[#text(fill: white, weight: "bold")[真阳性 TP]]),
        block(width: 100%, fill: colC, inset: 6pt, align(center)[#text(fill: white, weight: "bold")[假阴性 FN]]),
      )
    ],
    block(width: 100%, fill: rgb("#f4f8f4"), inset: 8pt, radius: 2pt)[
      #text(weight: "bold", fill: teal)[未患该病症的所有个体]
      #v(0.35em)
      #grid(columns: (40%, 60%), column-gutter: 0.2em,
        block(width: 100%, fill: colB, inset: 6pt, align(center)[#text(fill: white, weight: "bold")[假阳性 FP]]),
        block(width: 100%, fill: colD, inset: 6pt, align(center)[#text(fill: white, weight: "bold")[真阴性 TN]]),
      )
    ],
  )
  #v(0.4em)
  #formula[$ "敏感性" = frac("真阳性", "真阳性" + "假阴性") \ \ \ "特异性" = frac("真阴性", "真阴性" + "假阳性") $]
  #v(0.2em)
  #align(center)[#text(size: 7.4pt, fill: luma(80))[真阳性与假阴性构成每一个患病者；真阴性与假阳性构成每一个未患病者。]]
])

#figt("4.5", [效度试验的性质], table(
  columns: (18%, 41%, 41%),
  align: (left + top, left + top, left + top),
  stroke: tstroke-full,
  inset: (x: 5pt, y: 4pt),
  table.header(thl[指标], thl[定义], thl[计算]),
  tc[敏感性（真阳性率）], tc[筛查试验识别为阳性的结果中真正为阳性的百分比。该数字越高，我们正确识别为有结局的人越多。], tc[真阳性数（TP）除以根据金标准所有阳性试验（TP＋FN）。],
  tc[特异性（真阴性率）], tc[筛查试验识别为阴性的结果中真正为阴性的百分比。该数字越高，我们正确识别为无结局的人越多。], tc[真阴性数（TN）除以根据金标准所有阴性试验（FP＋TN）。],
  tc[阳性预测值（PPV）], tc[筛查试验阳性结果中为真阳性（TP）的百分比。], tc[TP 数除以根据筛查试验所有阳性试验（TP＋FP）。],
  tc[阴性预测值（NPV）], tc[筛查试验阴性结果中为真阴性（TN）的百分比。], tc[TN 数除以根据筛查试验所有阴性试验（FN＋TN）。],
))

敏感性和特异性是试验的固定性质。它们让我们知道试验有多好。无论何时进行试验，敏感性和特异性都始终相同。

#figcetz("4.6", [敏感性与特异性的优化], canvas({
  import draw: *
  let x0 = 0.8
  let y0 = 0.35
  let w = 9.6
  let h = 3.0
  draw.line((x0, y0), (x0 + w, y0), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.35, fill: ink))
  draw.line((x0, y0), (x0, y0 + h), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.35, fill: ink))
  // 两条钟形曲线：无病（左，蓝）与有病（右，红）
  let gauss(mu, sig, x) = calc.exp(-0.5 * ((x - mu) / sig) * ((x - mu) / sig))
  let pts1 = range(0, 61).map(k => {
    let x = k / 60 * 10
    (x0 + x / 10 * w, y0 + gauss(3.6, 0.85, x) * h * 0.88)
  })
  let pts2 = range(0, 61).map(k => {
    let x = k / 60 * 10
    (x0 + x / 10 * w, y0 + gauss(6.4, 0.95, x) * h * 0.88)
  })
  draw.line(..pts1, stroke: 1.2pt + rgb("#2b6ca3"))
  draw.line(..pts2, stroke: 1.2pt + rgb("#b23a3a"))
  // 阈值虚线（左右移动）
  draw.line((x0 + 4.15 / 10 * w, y0), (x0 + 4.15 / 10 * w, y0 + h * 0.95), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  draw.content((x0 + 4.15 / 10 * w, y0 + h + 0.25), text(size: 7pt, weight: "bold")[最佳平衡点])
  draw.content((x0 + 2.0, y0 + h * 0.72), text(size: 7.4pt, fill: rgb("#2b6ca3"))[无病者（阴性）])
  draw.content((x0 + 7.9, y0 + h * 0.72), text(size: 7.4pt, fill: rgb("#b23a3a"))[有病者（阳性）])
  // 左右移动方向注解
  draw.content((x0 + 2.2, y0 - 0.55), box(width: 4.0cm, align(center, text(size: 6.8pt)[向左移：敏感性↑、特异性↓；更多假阳性，但更善于排除疾病])), anchor: "center")
  draw.content((x0 + 7.6, y0 - 0.55), box(width: 4.0cm, align(center, text(size: 6.8pt)[向右移：特异性↑、敏感性↓；更善于纳入疾病])), anchor: "center")
  draw.content((x0 + w / 2, y0 - 1.05), text(size: 7.6pt)[检验值 / 生物标志水平 →])
}), width: 94%)

观察图 4.6，有两条钟形曲线：一条是无病患者（阴性），一条是有病患者（阳性）。黑色虚线表示敏感性与特异性的最佳平衡点——两者都不是 100%，但我们把假阳性和假阴性的数量都降到了最低。如果将该虚线向左移动，我们在牺牲特异性的同时增加了识别出的阳性病例数（敏感性提高）。假阳性更多了，但我们也更善于排除疾病。如果面对 HIV 或癌症这样后果严重的疾病，我们希望试验具有非常高的敏感性，因为不想漏掉任何可能病例。这确实意味着一些人会得到假阳性，因此最好有第二种试验来验证。对于 HIV，人们常先做快速检测，若阳性，再进行确证性血液检测。

#keybox([SnNOUT], [当高*敏感*性试验为*阴性*时，可以*排除*疾病（Sensitive → Negative → rule OUT）。])

如果将虚线向右移动，我们以牺牲敏感性为代价提高特异性。筛查试验的特异性应当高，但这可能取决于你能否承受大量误诊。如果某种疾病的污名较低或治疗相当温和，误诊对人群来说更容易接受。例如，如果你告诉一名腿骨折的患者没有骨折，可能造成伤害，这是不可接受的；但如果你告诉一名手指并未骨折的患者需要夹板固定，伤害可能很小：你可以核实它其实没有骨折，然后拆除夹板。高特异性试验善于*纳入*疾病。

#keybox([SpPIN], [当高*特异*性试验为*阳性*时，可以*纳入*疾病（Specific → Positive → rule IN）。])

敏感性和特异性是固定的，而 PPV 和 NPV 则随被检测人群中的疾病患病率而变化。PPV 和 NPV 让我们知道如何解释患者的检测结果。

#glist(
  [如果疾病患病率高，PPV 高而 NPV 低。],
  [如果疾病患病率低（罕见病），PPV 低而 NPV 高。],
)

除了敏感性和特异性之外，了解某种检测结果在有病者中比无病者中更可能出现的程度也很重要。这称为*似然比*（图 4.7）。我们可以计算有病者检测阳性的可能性与无病者相比（LR+），以及有病者检测阴性的可能性与无病者相比（LR−）。LR+ 大于 10 表明试验高度特异（非常善于识别阴性），而 LR− 值小于 0.1 表明试验高度敏感（非常善于识别阳性）。这在临床决策中非常重要#super[6]。

#figt("4.7", [似然比], block(width: 100%, fill: c-soft2, inset: 9pt, radius: 2pt)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #set text(size: 8.8pt)
  *LR（+）*＝有病者阳性结果的概率 / 无病者阳性结果的概率＝敏感性 /（1−特异性）＝TP 率 / FP 率。若 LR（+）＞10，提示高度特异的试验。
  #v(0.45em)
  *LR（−）*＝有病者阴性结果的概率 / 无病者阴性结果的概率＝（1−敏感性）/ 特异性＝FN 率 / TN 率。若 LR（−）＜0.1，提示高度敏感的试验。
])

#keybox([延伸阅读], [
  SpPIN 和 SnNOUT 是记住如何纳入或排除疾病的绝佳记忆法，但在现实中应用它们有一些需要注意之处。Pewsner 等人的这篇文章说明了应用这些原则时应多么谨慎#super[7]。
])

如何提高敏感性和特异性？

#glist(
  [重新培训进行测量的人员。这能减少需要人工评估的试验中的错误分类。],
  [重新校准筛查仪器。这能减少秤等工具的不精确。],
  [使用不同的试验。],
  [使用不止一种试验。],
  [使用视觉辅助工具帮助参与者选择适合他们的答案。],
)

图 4.8 展示了视觉辅助工具的例子，这些工具在尝试测量患者反应时更有用，因为它们消除了疼痛等主观主题造成的一些变异性。

#figimg("4.8", [改进的视觉辅助工具示例], "figures/fig4_8.svg", width: 64%)

除了从计算角度思考外，了解为什么假阳性和假阴性在临床医学中很重要也很关键。在图 4.9 中，我们看到两张 X 光片。一张没有骨骼畸形。如果我们告诉该患者腿骨折了，就犯了所谓的 I 型错误（假阳性）。我们需要改进阅读 X 光片的方式以停止犯这类错误，或者需要更换读片者来避免这个错误。第二张图像中有骨骼畸形。如果我们告诉该患者腿没有骨折，就犯了所谓的 II 型错误（假阴性）。虽然我们用来提高避免 I 型错误机会的方法，与在这种情况下避免 II 型错误可能使用的方法相同，但这里错误的结果会更严重：患者明显腿骨折了，而我们却会延误治疗。患者可能对执业者失去信任，或者更糟，遭受进一步损害。

#figimg("4.9", [假阳性与假阴性的重要性], "figures/fig4_9.png", width: 60%)

#exbox([示例：ImPACT 评估的 PPV 与 NPV#super[8]], [
  如果我们想看到一个 PPV 和 NPV 在临床医学中如何使用的真实例子，可以看看 ImPACT（即时脑震荡后评估与认知测试）工具。该工具用于帮助识别运动员受伤后是否存在脑震荡后异常。这个工具在防止运动员过早重返赛场的武器库中重要吗？

  在一项纳入 122 名被诊断脑震荡的运动员和 70 名近期无脑震荡的运动员的研究中：

  #glist(
    [症状可靠增加的运动员中有 93% 实际患有脑震荡（PPV）],
    [症状没有可靠增加的运动员中有 1% 患有脑震荡（NPV 59%）],
  )

  你会如何解释这些数字？

  #keybox([延伸阅读], [
    2020 年 RT-PCR 在医院环境中检测 SARS-CoV-2 的表现如何？#super[9]

    King-Devick 测试在识别大学运动员脑震荡方面表现如何？#super[10]
  ])
])

== 4.5　筛查中的偏倚来源

筛查中有几种偏倚来源。*领先时间偏倚*是认为通过筛查发现的病例生存期更长，因为疾病被早期识别。*病程偏倚*（length bias）与癌症筛查尤其相关，因为通过筛查发现的肿瘤生长较慢、预后较好。*选择偏倚*是我们在选择谁进入研究时犯的错误。由于有动机的参与者（如既往有损伤史者）与拒绝参与者（如从未受伤者）患病概率不同，我们就会得到有偏倚的研究结果。

#figt("4.10", [筛查中的偏倚来源], block(width: 100%)[
  #set text(size: 7.4pt)
  #table(
    columns: (12%, 24%, 29%, 35%),
    align: (left + top, left + top, left + top, left + top),
    stroke: tstroke-full,
    inset: (x: 4pt, y: 3.5pt),
    table.header(thl[类型]), thl([定义]), thl([示例]), thl([减少偏倚的策略]),
    [*选择偏倚*], [错误地选择了研究人群，导致研究组不具代表性。], [有家族史的男女比无家族史者更可能自愿参加乳腺癌研究。这两组风险水平不同。], bl([随机化], [在招募参与者的地点和方式上讲究策略], [确保研究人群能代表你想推断的群体，即使这意味着拒绝一些志愿者], [示例：选择有家族史和无家族史的患者，并将家族史纳入研究，观察它对答案的影响]),
    [*领先时间偏倚*], [早期发现疾病看起来比未早期诊断者生存期更长。], [两名患者均于 68 岁死于肺癌。一人 50 岁通过筛查诊断，另一人 65 岁开始出现症状。], bl([根据诊断时疾病严重程度调整生存时间], [示例：患者 A 诊断时为 1 期，患者 B 诊断时为 4 期。查明每位患者的生存时长是否与诊断分期相符]),
    [*病程偏倚*], [如果疾病潜伏期较长，筛查就更有效；如果疾病潜伏期短，筛查效果较差。], [在你的诊所接受治疗的患者中，生长缓慢的肿瘤占多数，因此你高估了罕见快速生长肿瘤患者的生存时长。], bl([将患者随机化，以确定筛查者与未筛查者的生存时长], [示例：诊所中一半患者被随机分配接受肿瘤筛查，另一半不接受。计算两组生存时间，找出差异并调整预测]),
  )
], breakable: true)

== 4.6　疾病的自然史

使用筛查试验的一个主要原因是比不使用试验更早地识别疾病。然而，只有当我们可以做些什么来改变疾病自然史时，筛查试验才真正有用。这意味着我们能否提高生存率、改变生活质量、更好地消除疾病或类似的事情。

在图 4.11 中，我们看到一名接受疾病筛查的患者与一名未接受筛查的患者的预期生存轨迹比较。两名患者的疾病起点相同（如 50 岁）。两人在 55 岁时都无症状，但其中一人在那时接受了筛查并获得阳性诊断，立即开始治疗。另一人在 60 岁出现症状并在此诊断。第一位患者有 5 年领先时间，意味着有更多时间尽量减少疾病影响或延缓其进展。两位患者都在 70 岁死亡。未筛查患者的生存时间为 5 年，即从诊断到死亡的时间；而接受筛查的患者生存时间为 10 年。在这个特定例子中，筛查并没有带来更长的生存，但它可能改善了患病期间的生活质量，因为我们有可能影响疾病的自然史（如延缓疾病、逆转病程）。由于两位患者实际上在同一时点患病并存活了相同时间，调整后的生存长度相同。若假定不是这样，就会犯领先时间偏倚。如果接受筛查的患者不是 70 岁死亡而是 75 岁死亡，那么该患者的生存确实会与未筛查患者不同。我们会对疾病自然史产生不同的影响：该患者存活更长，并有望比未筛查患者有更好的生活质量。两者都是筛查是个好主意的指标。

#figcetz("4.11", [疾病的自然史], canvas({
  import draw: *
  let x0 = 0.7
  let w = 11.8
  let t(y) = x0 + (y - 45) / 30 * w
  // 两条时间轴
  for yy in (3.3, 1.3) {
    draw.line((x0, yy), (x0 + w, yy), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.35, fill: ink))
    for yr in (50, 55, 60, 70, 75) {
      draw.line((t(yr), yy - 0.08), (t(yr), yy + 0.08), stroke: 0.6pt + ink)
      draw.content((t(yr), yy - 0.28), text(size: 6.6pt)[#yr 岁])
    }
  }
  draw.content((0.35, 4.55), box(width: 1.0cm, align(center, text(size: 7pt, weight: "bold", fill: teal)[接受筛查])), anchor: "center")
  draw.content((0.35, 2.55), box(width: 1.0cm, align(center, text(size: 7pt, weight: "bold", fill: teal)[未筛查])), anchor: "center")
  // 上方时间线
  draw.circle((t(50), 3.3), radius: 0.1, fill: ink, stroke: none)
  draw.content((t(50), 3.82), text(size: 6.8pt)[疾病开始])
  draw.circle((t(55), 3.3), radius: 0.1, fill: rgb("#2b6ca3"), stroke: none)
  draw.content((t(55), 4.15), text(size: 6.8pt, fill: rgb("#2b6ca3"))[筛查发现])
  draw.line((t(55), 3.55), (t(70), 3.55), stroke: 1.4pt + rgb("#2b6ca3"))
  draw.content((t(62.5), 3.9), text(size: 6.8pt, fill: rgb("#2b6ca3"))[生存 10 年])
  draw.circle((t(70), 3.3), radius: 0.1, fill: rgb("#b23a3a"), stroke: none)
  draw.content((t(70), 3.82), text(size: 6.8pt, fill: rgb("#b23a3a"))[死亡])
  // 下方时间线
  draw.circle((t(50), 1.3), radius: 0.1, fill: ink, stroke: none)
  draw.content((t(50), 1.82), text(size: 6.8pt)[疾病开始])
  draw.circle((t(60), 1.3), radius: 0.1, fill: rgb("#b46a1c"), stroke: none)
  draw.content((t(60), 1.82), text(size: 6.8pt, fill: rgb("#b46a1c"))[出现症状并诊断])
  draw.line((t(60), 1.55), (t(70), 1.55), stroke: 1.4pt + rgb("#b46a1c"))
  draw.content((t(65), 1.12), text(size: 6.8pt, fill: rgb("#b46a1c"))[生存 5 年])
  draw.circle((t(70), 1.3), radius: 0.1, fill: rgb("#b23a3a"), stroke: none)
  draw.content((t(70), 1.82), text(size: 6.8pt, fill: rgb("#b23a3a"))[死亡])
  // 领先时间括注
  draw.line((t(55), 2.65), (t(60), 2.65), stroke: (paint: ac, thickness: 0.9pt), mark: (start: "bar", end: "bar", scale: 0.35, fill: ac))
  draw.content((t(57.5), 2.95), text(size: 6.8pt, weight: "bold", fill: ac)[领先时间 5 年])
  draw.content((t(65), 5.08), text(size: 6.8pt, fill: luma(75))[两例均在 70 岁死亡：未经调整的“生存期”相差 5 年，但实际病程相同])
}), width: 96%)

== 图注说明

#figdesc("4.2", [表上方为根据金标准的患病情况（有或无）。表左侧为试验结果（阳性或阴性）。若有病且阳性为 A；若无病且阳性为 B；若有病且阴性为 C；若无病且阴性为 D。表中从左到右为 A、B，换行，C、D。表外为求合计的计算。表下方从左到右：合计、A+C、B+D，换行，敏感性＝A/(A+C)，特异性＝D/(B+D)。表右侧从上到下：合计、A+B、C+D。最右侧另有一列：预测值（+）＝A/(A+B)，预测值（−）＝D/(C+D)。总计：A+B+C+D。返回图 4.2。])

#figdesc("4.3", [表上方为患病（+）和患病（−）。表左侧为试验（+）和试验（−）。若患病（+）且试验（+）为真阳性；若患病（−）且试验（+）为假阳性；若患病（+）且试验（−）为假阴性；若患病（−）且试验（−）为真阴性。表外为求其他值的计算。表下方从左到右：敏感性＝TP/(TP+FN)，特异性＝TN/(TN+FP)。表右侧从上到下：预测值（+）＝TP/(TP+FP)，预测值（−）＝TN/(TN+FN)。患病率＝(TP+FN)/(TP+FN+FP+TN)。返回图 4.3。])

#figdesc("4.4", [真阳性和假阴性构成每一个患有该病症的人。真阴性和假阳性构成每一个未患该病症的人。敏感性＝真阳性/(真阳性+假阴性)。特异性＝真阴性/(真阴性+假阳性)。返回图 4.4。])

#figdesc("4.6", [两条重叠的钟形曲线分别代表特异性和敏感性。x 轴和 y 轴范围为 0—40。特异性钟形曲线（未患病个体）位于敏感性钟形曲线（患病个体）左侧。两条曲线略有重叠；重叠处是特异性与敏感性的最佳平衡。要提高敏感性，向左移动；要降低敏感性，向右移动。返回图 4.6。])

#figdesc("4.7", [似然比（+）＝有病者阳性结果的概率/无病者阳性结果的概率＝敏感性/(1−特异性)＝TP 率/FP 率。若 LR（+）＞10，提示高度特异的试验。似然比（−）＝有病者阴性结果的概率/无病者阴性结果的概率＝(1−敏感性)/特异性＝FN 率/TN 率。若 LR（−）＜0.1，提示高度敏感的试验。返回图 4.7。])

#figdesc("4.8", [半圆形彩虹色带，每种颜色代表疼痛量表上的一个点。从左到右：无痛（蓝）、烦人（绿）、不舒服（黄）、剧烈（粉）、难以忍受（红）。下方是另一个疼痛量表，由 5 个简单表情脸组成。从左到右：无痛（笑脸）、轻度（微笑脸）、中度（表情平静）、重度（悲伤脸）、非常严重（哭泣脸）。返回图 4.8。])

#figdesc("4.9", [左：I 型错误（假阳性）示例。图中腿没有骨折，却说“你的腿骨折了！”。右：II 型错误（假阴性）示例。图中腿骨折了，却说“你的腿没有骨折！”。返回图 4.9。])

#figdesc("4.11", [两条时间线。第一条：疾病开始后不久，通过筛查发现癌症。由于癌症早期通过筛查发现，患者感知的生存时间更长（领先时间更多）。第二条：疾病开始后经过更长时间，通过症状发现癌症。由于癌症较晚通过症状发现，患者感知的生存时间更短。领先时间：通过筛查发现癌症与通过症状发现癌症之间的时间差。返回图 4.11。])

== 图片来源

#figref("4.1", [精确性与准确性。Kindred Grey 绘图，2022。CC BY 4.0。表格数据依合理使用条款改编自 USMLE First Aid, Step 1。])
#figref("4.2", [四格（2×2）表。Kindred Grey，2022。CC BY 4.0。])
#figref("4.3", [简化表。Kindred Grey，2022。CC BY 4.0。])
#figref("4.4", [敏感性与特异性。Kindred Grey，2022。CC BY-SA 4.0。改编自 FeanDoe 的 Sensitivity and Specificity 1.01，来自 Wikimedia Commons（CC BY-SA 4.0）。])
#figref("4.5", [效度试验的性质。依合理使用条款改编自 USMLE First Aid, Step 1。])
#figref("4.6", [敏感性与特异性的优化。Kindred Grey，2022。CC BY 4.0。])
#figref("4.7", [似然比。Kindred Grey，2022。CC BY 4.0。])
#figref("4.8", [改进的视觉辅助工具示例。Kindred Grey，2022。CC BY 4.0。])
#figref("4.9", [假阳性与假阴性的重要性。Kindred Grey，2022。CC BY-SA 2.0。包含 Joe Goldberg 来自 Flickr 的 leg1（CC BY-SA 2.0）以及 Eric Schmuttenmaer 来自 Wikimedia Commons 的 Lower Leg Tib Fib Right x-ray 0000 no info（CC BY-SA 2.0）。])
#figref("4.10", [筛查中的偏倚来源。依合理使用条款改编自 USMLE First Aid, Step 1。])
#figref("4.11", [疾病的自然史。Kindred Grey，2022。CC BY 4.0。改编自 Mcstrother 的 Lead time bias，来自 Wikimedia Commons（CC BY 3.0）。])

== 注释

#reflist((
  [Myerburg RJ, Vetter VL. Electrocardiograms should be included in preparticipation screening of athletes. *Circulation*. 2007;116(22):2616–2626.],
  [Kligfield P, Gettes LS, Bailey JJ, et al. Recommendations for the standardization and interpretation of the electrocardiogram. *Circulation*. 2007;115(10):1306–1324.],
  [Cleveland Clinic. Electrocardiogram (EKG). https://my.clevelandclinic.org/health/diagnostics/16953-electrocardiogram-ekg. Published 2022. Accessed 17 September 2023.],
  [U.S. Preventive Services Task Force. Final Recommendation Statement. Cardiovascular disease risk: Screening With electrocardiography. https://www.uspreventiveservicestaskforce.org/uspstf/recommendation/cardiovascular-disease-risk-screening-with-electrocardiography. Published 2018. Accessed 17 September 2023.],
  [Johns Hopkins Medicine. Electrocardiogram. https://www.hopkinsmedicine.org/health/treatment-tests-and-therapies/electrocardiogram. Published 2023. Accessed 17 September 2023.],
  [Hayden SR, Brown MD. Likelihood ratio: A powerful tool for incorporating the results of a diagnostic test into clinical decisionmaking. *Ann Emerg Med*. 1999;33(5):575–580.],
  [Pewsner D, Battaglia M, Minder C, Marx A, Bucher HC, Egger M. Ruling a diagnosis in or out with “SpPIn” and “SnNOut”: A note of caution. *BMJ*. 2004;329(7459):209–213.],
  [Van Kampen DA, Lovell MR, Pardini JE, Collins MW, Fu FH. The “value added” of neurocognitive testing after sports-related concussion. *Am J Sports Med*. 2006;34(10):1630–1635.],
  [Brihn A, Chang J, K OY, et al. Diagnostic performance of an antigen test with RT-PCR for the detection of SARS-CoV-2 in a hospital setting—Los Angeles County, California, June–August 2020. *MMWR Morbidity and Mortality Weekly Report*. 2021;70(19):702–706.],
  [Le RK, Ortega JD, Chrisman SPD, et al. King-Devick sensitivity and specificity to concussion in collegiate athletes. *J Athl Train*. 2023;58(2):97–105.],
))
