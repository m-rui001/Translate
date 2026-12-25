// ============================================================
// 练习题图（p276 第 1 题）—— “File Open（打开文件）”对话框及 Start 示意箭头
// 含：标题栏、Directories/Files 两个列表框、OK/Cancel 按钮、
//     Filename 输入框（反白选中文本 A_WRI）、Directory 路径 c:\app\pbrush
// 原图：figures/fig_ex_p276_1.png（893×551 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 893
#let H = 551
#let wcm = 14
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 11pt)

// 粗体衬线标签
#let lab(x, y, s, anchor: "west", size: 11.5pt) = {
  draw.content(P(x, y), anchor: anchor, text(font: "Times New Roman", size: size, weight: "bold", fill: ink, s))
}
// 文件名/列表用等宽字体
#let mono(x, y, s, anchor: "west", size: 10pt, fill: ink) = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Consolas", "Courier New"), size: size, weight: "bold", fill: fill, s))
}
// 立体按钮：白底 + 2px 边框 + 右/下厚阴影
#let button(x0, y0, x1, y1, label) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(x1 - 6, y0 + 2), P(x1 - 6, y1 - 1), stroke: (paint: ink, thickness: 1.8pt))
  draw.line(P(x0 + 2, y1 - 5), P(x1, y1 - 5), stroke: (paint: ink, thickness: 1.8pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 - 1), anchor: "center",
    text(font: ("Arial", "Noto Sans SC"), size: 13pt, weight: "bold", fill: ink, label))
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 窗口外框 ----------
  draw.rect(P(130, 17), P(872, 533), fill: white, stroke: (paint: ink, thickness: 4.0pt))

  // ---------- 标题栏 ----------
  draw.rect(P(176, 27), P(862, 65), fill: ink, stroke: none)
  draw.content(P(523, 47), anchor: "center",
    text(font: ("Arial", "Noto Sans SC"), size: 14.5pt, weight: "bold", fill: white)[File Open])
  // 左侧窗口菜单按钮
  draw.rect(P(139, 27), P(176, 65), fill: white, stroke: (paint: ink, thickness: 1pt))
  draw.rect(P(147, 42.5), P(169, 48.5), radius: 2 * u, fill: ink, stroke: none)

  // ---------- 两个列表框 ----------
  draw.rect(P(154, 122), P(385, 409), fill: white, stroke: (paint: ink, thickness: 1.0pt))
  draw.rect(P(398, 122), P(629, 409), fill: white, stroke: (paint: ink, thickness: 1.0pt))

  // 目录列表项（等宽加粗）
  let items = ("[-..]", "[files]", "[-a-]", "[-b-]", "[-c-]", "[-d-]", "[-e-]", "[-g-]", "[-h-]")
  for (i, it) in items.enumerate() {
    mono(163, 144 + i * 29, it, size: 10.2pt)
  }

  // ---------- 标签 ----------
  lab(156, 95, [Directories:])
  draw.line(P(156, 107), P(176, 107), stroke: (paint: ink, thickness: 1.0pt))
  lab(400, 95, [Files:])
  draw.line(P(400, 107), P(416, 107), stroke: (paint: ink, thickness: 1.0pt))

  lab(154, 445, [Filename:])
  draw.line(P(195, 458), P(211, 458), stroke: (paint: ink, thickness: 1.0pt))
  lab(154, 489, [Directory:])
  mono(286, 491, "c:\\app\\pbrush", size: 11pt)

  // ---------- 文件名输入框（文本被反白选中） ----------
  draw.rect(P(284, 425), P(623, 467), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.rect(P(286, 431), P(369, 458), fill: ink, stroke: none)
  mono(291, 445, [A_WRI], size: 10.6pt, fill: white)

  // ---------- OK / Cancel 按钮 ----------
  button(657, 120, 846, 169, [OK])
  button(657, 179, 846, 227, [Cancel])

  // ---------- Start 标注与两条示意箭头 ----------
  draw.content(P(12, 106), anchor: "west",
    text(font: "Times New Roman", size: 14pt, weight: "bold", fill: ink)[Start])

  // 实线折线箭头：Start → 列表框 → 水平指向 Files 列表
  draw.line(P(82, 104), P(270, 263), stroke: (paint: ink, thickness: 2.0pt))
  draw.line(P(270, 264), P(482, 264), stroke: (paint: ink, thickness: 2.0pt))
  // 粗大箭头头部
  draw.line(P(477, 243), P(477, 284), P(509, 264),
    fill: ink, stroke: none, close: true)

  // 虚线箭头：从 Start 上方斜向汇入同一箭头
  draw.line(P(88, 107), P(492, 256),
    stroke: (paint: ink, thickness: 1.8pt, dash: (4.5pt, 3.5pt)))
}, length: 1cm)
