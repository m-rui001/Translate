#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

// CeTZ 重绘：图 16.1（按职业划分的共享经济网站或应用程序使用者，2018 与 2019 年比较）
#let fig16-1() = canvas(length: 1cm, {
  let x0 = 2.45
  let sc = 0.175
  let yend = 0.75
  let top = 7.9
  let cats = (
    ("ICT 相关", (61.0, 49.5, 30.3, 27.6)),
    ("非 ICT 相关", (26.5, 22.8, 8.8, 8.3)),
    ("非体力工作", (38.8, 33.6, 13.1, 12.0)),
    ("体力工作", (11.3, 9.5, 4.0, 3.7)),
  )
  let cols = (rgb("#f2b61d"), rgb("#a5a5a5"), rgb("#e2732f"), rgb("#2f5fa8"))
  let names = ("住宿 2019", "住宿 2018", "交通 2019", "交通 2018")
  // 网格线、刻度
  for v in range(0, 71, step: 10) {
    let x = x0 + v * sc
    draw.line((x, yend), (x, top + 0.35), stroke: (paint: rgb("#c9ced4"), thickness: 0.35pt))
    draw.content((x, yend - 0.25), text(size: 7pt, fill: luma(65), str(v)), anchor: "north")
  }
  draw.line((x0, yend), (x0 + 70 * sc, yend), stroke: (paint: rgb("#7f8c99"), thickness: 0.6pt))
  // 四组横条
  for (i, row) in cats.enumerate() {
    let (name, vals) = row
    let cy = top - i * 1.72
    draw.content((x0 - 0.18, cy), text(size: 7.4pt, fill: luma(35), name), anchor: "east")
    for (j, val) in vals.enumerate() {
      let y = cy + 0.52 - j * 0.34
      let xr = x0 + val * sc
      draw.rect((x0, y - 0.13), (xr, y + 0.13), fill: cols.at(j), stroke: none)
      draw.content((xr + 0.08, y), text(size: 6.2pt, fill: luma(40), str(val)), anchor: "west")
    }
  }
  // 纵轴说明
  draw.content((x0 + 35 * sc, 0.05), text(size: 7.4pt, fill: luma(45))[占人口百分比（%）], anchor: "north")
  // 图例（两行）
  for (j, nm) in names.enumerate() {
    let lx = 2.1 + calc.rem(j, 2) * 6.0
    let ly = -0.55 - calc.quo(j, 2) * 0.48
    draw.rect((lx, ly - 0.1), (lx + 0.25, ly + 0.1), fill: cols.at(j), stroke: none)
    draw.content((lx + 0.34, ly), text(size: 7pt, fill: luma(35), nm), anchor: "west")
  }
})

// CeTZ 重绘：图 17.1（阿尔巴尼亚主要共享经济部门 SWOT 分析）
#let fig17-1() = canvas(length: 1cm, {
  let font = "Noto Sans SC"
  let edge = rgb("#7f8c99")
  let headfill = rgb("#eef1f4")
  let boxes = (
    ("S", "优势", (
      "资源丰富", "人力资本", "ICT 发展", "学术界支持协作结构的意愿",
    )),
    ("W", "劣势", (
      "生态系统利益相关者之间的协作", "利益相关者之间的信任", "金融资本", "腐败", "缺乏适当的法律与法规",
    )),
    ("O", "机会", (
      "出口", "有利的地理位置", "在欧盟市场参与竞争的现有能力",
    )),
    ("T", "威胁", (
      "进口", "缺乏包括平台在内的劳动合同", "应对欧盟质量标准方面的挑战",
    )),
  )
  for (i, b) in boxes.enumerate() {
    let (letter, title, items) = b
    let x = 0.15 + i * 3.72
    draw.rect((x, 0.1), (x + 3.42, 7.5), fill: white, stroke: (paint: edge, thickness: 0.6pt))
    draw.rect((x, 6.35), (x + 3.42, 7.5), fill: headfill, stroke: (paint: edge, thickness: 0.6pt))
    draw.content((x + 1.71, 7.18), text(font: font, size: 10pt, weight: "bold", fill: luma(25), letter), anchor: "center")
    draw.content((x + 1.71, 6.7), text(font: font, size: 9pt, weight: "bold", fill: luma(25), title), anchor: "center")
    let yy = 5.95
    for it in items {
      draw.content((x + 0.18, yy), text(font: font, size: 7pt, fill: luma(35))[•], anchor: "west")
      // 手动换行，保证每条不超出框宽
      let chunks = if it.clusters().len() > 10 {
        (it.clusters().slice(0, 10).join(), it.clusters().slice(10).join())
      } else { (it,) }
      let dy = 0
      for ch in chunks {
        draw.content((x + 0.42, yy - dy), text(font: font, size: 7pt, fill: luma(35), ch), anchor: "north-west")
        dy += 0.34
      }
      yy -= 0.42 + (chunks.len() - 1) * 0.34
      if yy < 0.55 { break }
    }
  }
})

