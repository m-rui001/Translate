// 原图 fig5-3.png：Excel 的“设置单元格格式”对话框
#set page(width: 12cm, height: 12 * 495 / 512 * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.4pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 512
#let H = 495
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f2f2f2"), stroke: 0.6pt + luma(170))
  draw.content(P(256, 18), text(size: 8pt, weight: "bold", fill: luma(30), "设置单元格格式"), anchor: "center")
  // 标签页
  let tabs = ("数字", "对齐", "字体", "边框", "填充", "保护")
  for (i, t) in tabs.enumerate() {
    let x = 70 + i * 63
    draw.rect(P(x, 34), P(x + 58, 56), fill: if i == 0 { white } else { luma(225) }, stroke: 0.4pt + luma(170))
    draw.content(P(x + 29, 45), text(size: 6.2pt, fill: luma(35), t), anchor: "center")
  }
  // 分类列表
  draw.rect(P(22, 62), P(160, 390), fill: white, stroke: 0.6pt + luma(170))
  draw.content(P(30, 74), text(size: 6.2pt, fill: luma(50), "分类："), anchor: "west")
  let cats = ("常规", "数值", "货币", "会计专用", "日期", "时间", "百分比", "分数", "科学记数", "文本", "特殊", "自定义")
  for (i, c) in cats.enumerate() {
    let y = 98 + i * 19
    if i == 1 { draw.rect(P(24, y - 9), P(158, y + 9), fill: rgb("#217346"), stroke: none) }
    draw.content(P(32, y), text(size: 6.4pt, fill: if i == 1 { white } else { luma(35) }, c), anchor: "west")
  }
  // 示例
  draw.content(P(180, 76), text(size: 6.2pt, fill: luma(50), "示例"), anchor: "west")
  draw.rect(P(180, 86), P(492, 120), fill: white, stroke: 0.5pt + luma(190))
  draw.content(P(190, 103), text(size: 7pt, fill: luma(35), "DIS_LAKE"), anchor: "west")
  // 小数位数
  draw.content(P(180, 148), text(size: 6.2pt, fill: luma(45), "小数位数："), anchor: "west")
  draw.rect(P(256, 136), P(300, 158), fill: white, stroke: 0.5pt + luma(180))
  draw.content(P(266, 147), text(size: 6.6pt, fill: luma(30), "2"), anchor: "west")
  draw.rect(P(302, 136), P(316, 158), fill: rgb("#eeeeee"), stroke: 0.5pt + luma(180))
  draw.content(P(309, 147), text(size: 5.5pt, fill: luma(50), "▴"), anchor: "center")
  draw.rect(P(180, 172), P(192, 184), fill: white, stroke: 0.6pt + luma(150))
  draw.content(P(198, 178), text(size: 6.2pt, fill: luma(45), "使用千位分隔符 (,)"), anchor: "west")
  // 负数
  draw.content(P(180, 214), text(size: 6.2pt, fill: luma(45), "负数："), anchor: "west")
  draw.rect(P(180, 226), P(492, 344), fill: white, stroke: 0.5pt + luma(190))
  let negs = (("-1234.10", luma(30), true), ("1234.10", rgb("#c0392b"), false), ("-1234.10", luma(30), false), ("-1234.10", rgb("#c0392b"), false))
  for (i, (t, col, sel)) in negs.enumerate() {
    let y = 244 + i * 26
    if sel { draw.rect(P(184, y - 11), P(488, y + 11), fill: rgb("#cde8d6"), stroke: none) }
    draw.content(P(194, y), text(size: 6.8pt, fill: col, t), anchor: "west")
  }
  // 底部说明与按钮
  draw.content(P(26, 440), text(size: 6pt, fill: luma(50), "数字用于数字的常规显示；货币和会计专用提供专用格式。"), anchor: "west")
  draw.rect(P(370, 462), P(432, 486), fill: white, stroke: 0.6pt + luma(160))
  draw.content(P(401, 474), text(size: 6.4pt, fill: luma(40), "取消"), anchor: "center")
  draw.rect(P(442, 462), P(500, 486), fill: rgb("#217346"), stroke: none)
  draw.content(P(471, 474), text(size: 6.4pt, fill: white, "确定"), anchor: "center")
})
