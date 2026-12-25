// ============================================================
// 图 46-2：图形队列与计算队列的时间线（849×222 像素）
// Graphics Queue 上按序执行光栅化/光线追踪/全屏通道；
// Compute Queue 并行执行加速结构构建。
// ============================================================
#set page(width: 849pt, height: 222pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 11pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(60, 185, 230)
#let green = rgb(145, 195, 40)
#let red = rgb(200, 35, 45)
#let gray = rgb(200, 200, 200)
#let cell(x0, y0, x1, y1, fill, body, italic: false, fs: 9pt, fg: black) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: 1.2pt + black)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center",
    text(size: fs, fill: fg, style: if italic { "italic" } else { "normal" }, body))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 222), fill: white, stroke: none)
  // Graphics Queue 标题
  cell(18, 20, 110, 75, rgb(190, 190, 190), [图形队列], fs: 12pt)
  // 顶行
  cell(110, 20, 215, 38, blue, [光栅化], italic: true, fs: 10pt)
  cell(215, 20, 535, 38, green, [光线追踪], italic: true, fs: 10pt)
  cell(535, 20, 595, 38, rgb(190, 190, 190), [全屏通道], italic: true, fs: 9pt)
  cell(595, 20, 655, 38, green, [光线追踪], italic: true, fs: 10pt)
  cell(655, 20, 760, 38, blue, [光栅化], italic: true, fs: 10pt)
  cell(760, 20, 830, 38, rgb(190, 190, 190), [全屏通道], italic: true, fs: 9pt)
  // 次行
  cell(110, 38, 175, 75, rgb(220, 220, 220), [阴影贴图])
  cell(175, 38, 222, 75, rgb(235, 235, 235), [不透明 G-buffer])
  cell(222, 38, 320, 75, rgb(220, 220, 220), [不透明反射])
  cell(320, 38, 405, 75, rgb(235, 235, 235), [透明反射])
  cell(405, 38, 510, 75, rgb(220, 220, 220), [间接漫反射光照])
  cell(510, 38, 570, 75, rgb(235, 235, 235), [直接光照])
  cell(570, 38, 630, 75, rgb(220, 220, 220), [接触阴影])
  cell(630, 38, 700, 75, rgb(235, 235, 235), [不透明主通道])
  cell(700, 38, 785, 75, rgb(220, 220, 220), [透明物体])
  cell(785, 38, 830, 75, rgb(235, 235, 235), [后处理])
  // Compute Queue 行
  cell(18, 75, 110, 135, rgb(190, 190, 190), [计算队列], fs: 12pt)
  cell(110, 75, 215, 105, red, [加速结构构建], fs: 10pt)
  draw.rect(P(215, 75), P(830, 135), fill: white, stroke: 1.2pt + black)
  // 底部绿色分隔线
  draw.line(P(14, 190), P(836, 190), stroke: 5pt + rgb(0, 71, 49))
})
