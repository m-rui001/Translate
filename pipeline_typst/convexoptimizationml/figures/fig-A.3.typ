// 图 A.3 成功启动的 Jupyter notebook 的 Web 浏览器界面（文件浏览页）。
// 复现 Jupyter 经典界面：顶部 logo/Quit/Logout、Files/Running/Clusters 标签、
// 操作栏、列标题栏与 15 行文件夹/文件列表。
#set page(width: 15cm, height: 8.21cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1270
#let Hpx = 695
#let u = 15cm / Wpx

// 界面配色
#let c-line = rgb("#dcdcdc")
#let c-edge = rgb("#c9c9c9")
#let c-head = rgb("#eeeff0")
#let c-text = rgb("#333333")
#let c-link = rgb("#1b70ad")
#let c-btn = rgb("#fafafa")
#let c-logo = rgb("#f37726")
#let c-folder = rgb("#9aa4ad")
#let afont = ("Arial", "Noto Sans SC")

// 界面文字
#let utxt(x, y, body, size: 5pt, fill: c-text, anchor: "west", weight: "regular") = {
  lbl(x, y, body, size: size, fill: fill, anchor: anchor, font: afont, weight: weight)
}

// 按钮外框与文字
#let button(x0, x1, y0, y1, label, txt-x: none) = {
  box-rect(x0, y0, x1 - x0, y1 - y0, fill: c-btn, stroke-color: c-edge, thick: 0.45pt, radius: 1.5)
  let cx = if txt-x == none { (x0 + x1) / 2 } else { txt-x }
  utxt(cx, (y0 + y1) / 2, label, size: 5.6pt, anchor: "center")
}

// 文件夹小图标
#let folder-icon(x, yc) = {
  // 上沿标签
  box-rect(x, yc - 5.5, 5.5, 3, fill: c-folder, stroke-color: none)
  // 文件夹主体
  box-rect(x, yc - 3.5, 13, 9, fill: c-folder, stroke-color: none)
  box-rect(x + 0.8, yc - 2.6, 11.4, 7.2, fill: rgb("#aab3bb"), stroke-color: none)
}

// 文件小图标（带折角的纸张）
#let file-icon(x, yc) = {
  poly(((x, yc - 6), (x + 8.5, yc - 6), (x + 11, yc - 3.5), (x + 11, yc + 6),
        (x, yc + 6)), fill: rgb("#e8ecef"), stroke-color: rgb("#9aa4ad"), thick: 0.4pt)
  seg(x + 8.5, yc - 6, x + 8.5, yc - 3.5, color: rgb("#9aa4ad"), thick: 0.4pt)
  seg(x + 8.5, yc - 3.5, x + 11, yc - 3.5, color: rgb("#9aa4ad"), thick: 0.4pt)
}

// 列表行：复选框 + 图标 + 名称 + 修改时间 + 大小
#let list-row(yc, name, modified, size: none, file: false) = {
  // 复选框
  box-rect(32, yc - 6, 12.5, 12.5, fill: white, stroke-color: rgb("#c4c4c4"), thick: 0.45pt)
  // 图标
  if file { file-icon(61, yc) } else { folder-icon(61, yc) }
  // 名称（蓝色链接）
  utxt(83, yc, name, size: 4.9pt, fill: c-link)
  // 修改时间（右对齐）
  utxt(1172, yc, modified, size: 4.9pt, anchor: "east")
  // 文件大小（右对齐）
  if size != none {
    utxt(1251, yc, size, size: 4.9pt, anchor: "east")
  }
}

