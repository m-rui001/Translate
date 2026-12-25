// ============================================================
// 图 19.4 —— 带选项卡（Part A / Part B / Part C）的“Test UI”对话框，
// 放大显示三列列表与滚动条滑块（当前激活 Part A）
// 原图：figures/fig_19_4.png（1417×1061 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1417
#let H = 1061
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let line-c = rgb("#7a9ac8")
#let bg = rgb("#d4d0c8")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 窗口与标题栏 ----------
  draw.rect(P(8, 8), P(1409, 1053), fill: rgb("#c8c4bc"), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  draw.content(P(44, 46), anchor: "west", text(size: 13.5pt, weight: "bold")[Test UI])
  draw.line(P(36, 74), P(1380, 74), stroke: (paint: rgb("#a8c0e0"), thickness: 1.4pt))

  // ---------- 选项卡 ----------
  let tab(x0, x1, title, active: false) = {
    let fill = if active { rgb("#b8d4f0") } else { rgb("#e8e4dc") }
    draw.rect(P(x0, 96), P(x1, 240), fill: fill, stroke: (paint: rgb("#6a7a90"), thickness: 1.6pt))
    draw.content(P((x0 + x1) / 2, 170), anchor: "center", text(size: 14pt, weight: "bold")[#title])
  }
  tab(42, 214, [Part A], active: true)
  tab(222, 394, [Part B])
  tab(402, 574, [Part C])

  // 内容面板（外框 + 浅色内边）
  draw.rect(P(34, 240), P(1392, 1038), fill: rgb("#f4f4f4"), stroke: (paint: rgb("#6a8ab8"), thickness: 2pt))

  // ---------- 列标题 ----------
  draw.content(P(42, 292), anchor: "west", text(size: 14pt, weight: "bold")[V 1])
  draw.content(P(456, 292), anchor: "west", text(size: 14pt, weight: "bold")[V 2])
  draw.content(P(876, 292), anchor: "west", text(size: 14pt, weight: "bold")[Color])

  // ---------- 列表框 ----------
  let listbox(x0, y0, x1, y1) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: rgb("#6a8ab8"), thickness: 1.4pt))
  }
  listbox(38, 312, 446, 1016)
  listbox(450, 312, 858, 1016)
  listbox(868, 312, 1378, 1016)

  // 行坐标：索引 0..4
  let yrow(i) = 382 + i * 143

  // V 1 列与 V 2 列数字
  for i in range(5) {
    draw.content(P(48, yrow(i)), anchor: "west", text(size: 14pt, weight: "bold")[#i])
    draw.content(P(462, yrow(i)), anchor: "west", text(size: 14pt, weight: "bold")[#i])
  }
  // 颜色列
  for (i, cname) in ("Black", "Grey", "Orange", "Purple", "Red").enumerate() {
    draw.content(P(878, yrow(i)), anchor: "west", text(size: 14pt, weight: "bold")[#cname])
  }

  // ---------- 放大滚动条 ----------
  // 参数：所在列 x0..x1、上下箭头高度、滑块区间、握柄中心 y
  let sb(x0, x1, thumb0, thumb1, gy) = {
    let y0 = 312
    let y1 = 1016
    let ah = 126
    // 轨道
    draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#dcdcdc"), stroke: none)
    // 顶部向上箭头框
    draw.rect(P(x0, y0), P(x1, y0 + ah), fill: rgb("#e8e8e8"), stroke: (paint: rgb("#6a8ab8"), thickness: 1.6pt))
    draw.line(P((x0 + x1) / 2, y0 + 38), P(x0 + 22, y0 + 92), P(x1 - 22, y0 + 92),
      fill: ink, stroke: none, close: true)
    // 滑块（蓝色渐变示意为内浅外深两层）
    draw.rect(P(x0, thumb0), P(x1, thumb1), fill: rgb("#b8d4f0"), stroke: (paint: rgb("#6a8ab8"), thickness: 1.6pt))
    draw.rect(P(x0 + 18, thumb0 + 12), P(x1 - 18, thumb1 - 12), fill: rgb("#dcebfa"), stroke: none)
    draw.rect(P(x0 + 44, thumb0 + 26), P(x1 - 44, thumb1 - 26), fill: rgb("#cfe2f6"), stroke: none)
    // 握柄横线
    for dy in (-9, 0, 9) {
      draw.line(P(x0 + 20, gy + dy), P(x1 - 20, gy + dy), stroke: (paint: rgb("#5a7ab0"), thickness: 1.2pt))
    }
    // 底部向下箭头框
    draw.rect(P(x0, y1 - ah), P(x1, y1), fill: rgb("#e8e8e8"), stroke: (paint: rgb("#6a8ab8"), thickness: 1.6pt))
    draw.line(P((x0 + x1) / 2, y1 - 38), P(x0 + 22, y1 - 92), P(x1 - 22, y1 - 92),
      fill: ink, stroke: none, close: true)
  }
  sb(322, 444, 446, 664, 552)
  sb(728, 850, 446, 612, 528)
  sb(1252, 1374, 438, 800, 630)

  // 面板底部空白栏
  draw.line(P(38, 1016), P(1378, 1016), stroke: (paint: rgb("#6a8ab8"), thickness: 1.4pt))
}, length: 1cm)
