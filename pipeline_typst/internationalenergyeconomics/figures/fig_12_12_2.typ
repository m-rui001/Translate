// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
// 图 12.2：平准化度电成本（LCOE）定义公式
// 原图 757×76 px；使用 Typst 数学公式排版
// ============================================================
#set page(width: 16cm, height: 1.61cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt)
#canvas(length: 16cm / 757, {
  draw.rect((0, 0), (757, -76), fill: white, stroke: none)
  draw.content((378, -38), text(size: 14pt, $ "平准化度电成本" = frac("发电成本（项目寿命期内资本与运维）", "总发电量"). $), anchor: "center")
})
