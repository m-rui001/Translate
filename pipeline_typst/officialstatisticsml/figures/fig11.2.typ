// 图 11.2　嵌套重采样（Nested Resampling）
#set page(width: 15cm, height: 15cm * 620 / 1400, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1400
#let H = 620
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let dblue = rgb("#2b6fa8")
#let mblue = rgb("#3f88bf")
#let lblue = rgb("#8fb7d6")
#let green = rgb("#1fa36a")

#let num-circle(x, y, n) = {
  draw.circle(P(x, y), radius: 16 * u, fill: rgb("#1f5fa8"), stroke: none)
  draw.content(P(x, y), text(size: 9.5pt, weight: "bold", fill: white)[#n])
}
#let tri-down(x, y, h: 12) = {
  draw.line(P(x, y), P(x - 8, y - h), P(x + 8, y - h), close: true, fill: green, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧步骤 1–3 =================
  num-circle(52, 50, 1)
  draw.content(P(92, 42), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[外层重采样：将数据])
  draw.content(P(92, 74), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[划分为 k 折])

  num-circle(52, 194, 2)
  draw.content(P(92, 166), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[内层重采样：将外层])
  draw.content(P(92, 198), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[训练集再次划分为])
  draw.content(P(92, 230), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[ k 折])

  num-circle(52, 350, 3)
  draw.content(P(92, 322), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[在每个内层重采样上])
  draw.content(P(92, 354), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[优化超参数配置])
  draw.content(P(92, 386), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[（例如随机搜索）])

  // ================= 右侧步骤 4–6 =================
  num-circle(1084, 58, 4)
  draw.content(P(1120, 44), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[用外层测试集评估])
  draw.content(P(1120, 76), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[每个最优超参数配置])

  num-circle(1084, 218, 5)
  draw.content(P(1120, 190), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[汇总各外层测试集])
  draw.content(P(1120, 222), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[上的性能估计，])
  draw.content(P(1120, 254), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[得到泛化误差])

  num-circle(1084, 372, 6)
  draw.content(P(1120, 358), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[对每种算法重复])
  draw.content(P(1120, 390), anchor: "west", text(size: 8.0pt, weight: "bold", fill: dblue)[上述重采样过程])

  // ================= 中央：嵌套重采样示意 =================
  let gx = 565
  let gw = 460
  // 顶部外层划分
  draw.rect(P(gx, 22), P(gx + 210, 50), fill: dblue, stroke: none)
  draw.rect(P(gx + 212, 22), P(gx + 390, 50), fill: dblue, stroke: none)
  draw.rect(P(gx + 392, 22), P(gx + gw, 50), fill: lblue, stroke: none)
  draw.content(P(gx + 105, 36), text(size: 8.0pt, weight: "bold", fill: white)[训练 1])
  draw.content(P(gx + 301, 36), text(size: 8.0pt, weight: "bold", fill: white)[训练 2])
  draw.content(P(gx + 426, 36), text(size: 8.0pt, weight: "bold", fill: white)[测试])

  // 三条外层折
  for row in range(3) {
    let y = 68 + row * 36
    for seg in range(3) {
      let sx = gx + seg * 154
      draw.rect(P(sx, y), P(sx + 150, y + 24), fill: if seg == row { lblue } else { dblue }, stroke: none)
    }
  }
  // 外层括注
  draw.line(P(gx - 14, 22), P(gx - 30, 22), P(gx - 30, 320), P(gx - 14, 320), stroke: (paint: dblue, thickness: 2.5pt))
  draw.content(P(gx - 46, 171), rotate(-90deg, reflow: true, text(size: 6.4pt, weight: "bold", fill: dblue)[外层重采样（3 折）]))

  // 绿色评估条
  draw.rect(P(gx, 180), P(gx + 300, 206), fill: green, stroke: none, radius: 0.04)
  draw.content(P(gx + 150, 193), text(size: 8.0pt, weight: "bold", fill: white)[评估最优超参数配置])

  // 内层划分条
  draw.rect(P(gx, 252), P(gx + 170, 278), fill: dblue, stroke: none)
  draw.rect(P(gx + 172, 252), P(gx + 300, 278), fill: lblue, stroke: none)
  draw.rect(P(gx + 302, 252), P(gx + gw, 278), fill: dblue, stroke: none)
  draw.content(P(gx + 85, 265), text(size: 7.4pt, weight: "bold", fill: white)[训练])
  draw.content(P(gx + 236, 265), text(size: 7.4pt, weight: "bold", fill: white)[验证])
  draw.content(P(gx + 381, 265), text(size: 7.4pt, weight: "bold", fill: white)[训练])

  // 内层小折
  for side in (0, 1) {
    let bx = gx + side * 232
    for r in range(2) {
      let y = 296 + r * 28
      for seg in range(3) {
        let sx = bx + seg * 76
        draw.rect(P(sx, y), P(sx + 73, y + 20), fill: if seg == r { lblue } else { mblue }, stroke: none)
      }
    }
  }

  // 指向底部汇总评估
  draw.line(P(gx + 100, 354), P(gx + 100, 372), stroke: (paint: green, thickness: 1.4pt))
  tri-down(gx + 100, 386)

  // 第三层：汇总评估
  draw.rect(P(gx, 392), P(gx + 190, 420), fill: lblue, stroke: none)
  draw.rect(P(gx + 192, 392), P(gx + 330, 420), fill: dblue, stroke: none)
  draw.rect(P(gx + 332, 392), P(gx + gw, 420), fill: dblue, stroke: none)
  for r in range(2) {
    let y = 430 + r * 26
    for seg in range(3) {
      let sx = gx + seg * 154
      draw.rect(P(sx, y), P(sx + 150, y + 19), fill: mblue, stroke: none)
    }
  }

  // 绿色汇总线连向算法图标
  draw.line(P(gx + 110, 488), P(gx + 360, 488), stroke: (paint: green, thickness: 1.4pt))
  for cx in (gx + 110, gx + 235, gx + 360) {
    draw.line(P(cx, 488), P(cx, 500), stroke: (paint: green, thickness: 1.2pt))
    tri-down(cx, 514)
  }

  // ================= 底部：算法图标 =================
  let icon-colors = (rgb("#2b7bd6"), rgb("#d6336c"), rgb("#e6c23a"))
  let icon-names = ([算法 A], [算法 B], [算法 C])
  for (k, col) in icon-colors.enumerate() {
    let cx = gx + 110 + k * 125
    let cy = 538
    draw.circle(P(cx, cy), radius: 22 * u, fill: none, stroke: (paint: col, thickness: 1.8pt))
    let letter = if k == 0 { "A" } else if k == 1 { "B" } else { "C" }
    draw.content(P(cx, cy), text(size: 11pt, weight: "bold", fill: col)[#letter])
    for r in range(3) {
      let yy = cy - 24 + r * 18
      for c in range(3) {
        draw.rect(P(cx + 38 + c * 17, yy), P(cx + 38 + c * 17 + 14, yy + 13), fill: if k == 0 { mblue } else { lblue }, stroke: none)
      }
    }
    draw.content(P(cx, cy + 42), text(size: 7.0pt, fill: luma(20), icon-names.at(k)))
  }
})
