// ============================================================
// 第 8 章插图(CeTZ 重绘部分)
// ============================================================
#import "common.typ": *

// ---------- 图 8.6 FGAM 制造工作流程 ----------
#let fig-8-6() = canvas(length: 0.92cm, {
  let steps = (
    ([几何与材料成分], [设计与建模\ CAD/CAE]),
    ([材料–产品–制造], [材料描述\ 产品描述\ 制造描述]),
    ([增材制造], [文件传输\ 设备设置\ 成形过程]),
    ([后处理], [表面与精度\ 力学性能]),
    ([最终产品], [质量保证\ 验证与检验]),
  )
  let w = 2.35
  let h = 2.5
  let gap = 0.5
  for (i, s) in steps.enumerate() {
    let x = 0.1 + i * (w + gap)
    draw.rect((x, 0.7), (x + w, 0.7 + h), fill: rgb("#eaf1f7"), stroke: 0.7pt + rgb("#1e4d7b"), radius: 0.1)
    draw.rect((x, 0.7 + h - 0.62), (x + w, 0.7 + h), fill: rgb("#1e4d7b"), stroke: none, radius: 0.1)
    lbl(x + w / 2, 0.7 + h - 0.31, [步骤 #(i + 1)], size: 7pt, fill: white)
    lbl(x + w / 2, 0.7 + h - 1.05, s.at(0), size: 7.6pt)
    lbl(x + w / 2, 0.7 + h - 1.75, s.at(1), size: 6.6pt, fill: rgb("#3a4a5a"))
    if i < 4 {
      arr((x + w + 0.04, 0.7 + h / 2), (x + w + gap - 0.04, 0.7 + h / 2), stroke: 0.9pt + rgb("#1e4d7b"), scale: 0.42)
    }
  }
})