// CeTZ 重绘：图 17.2（协作经济有效性的四螺旋框架）
#let fig17-2() = canvas(length: 1cm, {
  let font = "Noto Sans SC"
  let edge = rgb("#7f8c99")
  let cx = 8.0
  let cy = 5.6
  let r = 2.75
  let boxfill = rgb("#e6e9ec")
  // 四个象限框
  let boxes = (
    (0.15, 8.6, "产业", ("协作倡议", "新商业模式", "投资", "创业者和内部创业者支持")),
    (10.35, 8.6, "政府", ("财政支持", "立法", "质量标准控制与监测")),
    (0.15, 0.55, "学术界", ("协作创新", "新商业模式", "聚焦平台相关研发")),
    (10.35, 0.55, "社会", ("协作消费意识", "协作效益意识（双赢条件）")),
  )
  for (x, y, title, items) in boxes {
    draw.rect((x, y), (x + 5.5, y + 2.45), fill: boxfill, stroke: (paint: edge, thickness: 0.55pt))
    let yy = y + 2.18
    for it in items {
      draw.content((x + 0.18, yy), text(font: font, size: 7.2pt, fill: luma(25))[•], anchor: "west")
      draw.content((x + 0.42, yy), text(font: font, size: 7.2pt, fill: luma(25), it), anchor: "west")
      yy -= 0.42
    }
  }
  // 中央圆与十字分隔
  draw.circle((cx, cy), radius: r, fill: white, stroke: (paint: luma(30), thickness: 1pt))
  draw.line((cx - r, cy), (cx + r, cy), stroke: (paint: luma(30), thickness: 1pt))
  draw.line((cx, cy - r), (cx, cy + r), stroke: (paint: luma(30), thickness: 1pt))
  // 象限标签
  draw.content((cx - 1.35, cy + 1.15), text(font: font, size: 9.5pt, fill: luma(20))[产业], anchor: "center")
  draw.content((cx + 1.35, cy + 1.15), text(font: font, size: 9.5pt, fill: luma(20))[政府], anchor: "center")
  draw.content((cx - 1.35, cy - 1.15), text(font: font, size: 9.5pt, fill: luma(20))[学术界], anchor: "center")
  draw.content((cx + 1.35, cy - 1.15), text(font: font, size: 9.5pt, fill: luma(20))[社会], anchor: "center")
  // 中心循环箭头（简化示意）
  draw.arc((cx, cy), start: 20deg, stop: 160deg, radius: 0.42, stroke: (paint: luma(50), thickness: 0.9pt))
  draw.arc((cx, cy), start: 200deg, stop: 340deg, radius: 0.42, stroke: (paint: luma(50), thickness: 0.9pt))
  draw.line((cx - 0.38, cy + 0.24), (cx - 0.48, cy + 0.05), stroke: (paint: luma(50), thickness: 0.9pt))
  draw.line((cx + 0.38, cy - 0.24), (cx + 0.48, cy - 0.05), stroke: (paint: luma(50), thickness: 0.9pt))
})
