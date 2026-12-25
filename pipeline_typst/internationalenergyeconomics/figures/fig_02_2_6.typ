// ============================================================
// 图 2.6：不同管径管道的运行输气能力（水平条形图）
// 原图 829×378 px；纵轴管径（英寸），横轴运行能力（bcm/年）
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.29cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 829
#let H = 378

#canvas(length: 16cm / 829, {
  rect(0, 0, W, H, fill: white)
  let x0 = 75.0
  let x1 = 771.0
  let bc = rgb("#202d67")
  // 横轴 0–30，每 5 一格
  for i in range(0, 7) {
    let x = x0 + i * 5 * (x1 - x0) / 30.0
    seg(x, 320, x, 326, col: ink, w: 0.6pt)
    txt(x, 338, str(i * 5), size: 7.8pt, fill: navy, weight: "bold")
  }
  // 纵轴管径刻度与对应水平条
  let rows = ((36, 9.5, 21), (40, 12.5, 70), (42, 14.5, 119), (44, 16.0, 168), (48, 20.0, 217), (56, 30.0, 281))
  for (d, v, yc) in rows {
    txt(56, yc, str(d), size: 8pt, fill: navy, weight: "bold", anchor: "east")
    seg(65, yc, 70, yc, col: ink, w: 0.6pt)
    rect(x0, yc - 10, v * (x1 - x0) / 30.0, 20, fill: bc)
  }
  // 轴标题
  rtxt(22, 190, "直径（英寸）", size: 8pt, fill: navy, weight: "bold")
  txt(423, 362, "运行输气能力（十亿立方米/年）", size: 8.4pt, fill: navy, weight: "bold")
})
