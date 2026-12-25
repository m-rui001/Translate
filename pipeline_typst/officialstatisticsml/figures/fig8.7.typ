// 图 8.7　fastText 分类背后简化流程概览
// 文本数据 → 特征抽取（字符 n-gram、词 n-gram、词）→ 嵌入向量 → 平均 → Softmax/QVA → 分类概率。
#set page(width: 15cm, height: 15cm * 393 / 1382, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 393
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let ink = luma(40)

  // 列标题
  draw.content(P(55, 28), text(size: 8.4pt, fill: ink)[Text data])
  draw.content(P(700, 28), text(size: 8.4pt, fill: ink)[Feature Extraction])
  draw.content(P(1110, 28), text(size: 8.4pt, fill: ink)[Embedding])
  draw.content(P(1320, 28), text(size: 8.4pt, fill: ink)[Classification])

  // 输入文本
  draw.rect(P(22, 190), P(250, 268), fill: white, stroke: 1.1pt + ink, radius: 9pt)
  draw.content(P(136, 228), text(size: 6.8pt, fill: ink)[Business Engineering and services])

  // 特征抽取大圆角框
  draw.rect(P(390, 40), P(850, 360), fill: white, stroke: 1.1pt + ink, radius: 24pt)
  // 输入箭头
  draw.line(P(250, 229), P(390, 229), stroke: 0.9pt + ink, mark: (end: "stealth"))

  // 三行标签
  draw.content(P(400, 110), anchor: "west", text(size: 6.0pt, fill: ink)[n-gram of characters])
  draw.content(P(400, 188), anchor: "west", text(size: 6.0pt, fill: ink)[n-gram of words])
  draw.content(P(400, 300), anchor: "west", text(size: 6.0pt, fill: ink)[words])

  // 字符 n-gram 网格（截取 BUSINESS 的字符片段）
  let chars = ("B", "U", "S", "I", "N", "E", "S", "S")
  for r in range(4) {
    for c in range(2) {
      let bx = 535 + c * 24
      let by = 62 + r * 24
      draw.rect(P(bx, by), P(bx + 20, by + 20), fill: rgb("#d9f0d3"), stroke: 0.5pt + luma(80))
      draw.content(P(bx + 10, by + 10), text(size: 5.4pt, fill: ink)[#(chars.at(calc.rem(r * 2 + c, 8)))])
    }
  }
  // 字符 n-gram → 嵌入的细箭头
  for r in range(4) {
    draw.line(P(590, 74 + r * 24), P(990, 74 + r * 24), stroke: 0.5pt + luma(60), mark: (end: "stealth"))
  }

  // 词 n-gram 彩色词块
  for (row, words) in ((190, ("BUSINESS", "ENGINEERING")), (212, ("AND", "SERVICES")), (234, ("BUSINESS", "AND"))).enumerate() {
    for (ci, wd) in words.enumerate() {
      let bx = 535 + ci * 0
      let by = row * 1 + 186
      draw.rect(P(535 + ci * 70, by), P(535 + ci * 70 + 64, by + 15), fill: if row == 0 { rgb("#fde2b8") } else if row == 1 { rgb("#f9d6d0") } else { rgb("#f7e6b0") }, stroke: 0.4pt + luma(90))
      draw.content(P(535 + ci * 70 + 32, by + 7.5), text(size: 4.4pt, fill: ink)[#wd])
    }
  }
  // 词块 → 嵌入箭头
  for r in range(3) {
    draw.line(P(680, 194 + r * 23), P(990, 194 + r * 23), stroke: 0.5pt + luma(60), mark: (end: "stealth"))
  }

  // words 词块
  for (row, wd) in ("BUSINESS", "ENGINEERING", "AND", "SERVICES").enumerate() {
    let by = 286 + row * 16
    draw.rect(P(535, by), P(605, by + 13), fill: if row == 0 { rgb("#f9d6d0") } else if row == 1 { rgb("#f7e6b0") } else { rgb("#fadcd6") }, stroke: 0.4pt + luma(90))
    draw.content(P(570, by + 6.5), text(size: 4.2pt, fill: ink)[#wd])
  }
  draw.line(P(605, 307), P(990, 307), stroke: 0.5pt + luma(60), mark: (end: "stealth"))

  // Embedding 列：3 组数字向量
  let vals = ("0.6 -0.9 0.2 0.8 0.1 -0.4 0.4 0", "-0.8 -0.4 0.2 -0.3 -0.7 0.3 -0.8 -0.2", "0.3 -0.5 0.8 -0.5 0.1 2 0 6", "0.7 -0.6 0.4 -0.2 0.5 1 0 2")
  for g in range(3) {
    let by = 60 + g * 92
    draw.rect(P(990, by), P(1145, by + 66), fill: white, stroke: 0.6pt + luma(80), radius: 4pt)
    for r in range(4) {
      draw.line(P(994, by + 17 + r * 12.5), P(1141, by + 17 + r * 12.5), stroke: 0.3pt + luma(170))
      draw.content(P(1068, by + 9 + r * 16), text(size: 4.2pt, fill: ink)[#(vals.at(r))])
    }
  }

  // Averaging 标签与汇总向量
  draw.content(P(1182, 228), rotate(-90deg, reflow: true, text(size: 6.4pt, fill: ink)[Averaging]))
  draw.line(P(1145, 229), P(1158, 229), stroke: 0.8pt + ink, mark: (end: "stealth"))
  draw.rect(P(1160, 205), P(1232, 240), fill: rgb("#e3e6ef"), stroke: 0.5pt + luma(80))
  for r in range(2) {
    draw.content(P(1196, 216 + r * 13), text(size: 4.0pt, fill: ink)[0.6 -0.4 0.8 0 1 0 1 0 1 -0.6])
  }

  // 分类圆角框
  draw.rect(P(1238, 155), P(1375, 305), fill: white, stroke: 1.1pt + ink, radius: 9pt)
  draw.content(P(1288, 235), text(size: 6.8pt, fill: ink)[Softmax])
  draw.content(P(1288, 249), text(size: 6.0pt, fill: ink)[QVA])
  // 分类结果标签
  for (k, (lab, p)) in (("TOZZZ", "99%"), ("TOZZI", "0.1%"), ("8299Z", "0.1%"), ("6660Z", "0.05%")).enumerate() {
    let yy = 50 + k * 78
    draw.rect(P(1318, yy), P(1370, yy + 42), fill: rgb("#ece9f5"), stroke: 0.4pt + luma(100))
    draw.content(P(1344, yy + 14), text(size: 4.6pt, fill: ink)[#lab])
    draw.content(P(1344, yy + 29), text(size: 4.6pt, fill: ink)[#p])
  }
  // Softmax 到结果小箭头
  draw.line(P(1288, 264), P(1288, 310), stroke: 0.7pt + ink, mark: (end: "stealth"))
})
