// =====================================================================
// 图 4.46 —— 压电传感器数据可视化、工具链与基于本体的信息模型
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-46.png（910×832 px）
// 上：可视化（比较总数/确认率/冲突率图例；压电力传感器、小型柱状图与张拉整体塔）；
// 中：Matlab、Visual Studio、NX 之间的双向数据交换；
// 下：信息模型（传感器系统元数据 + Sensor/Models/PhysicalSensor 等本体类图）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 910
#set page(width: 14cm, height: 832 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#8c8c8c")

// 圆角主框
#let rbox(x0, y0, x1, y1, r: 20) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: white, stroke: 1.0pt + c-ink)
}

// 图例纹样（交叉网格/斜线）
#let hatch-cross(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + c-ink)
  for k in range(7) {
    let t = k / 6
    draw.line(P(x0 + t * (x1 - x0), y0), P(x0 + t * (x1 - x0), y1), stroke: 0.5pt + c-gray)
    draw.line(P(x0, y0 + t * (y1 - y0)), P(x1, y0 + t * (y1 - y0)), stroke: 0.5pt + c-gray)
  }
}
#let hatch-diag(x0, y0, x1, y1, n: 6) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + c-ink)
  for k in range(n + 2) {
    let x = x0 + (x1 - x0) * (k - 1) / n
    let xa = calc.max(x0, x)
    let ya = y0 + (xa - x)
    let xb = calc.min(x1, x + (y1 - y0))
    let yb = y0 + (xb - x)
    draw.line(P(xa, ya), P(xb, yb), stroke: 0.5pt + c-gray)
  }
}

