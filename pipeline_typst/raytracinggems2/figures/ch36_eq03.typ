// ============================================================
// 图 36-3：射线启动次数对比表（1398×177 像素）
// 上方为斜体说明残句；表格列出 Small Scene / Merged Scene 的
// Primary、Bounce、Shadow、Outline 与 Total 次数。
// ============================================================
#set page(width: 1398pt, height: 177pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 22pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

#let cell(x, y, body, anchor: "center", bold: false) = {
  draw.content(P(x, y), anchor: anchor, text(size: 22pt, weight: if bold { "bold" } else { "regular" }, body))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1398, 177), fill: white, stroke: none)
  draw.content(P(20, 18), anchor: "west",
    text(size: 21pt, style: "italic")[4800 launches, for two scenes (1200 × 800 images, NVIDIA RTX 3060 Ti).])

  // 表头
  let cols = (130, 405, 690, 975, 1230)
  let headers = ("", "Primary", "Bounce", "Shadow", "Outline", "Total")
  // 表头横线
  draw.line(P(130, 72), P(1372, 72), stroke: 1.2pt + black)
  for k in range(4) {
    let x = cols.at(k); let h = headers.at(k + 1)
    draw.content(P(x, 108), anchor: "center", text(size: 23pt, weight: "bold")[#h])
  }
  draw.content(P(1370, 108), anchor: "east", text(size: 23pt, weight: "bold")[Total])
  // 竖线
  for x in (392, 678, 962, 1195) {
    draw.line(P(x, 60), P(x, 172), stroke: 1pt + black)
  }
  draw.line(P(20, 125), P(1398, 125), stroke: 1pt + black)
  draw.line(P(0, 172), P(1398, 172), stroke: 1pt + black)

  // 数据行
  draw.content(P(40, 149), anchor: "west", text(size: 23pt, weight: "bold")[Small Scene])
  draw.content(P(40, 172), anchor: "west", text(size: 23pt, weight: "bold")[Merged Scene])
  let rows = (
    ("960,000", "957,978", "811,733", "960,000", "3,689,711"),
    ("960,000", "960,000", "1,051,624", "960,000", "3,931,624"),
  )
  let ys = (149, 172)
  for ri in range(2) {
    let r = rows.at(ri); let y = ys.at(ri); let xs = (405, 690, 975, 1230, 1370)
    for ci in range(5) {
      let v = r.at(ci); let x = xs.at(ci)
      if x == 1370 {
        draw.content(P(x, y), anchor: "east", text(size: 23pt)[#v])
      } else {
        draw.content(P(x, y), anchor: "center", text(size: 23pt)[#v])
      }
    }
  }
})
