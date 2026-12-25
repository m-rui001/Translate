// 图 16.6 PCB 走线与电缆的平衡/非平衡组合（四种情况）及共模电压 VCM,max = 0.5*VDM
#import "./_kit.typ": *
#fig(488, 321, 12.0, u => {
  let blue = rgb("#2f6fb5")
  let orange = rgb("#d97706")
  let dk = rgb("#333333")
  let row(y, trace_bal: false, cable_bal: false, has_source: false) = {
    // PCB 板（灰色长条 + 蓝边）
    rect(u, 36, y + 16, 392, y + 34, fill: rgb("#e0e0e0"), stroke: 0.8pt + blue)
    ln(u, (36, y + 24), (392, y + 24), stroke: 2.0pt + rgb("#c8c8c8"))
    // 走线标签
    txt(u, 250, y + 10, if trace_bal { "PCB 走线 = 平衡" } else { "PCB 走线 = 不平衡" }, size: 8pt)
    arr(u, (288, y + 14), (318, y + 24), col: ink, t: 0.5pt, scale: 0.35)
    // 连接器（灰色方块）
    if not has_source {
      rect(u, 392, y + 4, 420, y + 20, fill: rgb("#8a8a8a"), stroke: 0.6pt + dk)
      rect(u, 420, y + 8, 430, y + 16, fill: rgb("#555555"), stroke: 0.5pt + dk)
    } else {
      // 交流源圆圈
      circ(u, 416, y + 8, 16, fill: white, stroke: 0.9pt + dk)
      txt(u, 416, y + 8, "~", size: 16pt)
      ln(u, (392, y + 20), (432, y + 20), stroke: 0.9pt + dk)
      // VCM 箭头
      ln(u, (406, y + 26), (456, y + 26), stroke: 1.0pt + dk, mark: (end: "stealth", scale: 0.4))
      txt(u, 434, y + 42, "$V_\"CM,max\" = 0.5*V_\"DM\"$", size: 7pt)
    }
    // 电缆
    if cable_bal {
      // 双绞线（两条波浪）
      let pts1 = range(0, 40).map(i => {
        let t = i / 39.0
        (434 + t * 52, y + 8 + 3.0 * calc.sin(t * 5 * calc.pi))
      })
      let pts2 = range(0, 40).map(i => {
        let t = i / 39.0
        (434 + t * 52, y + 8 - 3.0 * calc.sin(t * 5 * calc.pi))
      })
      curve(u, pts1, stroke: 1.0pt + blue)
      curve(u, pts2, stroke: 1.0pt + orange)
    } else {
      curve(u, ((434, y + 8), (456, y + 6), (474, y + 10), (486, y + 8)), stroke: 1.4pt + dk)
    }
    txt(u, 430, y - 10, if cable_bal { "电缆 = 平衡" } else { "电缆=不平衡" }, size: 8pt)
    arr(u, (456, y - 6), (446, y + 4), col: ink, t: 0.5pt, scale: 0.35)
  }
  row(4, trace_bal: false, cable_bal: false)
  row(84, trace_bal: true, cable_bal: true)
  row(168, trace_bal: true, cable_bal: false, has_source: true)
  row(256, trace_bal: false, cable_bal: true, has_source: true)
})