// 本体类图小框：标题 + 若干属性行
#let cls(x0, y0, x1, y1, title, attrs, italic: false) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + c-ink)
  let ts = if title.len() > 12 { 4.3pt } else if title.len() > 9 { 4.6pt } else { 5pt }
  draw.content(P((x0 + x1) / 2, y0 + 9), text(size: ts, style: if italic { "italic" } else { "normal" })[#title], anchor: "center")
  for (i, a) in attrs.enumerate() {
    draw.content(P(x0 + 3, y0 + 18 + i * 9), text(size: 4.2pt, fill: rgb("#333333"))[#a], anchor: "west")
  }
}

#canvas({
  draw.rect(P(0, 0), P(910, 832), fill: white, stroke: none)

  // ===================== 上：可视化 =====================
  rbox(15, 14, 882, 290)
  draw.content(P(34, 68), text(size: 13pt)[可视化], anchor: "west")
  // 图例
  hatch-cross(56, 96, 84, 124)
  draw.content(P(102, 110), text(size: 11pt)[比较总数], anchor: "west")
  hatch-diag(56, 133, 84, 161, n: 9)
  draw.content(P(102, 147), text(size: 11pt)[确认率（%）], anchor: "west")
  hatch-diag(56, 170, 84, 198, n: 4)
  draw.content(P(102, 184), text(size: 11pt)[冲突率（%）], anchor: "west")

  // 压电传感器局部放大圆
  draw.circle(P(555, 146), radius: 132 * u, fill: white, stroke: 1.0pt + c-ink)
  // 传感器：上下金属块 + 压电层堆叠 + 底座与引线
  draw.rect(P(500, 114), P(560, 131), fill: rgb("#d0d0d0"), stroke: 0.9pt + c-ink)
  draw.rect(P(506, 131), P(554, 197), fill: rgb("#b8b8b8"), stroke: 0.9pt + c-ink)
  for k in range(4) {
    draw.line(P(506, 145 + k * 13), P(554, 145 + k * 13), stroke: 0.7pt + c-ink)
  }
  draw.rect(P(500, 197), P(560, 214), fill: rgb("#d0d0d0"), stroke: 0.9pt + c-ink)
  draw.rect(P(508, 219), P(552, 232), fill: rgb("#bcbcbc"), stroke: 0.9pt + c-ink)
  draw.line(P(552, 224), P(575, 236), stroke: 2.2pt + rgb("#8a8a8a"))
  draw.line(P(552, 229), P(575, 244), stroke: 2.2pt + rgb("#8a8a8a"))
  draw.line(P(485, 150), P(500, 150), stroke: 0.9pt + c-ink)
  draw.line(P(560, 168), P(580, 168), stroke: 0.9pt + c-ink)
  // 标签（两行）与引线
  draw.content(P(530, 68), text(size: 9pt)[压电], anchor: "center")
  draw.content(P(530, 92), text(size: 9pt)[力传感器], anchor: "center")
  draw.line(..((505, 104), (510, 112), (502, 120)).map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + c-ink)
  // 小型柱状图
  draw.line(P(604, 122), P(604, 210), stroke: 0.9pt + c-ink)
  draw.line(P(604, 210), P(666, 210), stroke: 0.9pt + c-ink)
  let bars = ((610, 92, 1), (628, 52, 2), (646, 84, 3))
  for (bx, h, kind) in bars {
    if kind == 1 {
      hatch-cross(bx, 210 - h, bx + 13, 210)
    } else if kind == 2 {
      hatch-diag(bx, 210 - h, bx + 13, 210, n: 8)
    } else {
      hatch-diag(bx, 210 - h, bx + 13, 210, n: 4)
    }
  }
  // 小圆与大圆、塔顶的虚线连接
  draw.circle(P(704, 36), radius: 16 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.line(P(642, 44), P(688, 34), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2pt, 2pt)))
  draw.line(P(718, 40), P(756, 50), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2pt, 2pt)))

  // 张拉整体塔（与图 4.45 右侧结构对应，简化灰阶示意）
  let hub(x, y, r: 6) = draw.circle(P(x, y), radius: r * u, fill: rgb("#8f8f8f"), stroke: 0.8pt + c-ink)
  let top-hubs = ((780, 66), (820, 50), (856, 66))
  let mid-hubs = ((758, 126), (792, 104), (830, 104), (864, 126))
  let low-hubs = ((770, 186), (854, 186))
  // 拉索/杆件
  for (i, a) in top-hubs.enumerate() {
    for (j, b) in mid-hubs.enumerate() {
      if (i + 1 == j or i == j) {
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.8pt + rgb("#a0a0a0"))
      }
    }
  }
  for (i, a) in mid-hubs.enumerate() {
    for (j, b) in low-hubs.enumerate() {
      if (i + j >= 3 and i + j <= 4) {
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.8pt + rgb("#a0a0a0"))
      }
    }
  }
  // 中心立柱与主动弹簧阻尼器
  draw.line(P(820, 60), P(820, 196), stroke: 2.4pt + rgb("#9a9a9a"))
  draw.line(P(820, 196), P(820, 246), stroke: 3.0pt + rgb("#7a7a7a"))
  draw.rect(P(806, 232), P(834, 248), fill: rgb("#c0c0c0"), stroke: 0.9pt + c-ink)
  draw.rect(P(758, 258), P(868, 262), fill: rgb("#e0e0e0"), stroke: 0.8pt + c-ink)
  // 底部支座
  draw.line(..((748, 205), (868, 205), (868, 216), (748, 216)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#dcdcdc"), stroke: 0.9pt + c-ink)
  draw.line(P(794, 216), P(794, 246), stroke: 1.4pt + rgb("#8a8a8a"))
  draw.line(P(846, 216), P(846, 246), stroke: 1.4pt + rgb("#8a8a8a"))
  for p in top-hubs {
    hub(p.at(0), p.at(1))
  }
  for p in mid-hubs {
    hub(p.at(0), p.at(1))
  }
  for p in low-hubs {
    hub(p.at(0), p.at(1), r: 5)
  }
  draw.line(P(780, 66), P(820, 50), stroke: 2.0pt + rgb("#a0a0a0"))
  draw.line(P(820, 50), P(856, 66), stroke: 2.0pt + rgb("#a0a0a0"))
  draw.line(P(758, 126), P(792, 104), stroke: 2.0pt + rgb("#a0a0a0"))
  draw.line(P(792, 104), P(830, 104), stroke: 2.0pt + rgb("#a0a0a0"))
  draw.line(P(830, 104), P(864, 126), stroke: 2.0pt + rgb("#a0a0a0"))

  // 大向上箭头：中层 → 上层
  draw.line(P(455, 340), P(455, 300), stroke: 1.2pt + c-ink)
  draw.line(P(455, 290), P(437, 312), P(473, 312), close: true, fill: c-ink, stroke: none)

  // ===================== 中：工具链 =====================
  let smallbox(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), radius: 5 * u, fill: white, stroke: 1.0pt + c-ink)
  smallbox(38, 350, 286, 540)
  draw.content(P(62, 378), text(size: 13pt)[Matlab], anchor: "west")
  draw.content(P(58, 416), text(size: 10pt)[实现：数据], anchor: "west")
  draw.content(P(58, 446), text(size: 10pt)[评价、模型、], anchor: "west")
  draw.content(P(58, 476), text(size: 10pt)[误差传播], anchor: "west")

  smallbox(333, 350, 574, 540)
  draw.content(P(356, 378), text(size: 13pt)[Visual Studio], anchor: "west")
  draw.content(P(352, 416), text(size: 10pt)[接口：], anchor: "west")
  draw.content(P(352, 446), text(size: 10pt)[数据诱发冲突], anchor: "west")
  draw.content(P(352, 476), text(size: 10pt)[的可视化], anchor: "west")

  smallbox(618, 350, 872, 540)
  draw.content(P(642, 378), text(size: 13pt)[NX], anchor: "west")
  draw.content(P(638, 416), text(size: 10pt)[数字表示：], anchor: "west")
  draw.content(P(638, 446), text(size: 10pt)[技术系统与], anchor: "west")
  draw.content(P(638, 476), text(size: 10pt)[传感器系统], anchor: "west")

  // 双向水平箭头
  for (xa, xb) in ((290, 330), (578, 614)) {
    let y = 440
    draw.line(P(xa, y - 4), P(xb, y - 4), stroke: 1.0pt + c-ink)
    draw.line(P(xa, y + 4), P(xb, y + 4), stroke: 1.0pt + c-ink)
    draw.line(P(xb, y - 9), P(xb, y + 1), P(xb - 7, y - 4), close: true, fill: c-ink, stroke: none)
    draw.line(P(xa, y + 9), P(xa, y - 1), P(xa + 7, y + 4), close: true, fill: c-ink, stroke: none)
  }

  // 大向上箭头：下层 → 中层
  draw.line(P(455, 604), P(455, 560), stroke: 1.2pt + c-ink)
  draw.line(P(455, 550), P(437, 572), P(473, 572), close: true, fill: c-ink, stroke: none)

  // ===================== 下：信息模型 =====================
  rbox(15, 612, 882, 818)
  draw.content(P(34, 648), text(size: 13pt)[信息模型], anchor: "west")
  draw.content(P(32, 686), text(size: 10pt)[传感器系统元数据：位置、], anchor: "west")
  draw.content(P(32, 716), text(size: 10pt)[标定数据、参数、已知], anchor: "west")
  draw.content(P(32, 746), text(size: 10pt)[不确定性等], anchor: "west")

  // 本体类图（UML 小框）
  cls(430, 638, 532, 706, "DIPPRM / MAP3S_Z5SP", ("Name: string", "Location: string", "Position: string", "Comment: string"))
  cls(536, 616, 602, 664, "SeveralValues", ("Fox: double", "Foy: double", "Seq: double", "Fo: double"))
  cls(742, 630, 846, 726, "Sensor", ("Position: string", "Comment: string", "Name: string", "Picture: string", "Value: double"))
  cls(572, 690, 656, 748, "Models", ("Name: string", "Inputs: list", "Outputs: list", "Calculate()", "Validate()"))
  cls(430, 716, 532, 794, "PhysicalSensor", ("Name: string", "Location: string", "Position: string", "Comment: string", "Type: string"))
  cls(545, 752, 650, 774, "TimeDependentModels", ())
  cls(655, 752, 762, 774, "TimeIndependentModels", ())
  cls(398, 792, 500, 814, "rVariableParameter", (), italic: true)
  cls(506, 792, 610, 814, "rConstantParameter", (), italic: true)
  cls(760, 728, 830, 752, "rGaugeSensor", (), italic: true)
  cls(834, 728, 884, 752, "rNodeSensor", (), italic: true)
  cls(760, 762, 830, 786, "rCoilSensor", (), italic: true)
  cls(834, 762, 884, 786, "rRTDSensor", (), italic: true)

  // 类图连线
  for (a, b) in (
    ((532, 672), (572, 696)),    // DIPPRM → Models
    ((602, 636), (742, 652)),    // SeveralValues → Sensor
    ((602, 646), (742, 668)),    // SeveralValues → Sensor（第二连线）
    ((570, 650), (560, 752)),    // SeveralValues → TimeDependent
    ((590, 664), (690, 752)),    // SeveralValues → TimeIndependent
    ((532, 750), (572, 730)),    // PhysicalSensor → Models
    ((500, 803), (506, 803)),    // 参数类型相连
    ((600, 748), (600, 752)),    // Models → TimeDependent
    ((640, 748), (700, 752)),    // Models → TimeIndependent
    ((790, 726), (782, 728)),    // Sensor → rGaugeSensor
    ((825, 726), (845, 728)),    // Sensor → rNodeSensor
    ((808, 726), (790, 762)),    // Sensor → rCoilSensor
    ((836, 726), (850, 762)),    // Sensor → rRTDSensor
  ) {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.6pt + c-ink)
  }
  draw.content(P(552, 688), text(size: 4.5pt)[1], anchor: "center")
  draw.content(P(670, 648), text(size: 4.5pt)[0..\*], anchor: "center")
  draw.content(P(690, 648), text(size: 4.5pt)[1], anchor: "center")
  draw.content(P(500, 760), text(size: 4.5pt)[1..\*], anchor: "center")
})
