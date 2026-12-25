// 原图 fig4-5.png：macOS Finder 偏好设置中勾选“显示所有文件名扩展名”
#set page(width: 11cm, height: 11 * 521 / 517 * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 7.2pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 517
#let H = 521
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f5f5f5"), stroke: 0.6pt + luma(170))
  // 标题栏
  draw.circle(P(18, 15), radius: 5 * u, fill: rgb("#ec6a5e"), stroke: none)
  draw.circle(P(36, 15), radius: 5 * u, fill: rgb("#f4bf4f"), stroke: none)
  draw.circle(P(54, 15), radius: 5 * u, fill: rgb("#61c554"), stroke: none)
  draw.content(P(258, 18), text(size: 8pt, fill: luma(50), "Finder 偏好设置"), anchor: "center")
  // 标签页
  let tabs = ("通用", "标签", "边栏", "高级")
  for (i, t) in tabs.enumerate() {
    let x = 92 + i * 86
    draw.content(P(x, 62), text(size: 8pt, fill: luma(50), t), anchor: "center")
    if i == 0 { draw.line(P(x - 32, 76), P(x + 32, 76), stroke: 1.4pt + luma(140)) }
  }
  draw.line(P(60, 78), P(457, 78), stroke: 0.6pt + luma(200))

  // 通用面板：显示所有文件名扩展名（已勾选）
  draw.rect(P(64, 104), P(452, 154), fill: white, stroke: 0.5pt + luma(210))
  draw.rect(P(80, 120), P(94, 134), radius: 2 * u, fill: rgb("#2f7fd4"), stroke: none)
  draw.line(P(84, 127), P(88, 131), P(93, 123), stroke: 1.3pt + white)
  draw.content(P(108, 127), text(size: 8.4pt, fill: luma(30), "显示所有文件名扩展名"), anchor: "west")

  draw.content(P(76, 176), text(size: 8pt, fill: luma(50), "新 Finder 窗口显示："), anchor: "west")
  draw.rect(P(64, 192), P(452, 260), fill: white, stroke: 0.5pt + luma(210))
  for (i, t) in ("个人收藏", "桌面", "文稿").enumerate() {
    draw.circle(P(88, 208 + i * 18), radius: 4.5 * u, fill: if i == 0 { rgb("#2f7fd4") } else { white }, stroke: 0.8pt + luma(130))
    draw.content(P(102, 208 + i * 18), text(size: 8pt, fill: luma(35), t), anchor: "west")
  }

  draw.content(P(76, 286), text(size: 8pt, fill: luma(50), "在桌面上显示这些项目："), anchor: "west")
  draw.rect(P(64, 300), P(452, 370), fill: white, stroke: 0.5pt + luma(210))
  for (i, t) in ("硬盘", "外置磁盘", "CD、DVD 和 iPod").enumerate() {
    draw.rect(P(82, 312 + i * 18), P(92, 322 + i * 18), radius: 1.5 * u, fill: if i < 2 { rgb("#2f7fd4") } else { white }, stroke: 0.8pt + luma(130))
    draw.content(P(102, 317 + i * 18), text(size: 8pt, fill: luma(35), t), anchor: "west")
  }

  // 底部按钮
  draw.rect(P(60, 466), P(97, 482), fill: rgb("#d7d7d7"), stroke: none)
  draw.content(P(78.5, 474), text(size: 6.6pt, fill: luma(50), "帮助"), anchor: "center")
})
