// 图 A.4 如何在 Web 浏览器中创建 Jupyter notebook 文件：
// 点击 New 按钮后弹出的下拉菜单（Notebook / Python 3 / Other / Text File / Folder / Terminal），
// 背景为 Jupyter 文件列表界面（3D Objects / anaconda3 / Contacts / Desktop / Documents）。
#set page(width: 15cm, height: 4.01cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1168
#let Hpx = 312
#let u = 15cm / Wpx

#let c-line = rgb("#dcdcdc")
#let c-edge = rgb("#c9c9c9")
#let c-head = rgb("#eeeff0")
#let c-text = rgb("#333333")
#let c-link = rgb("#1b70ad")
#let c-btn = rgb("#fafafa")
#let c-logo = rgb("#f37726")
#let c-folder = rgb("#9aa4ad")
#let afont = ("Arial", "Noto Sans SC")

#let utxt(x, y, body, size: 5pt, fill: c-text, anchor: "west", weight: "regular") = {
  lbl(x, y, body, size: size, fill: fill, anchor: anchor, font: afont, weight: weight)
}

#let folder-icon(x, yc) = {
  box-rect(x, yc - 5.5, 5.5, 3, fill: c-folder, stroke-color: none)
  box-rect(x, yc - 3.5, 13, 9, fill: c-folder, stroke-color: none)
  box-rect(x + 0.8, yc - 2.6, 11.4, 7.2, fill: rgb("#aab3bb"), stroke-color: none)
}

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // ============ 顶部标题栏 ============
  seg(0, 39, 1168, 39, color: c-line, thick: 0.5pt)
  circ(25, 19, 10, fill: c-logo, stroke-color: none)
  circ(25, 14, 6.5, fill: white, stroke-color: none)
  circ(25, 17, 6.5, fill: c-logo, stroke-color: none)
  circ(25, 24.5, 6.5, fill: white, stroke-color: none)
  circ(25, 21.5, 6.5, fill: c-logo, stroke-color: none)
  utxt(44, 19, [jupyter], size: 7.4pt, fill: rgb("#555555"), weight: "bold")
  box-rect(1030, 4, 46, 29, fill: c-btn, stroke-color: c-edge, thick: 0.45pt, radius: 1.5)
  box-rect(1084, 4, 58, 29, fill: c-btn, stroke-color: c-edge, thick: 0.45pt, radius: 1.5)
  utxt(1053, 18.5, [退出], size: 5.6pt, anchor: "center")
  utxt(1113, 18.5, [注销], size: 5.6pt, anchor: "center")

  // ============ 标签栏 ============
  box-rect(3, 56, 66, 32, fill: white, stroke-color: c-line, thick: 0.5pt)
  seg(5, 88, 67, 88, color: white, thick: 1.2pt)
  utxt(37, 75, [文件], size: 6pt, anchor: "center")
  utxt(109, 75, [运行中], size: 6pt, anchor: "center", fill: c-link)
  utxt(191, 75, [集群], size: 6pt, anchor: "center", fill: c-link)
  seg(0, 88, 1168, 88, color: c-line, thick: 0.5pt)

  // ============ 操作栏 ============
  utxt(8, 112, [选择要操作的项目。], size: 5.9pt)
  // Upload 按钮
  box-rect(1019, 92, 50, 23, fill: c-btn, stroke-color: c-edge, thick: 0.45pt, radius: 1.5)
  utxt(1044, 103.5, [上传], size: 5.6pt, anchor: "center")
  // New 按钮（当前按下/悬停，灰色高亮）
  box-rect(1072, 92, 50, 23, fill: rgb("#dedede"), stroke-color: c-edge, thick: 0.45pt, radius: 1.5)
  utxt(1092, 103.5, [新建], size: 5.6pt, anchor: "center")
  poly(((1105, 100), (1113, 100), (1109, 105)), fill: c-text, stroke-color: none)
  // 刷新按钮
  box-rect(1127, 92, 22, 23, fill: c-btn, stroke-color: c-edge, thick: 0.45pt, radius: 1.5)
  utxt(1138, 103.5, [↻], size: 6.5pt, anchor: "center")

  // ============ 列标题 / 面包屑栏 ============
  box-rect(8, 131, 1152, 31, fill: c-head, stroke-color: none)
  seg(8, 131, 1160, 131, color: c-line, thick: 0.5pt)
  seg(8, 162, 1160, 162, color: c-line, thick: 0.5pt)
  seg(8, 131, 8, 162, color: c-line, thick: 0.5pt)
  seg(1160, 131, 1160, 162, color: c-line, thick: 0.5pt)
  box-rect(18, 139, 12.5, 12.5, fill: white, stroke-color: rgb("#c4c4c4"), thick: 0.45pt)
  utxt(36, 146, [0], size: 4.9pt)
  poly(((45, 145), (51, 145), (48, 150)), fill: rgb("#999999"), stroke-color: none)
  folder-icon(58, 146)
  utxt(82, 146, [/], size: 5.2pt)
  // 列标题：Name（含排序箭头）
  utxt(914, 146, [名称], size: 4.9pt)
  poly(((969, 143), (978, 143), (973.5, 150)), fill: c-text, stroke-color: none)
  utxt(1074, 146, [修改时间], size: 4.9pt, anchor: "east")
  utxt(1139, 146, [文件大小], size: 4.9pt, anchor: "east")

  // ============ 列表行 ============
  let rows = (
    ("3D 对象", "4 个月前"),
    ("anaconda3", "4 个月前"),
    ("联系人", "4 个月前"),
    ("桌面", "1 个月前"),
    ("文档", "1 个月前"),
  )
  let bounds = (162, 194, 226, 258, 290, 312)
  for (i, row) in rows.enumerate() {
    let yc = (bounds.at(i) + bounds.at(i + 1)) / 2
    box-rect(30, yc - 6, 12.5, 12.5, fill: white, stroke-color: rgb("#c4c4c4"), thick: 0.45pt)
    folder-icon(57, yc)
    utxt(84, yc, row.at(0), size: 4.9pt, fill: c-link)
    utxt(1074, yc, row.at(1), size: 4.9pt, anchor: "east")
    if i > 0 { seg(8, bounds.at(i), 1160, bounds.at(i), color: c-line, thick: 0.45pt) }
  }
  seg(8, 162, 8, 312, color: c-line, thick: 0.45pt)
  seg(1160, 162, 1160, 312, color: c-line, thick: 0.45pt)

  // ============ New 下拉菜单（浮于列表之上） ============
  // 菜单阴影
  box-rect(967, 128, 158, 153, fill: rgb("#d8d8d8"), stroke-color: none, radius: 2)
  // 菜单面板
  box-rect(963, 124, 159, 154, fill: white, stroke-color: rgb("#c4c4c4"), thick: 0.5pt, radius: 2)
  // Notebook: 分组
  utxt(984, 135, [笔记本：], size: 5.0pt, fill: rgb("#999999"))
  seg(982, 144, 1104, 144, color: rgb("#e0e0e0"), thick: 0.45pt)
  utxt(984, 156, [Python 3], size: 6.2pt)
  // 分组分隔线
  seg(963, 177, 1122, 177, color: rgb("#e0e0e0"), thick: 0.5pt)
  // Other: 分组
  utxt(984, 191, [其他：], size: 5.0pt, fill: rgb("#999999"))
  seg(982, 200, 1104, 200, color: rgb("#e0e0e0"), thick: 0.45pt)
  utxt(984, 212, [文本文件], size: 6.2pt)
  utxt(984, 236, [文件夹], size: 6.2pt)
  utxt(984, 260, [终端], size: 6.2pt)
})
