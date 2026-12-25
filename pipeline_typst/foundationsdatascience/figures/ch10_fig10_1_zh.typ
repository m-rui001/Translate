// 图 10.1（中文版）：三种排序下变量 v 与全局的字母排列对比
#set page(width: 16cm, height: 4.91cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1978.0
#let PH = 607.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#let letter(x, y, s, sz: 13pt) = draw.content(P(x, y), anchor: "center", text(size: sz)[$#s$])
#let vdots(x, y) = draw.content(P(x, y), anchor: "center", text(size: 16pt)[⋮])
#let label(x, y, s, sz: 12pt) = draw.content(P(x, y), anchor: "center", text(size: sz, s))

// 单个排序面板：外框、竖向分隔线、底栏分隔线与说明
#let panel(x0, w, cap) = {
  draw.rect(P(x0, 28), P(x0 + w, 489), stroke: 1.2pt, fill: none)
  draw.line(P(x0 + w / 2, 28), P(x0 + w / 2, 489), stroke: 1.2pt)
  draw.line(P(x0, 397), P(x0 + w, 397), stroke: 1.2pt)
  label(x0 + 140, 443, [$v$], sz: 13pt)
  label(x0 + w / 2 + 120, 443, [全局], sz: 12pt)
  label(x0 + w / 2, 560, cap, sz: 14pt)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 第一种排序 ----------
  panel(25, 520, [第一种排序])
  // 左半
  letter(60, 78, "b"); letter(145, 78, "b"); vdots(230, 78)
  letter(170, 140, "a"); vdots(170, 178); letter(170, 245, "c"); vdots(170, 298)
  letter(60, 360, "b"); letter(145, 360, "b"); letter(230, 360, "b")
  // 右半
  vdots(410, 78); letter(410, 145, "a"); vdots(410, 185); letter(410, 250, "c"); vdots(410, 300); letter(410, 360, "b")

  // ---------- 第二种排序 ----------
  panel(740, 520, [第二种排序])
  // 左半
  letter(785, 78, "b"); letter(855, 78, "b"); letter(925, 78, "b")
  vdots(880, 122); letter(880, 160, "a"); vdots(880, 200); letter(880, 255, "c"); vdots(880, 305)
  letter(880, 360, "b"); letter(938, 360, "b")
  // 右半
  letter(1120, 78, "b"); vdots(1120, 122); letter(1100, 165, "a"); vdots(1100, 205); letter(1100, 258, "c"); vdots(1100, 305)

  // ---------- 第三种排序 ----------
  panel(1455, 520, [第三种排序])
  // 左半
  letter(1500, 78, "b"); letter(1570, 78, "b"); letter(1645, 78, "a")
  letter(1590, 148, "b"); vdots(1590, 195); letter(1590, 252, "c"); vdots(1590, 300)
  vdots(1580, 360); letter(1625, 360, "b"); letter(1668, 360, "b")
  // 右半
  letter(1765, 78, "a"); letter(1835, 78, "b"); vdots(1800, 122); letter(1800, 170, "b"); vdots(1800, 215); letter(1800, 265, "c"); vdots(1800, 312); vdots(1800, 360)
})