#context canvas(length: u, {
  // 白色底板
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // ============ 顶部标题栏 ============
  seg(0, 44, 1270, 44, color: c-line, thick: 0.5pt)
  // Jupyter 标志：橙色圆 + 白色月牙形纹样
  circ(25, 21, 10, fill: c-logo, stroke-color: none)
  circ(25, 16, 6.5, fill: white, stroke-color: none)
  circ(25, 19, 6.5, fill: c-logo, stroke-color: none)
  circ(25, 26.5, 6.5, fill: white, stroke-color: none)
  circ(25, 23.5, 6.5, fill: c-logo, stroke-color: none)
  utxt(44, 21, [jupyter], size: 7.4pt, fill: rgb("#555555"), weight: "bold")
  // 右上角 Quit / Logout 按钮（文字）
  box-rect(1132, 6, 47, 31, fill: c-btn, stroke-color: c-edge, thick: 0.45pt, radius: 1.5)
  box-rect(1191, 6, 64, 31, fill: c-btn, stroke-color: c-edge, thick: 0.45pt, radius: 1.5)
  utxt(1155.5, 21.5, [退出], size: 5.6pt, anchor: "center")
  utxt(1223, 21.5, [注销], size: 5.6pt, anchor: "center")

  // ============ 标签栏 ============
  // Files 为当前激活标签（带白色标签框）
  box-rect(8, 61, 66, 37, fill: white, stroke-color: c-line, thick: 0.5pt)
  seg(8, 61, 74, 61, color: c-line, thick: 0.5pt)
  seg(10, 98, 72, 98, color: white, thick: 1.2pt)
  utxt(42, 80, [文件], size: 6pt, anchor: "center")
  utxt(120, 80, [运行中], size: 6pt, anchor: "center", fill: c-link)
  utxt(210, 80, [集群], size: 6pt, anchor: "center", fill: c-link)
  seg(0, 99, 1270, 99, color: c-line, thick: 0.5pt)

  // ============ 操作栏 ============
  utxt(8, 134, [选择要操作的项目。], size: 5.9pt)
  button(1123, 1177, 108, 131, [上传])
  button(1182, 1233, 108, 131, [新建], txt-x: 1198)
  // New 按钮右侧的下拉小三角
  poly(((1217, 117), (1225, 117), (1221, 122)), fill: c-text, stroke-color: none)
  button(1238, 1262, 108, 131, [↻])

  // ============ 列标题 / 面包屑栏 ============
  box-rect(8, 145, 1254, 35, fill: c-head, stroke-color: none)
  seg(8, 145, 1262, 145, color: c-line, thick: 0.5pt)
  seg(8, 180, 1262, 180, color: c-line, thick: 0.5pt)
  seg(8, 145, 8, 180, color: c-line, thick: 0.5pt)
  seg(1262, 145, 1262, 180, color: c-line, thick: 0.5pt)
  // 全选复选框 + 已选数量 0 + 下拉三角
  box-rect(31, 154, 12.5, 12.5, fill: white, stroke-color: rgb("#c4c4c4"), thick: 0.45pt)
  utxt(53, 163, [0], size: 4.9pt)
  poly(((64, 162), (70, 162), (67, 167)), fill: rgb("#999999"), stroke-color: none)
  // 当前目录图标与根路径
  folder-icon(80, 163)
  utxt(104, 163, [/], size: 5.2pt)
  // 列标题：Name（带排序箭头）、Last Modified、File size
  utxt(1012, 163, [名称], size: 4.9pt)
  poly(((1069, 160), (1078, 160), (1073.5, 167)), fill: c-text, stroke-color: none)
  utxt(1172, 163, [修改时间], size: 4.9pt, anchor: "east")
  utxt(1251, 163, [文件大小], size: 4.9pt, anchor: "east")
  // 列标题单元格边框
  for (bx0, bx1) in ((1004, 1078), (1083, 1176), (1181, 1256)) {
    box-rect(bx0, 150, bx1 - bx0, 25, fill: none, stroke-color: rgb("#c9c9c9"), thick: 0.45pt)
  }

  // ============ 文件夹与文件列表 ============
  let rows = (
    ("3D 对象", "4 个月前", none, false),
    ("联系人", "4 个月前", none, false),
    ("桌面", "1 个月前", none, false),
    ("文档", "3 小时前", none, false),
    ("下载", "4 个月前", none, false),
    ("Dropbox", "1 天前", none, false),
    ("收藏夹", "3 个月前", none, false),
    ("链接", "4 个月前", none, false),
    ("音乐", "4 个月前", none, false),
    ("OneDrive", "3 小时前", none, false),
    ("保存的游戏", "4 个月前", none, false),
    ("搜索", "4 个月前", none, false),
    ("视频", "4 个月前", none, false),
    ("gsview64.ini", "4 个月前", "43 B", true),
    ("Sti_Trace.log", "12 天前", "0 B", true),
  )
  let bounds = (180, 214, 248, 282, 316, 350, 384, 418, 452, 487, 521, 555, 589, 623, 657, 691)
  for (i, row) in rows.enumerate() {
    let yc = (bounds.at(i) + bounds.at(i + 1)) / 2
    list-row(yc, row.at(0), row.at(1), size: row.at(2), file: row.at(3))
    // 行分隔线
    seg(8, bounds.at(i + 1), 1262, bounds.at(i + 1), color: c-line, thick: 0.45pt)
  }
  // 列表外框左右竖线
  seg(8, 180, 8, 691, color: c-line, thick: 0.45pt)
  seg(1262, 180, 1262, 691, color: c-line, thick: 0.45pt)
})
