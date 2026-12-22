// ============================================================
//  第 5 章插图
// ============================================================
#import "common.typ": *

// 简单的带框文字
#let gridbox(x, y, w, h, body, fill: white, size: 7pt) = {
  draw.rect((x, y), (x + w, y + h), fill: fill, stroke: 0.6pt + rgb("#3f5f9a"), radius: 0.05)
  draw.content((x + w / 2, y + h / 2), text(size: size, fill: ink, body), anchor: "center")
}

// 内联箭头 + 方框流程
#let wf-steps(steps, size: 7.2pt) = {
  let n = steps.len()
  let w = (15.2 - (n - 1) * 0.55) / n
  for (i, s) in steps.enumerate() {
    let x = 0.1 + i * (w + 0.55)
    gridbox(x, 0.55, w, 0.72, s, size: size)
    if i < n - 1 {
      arr((x + w + 0.07, 0.91), (x + w + 0.48, 0.91), stroke: 0.9pt + rgb("#3f5f9a"), scale: 0.34)
    }
  }
}

// ---------- 图 5.1 仿真工作流程 ----------
#let fig-5-1() = canvas(length: 0.72cm, {
  wf-steps(([几何定义], [离散化], [材料定义], [边界条件], [结果后处理]), size: 7.6pt)
})

// ---------- 图 5.5 成形过程仿真流程 ----------
#let fig-5-5() = canvas(length: 0.72cm, {
  wf-steps(([几何定义], [离散化], [材料定义], [成形工艺参数], [结果后处理]), size: 7.4pt)
})

// ---------- 图 5.9 非设计空间区域 ----------
#let fig-5-9() = canvas(length: 0.72cm, {
  draw.rect((0.4, 0.9), (9.4, 4.7), fill: rgb("#b9b9b9"), stroke: 0.5pt + luma(120))
  for c in ((1.7, 3.9), (1.7, 1.8), (8.0, 2.4)) {
    dot(c.at(0), c.at(1), r: 0.55, fill: rgb("#e23b2e"), stroke: none)
    dot(c.at(0), c.at(1), r: 0.28, fill: white, stroke: none)
  }
  draw.rect((10.5, 3.85), (10.85, 4.2), fill: rgb("#e23b2e"), stroke: none)
  lbl(11.4, 4.02, [非设计空间], size: 7.6pt, anchor: "west")
  draw.rect((10.5, 3.1), (10.85, 3.45), fill: rgb("#b9b9b9"), stroke: none)
  lbl(11.4, 3.27, [设计空间], size: 7.6pt, anchor: "west")
})

// ---------- 图 5.12 Altair Inspire 工作流程 ----------
#let fig-5-12() = canvas(length: 0.72cm, {
  let row1 = ([草绘或导入\ 零件/装配体], [定义紧固件、\ 接合与接触], [分析运动并\ 提取载荷], [指派材料\ 与载荷])
  let row2 = ([生成理想形状], [验证性能与\ 可制造性], [平滑结果], [导出几何并在\ CAD 中细化概念])
  let w = 3.35
  let gap = 0.5
  for (r, items) in (row1, row2).enumerate() {
    let y = if r == 0 { 2.2 } else { 0.35 }
    for (i, s) in items.enumerate() {
      let x = 0.1 + i * (w + gap)
      let fill = if r == 0 { rgb("#d6e6f5") } else { rgb("#d9d9d9") }
      draw.rect((x, y), (x + w, y + 0.95), fill: fill, stroke: 0.5pt + luma(170), radius: 0.03)
      draw.content((x + w / 2, y + 0.48), text(size: 7.4pt, fill: ink, s), anchor: "center")
      if i < 3 {
        arr((x + w + 0.05, y + 0.48), (x + w + gap - 0.05, y + 0.48), stroke: 0.8pt + rgb("#3f5f9a"), scale: 0.32)
      }
    }
  }
  lbl(7.55, 1.72, [Altair Inspire 工作流程], size: 8pt)
})
