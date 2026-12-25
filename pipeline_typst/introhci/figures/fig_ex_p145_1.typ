// ============================================================
// 练习题图(p145 第 1 题)-- 游戏体验的"设计特征 → 体验结果"概念图
// 左侧五个粉色圆角框(Ease of Control / Progress Feedback / Audiovisual
// Appeal / Goals and Rules / Challenge)经中间浅绿色大箭头指向右侧
// 五个浅绿色圆角框(Mastery / Curiosity / Immersion / Autonomy / Meaning)。
// 原图:figures/fig_ex_p145_1.png(1064×663 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1064
#let H = 663
#let wcm = 15
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let pink = rgb("#f8d7da")
#let green = rgb("#e3efcf")
#let sans = ("Arial", "Liberation Sans", "Noto Sans SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: sans, lang: "en", size: 12pt)

// 圆角文字框
#let box(x0, y0, x1, y1, label, fill, size: 13.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 10 * u, fill: fill,
    stroke: (paint: ink, thickness: 2.2pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center",
    text(font: ("Times New Roman", "Liberation Serif", "Noto Serif SC"),
      size: size, fill: ink, weight: "regular", label))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题(左栏上方)
  draw.content(P(205, 36), anchor: "center",
    text(font: ("Times New Roman", "Liberation Serif", "Noto Serif SC"),
      size: 19pt, fill: ink)[Consequences])

  // ---------- 左侧粉色框(设计特征) ----------
  let lx0 = 40
  let lx1 = 375
  let ys = ((70, 162), (185, 277), (300, 392), (415, 507), (530, 622))
  let left = ("Ease of Control", "Progress Feedback", "Audiovisual Appeal",
              "Goals and Rules", "Challenge")
  for (i, (y0, y1)) in ys.enumerate() {
    box(lx0, y0, lx1, y1, left.at(i), pink)
  }

  // ---------- 中间浅绿色大箭头 ----------
  let arrow_pts = ((398, 290), (640, 290), (640, 232), (760, 331), (640, 430),
                   (640, 372), (398, 372))
  draw.line(..arrow_pts.map(((x, y)) => P(x, y)), fill: green,
    stroke: (paint: ink, thickness: 2.0pt), close: true)

  // ---------- 右侧浅绿色框(体验结果) ----------
  let rx0 = 775
  let rx1 = 1030
  let right = ("Mastery", "Curiosity", "Immersion", "Autonomy", "Meaning")
  for (i, (y0, y1)) in ys.enumerate() {
    box(rx0, y0, rx1, y1, right.at(i), green)
  }
}, length: 1cm)
