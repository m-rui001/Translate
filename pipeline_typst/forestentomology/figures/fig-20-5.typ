// 图 20.5 林分管理模型与有害生物综合治理研究需求（流程图）
// 原图 1376×1793 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 1793
#let W = 13.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 带文字的矩形框（居中多行文本）
#let box(x0, y0, x1, y1, lines, size: 10pt, hl: none) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.2pt + rgb("#222222"))
  if hl != none {
    // 半透明灰底高亮条（示意）
    draw.rect(P(hl.at(0), (y0 + y1) / 2 - 18), P(hl.at(1), (y0 + y1) / 2 + 18),
      fill: rgb("#E2E2E2"), stroke: none)
  }
  let arr = if type(lines) == str { (lines,) } else { lines }
  let n = arr.len()
  let lh-px = (size / 1pt) * 3.6
  for (i, ln) in arr.enumerate() {
    let cy = (y0 + y1) / 2 + (i - (n - 1) / 2) * lh-px
    draw.content(P((x0 + x1) / 2, cy), anchor: "center",
      text(size: size, align(center)[#ln]))
  }
}

// 实心箭头
#let arr(a, b, th: 2.2pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  stroke: (paint: rgb("#111111"), thickness: th),
  mark: (end: "stealth", fill: rgb("#111111"), scale: 0.75))

// 右侧花括号（简化为折线）
#let brace(x, y0, y1) = {
  let ym = (y0 + y1) / 2
  let d = 14
  draw.line(P(x, y0), P(x - d, y0 + 10), P(x - d, ym - 10), P(x - d - 10, ym),
    P(x - d, ym + 10), P(x - d, y1 - 10), P(x, y1), stroke: 1pt + rgb("#555555"))
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 顶部标题 ----
  box(130, 42, 790, 122, ("林分管理模型"), size: 13pt, hl: (220, 690))
  box(895, 50, 1330, 206, ("研究", "有害生物综合治理要求"), size: 13pt, hl: (1010, 1210))

  // ---- 主流程框 ----
  let bx0 = 448
  let bx1 = 780
  box(bx0, 200, bx1, 296, ("选址与", "整地"), size: 10pt)
  box(bx0, 344, bx1, 488, ("遗传材料选择：感虫", "与抗虫", "（自然或人工）"), size: 9pt)
  box(bx0, 536, bx1, 626, ("苗木生产"), size: 10pt)
  box(bx0, 680, bx1, 766, ("人工林营建"), size: 10pt, hl: (480, 748))
  box(bx0, 880, bx1, 982, ("基本营林措施，", "包括保护"), size: 9pt)
  box(bx0, 1040, bx1, 1152, ("达到“自由生长”状态", "已达成"), size: 9pt)
  box(bx0, 1210, bx1, 1372, ("林分抚育，包括", "保护与集约", "营林"), size: 9pt, hl: (510, 718))
  box(bx0, 1424, bx1, 1514, ("商业间伐"), size: 10pt)
  box(bx0, 1564, bx1, 1716, ("采伐前营林", "作业设计，包括", "危害等级"), size: 9pt, hl: (480, 748))
  box(bx0, 1742, bx1, 1786, ("采伐"), size: 10pt)

  // ---- 主流程竖向箭头 ----
  arr((614, 296), (614, 344))
  arr((614, 488), (614, 536))
  arr((614, 626), (614, 680))
  arr((614, 766), (614, 880))
  arr((614, 982), (614, 1040))
  arr((614, 1152), (614, 1210))
  arr((614, 1372), (614, 1424))
  arr((614, 1514), (614, 1564))
  arr((614, 1716), (614, 1742))

  // ---- 左侧决策支持框（两处） ----
  for (yy0, yy1) in ((870, 1040), (1200, 1370)) {
    draw.rect(P(142, yy0), P(354, yy1), fill: white, stroke: 1.2pt + rgb("#222222"))
    draw.line(P(142, (yy0 + yy1) / 2), P(354, (yy0 + yy1) / 2), stroke: 1pt + rgb("#222222"))
    draw.content(P(248, yy0 + 42), anchor: "center", text(size: 9pt, align(center)[决策支持 \ 系统]))
    draw.content(P(248, yy0 + 92), anchor: "center", text(size: 9pt, align(center)[不可接受的 \ 高象甲危害]))
    // 框 → 主流程（向左）
    arr((448, yy0 + 55), (354, yy0 + 55))
    // 框 → 左侧回路（向左）
    arr((142, yy0 + 55), (72, yy0 + 55))
  }

  // ---- 左侧大回路 ----
  draw.line(P(72, 1005), P(72, 246), stroke: 2.2pt + rgb("#111111"))
  arr((72, 246), (448, 246))
  // 底部采伐 → 左侧回路
  draw.line(P(448, 1764), P(72, 1764), stroke: 2.2pt + rgb("#111111"))
  draw.line(P(72, 1764), P(72, 1280), stroke: 2.2pt + rgb("#111111"))

  // ---- 右侧花括号与说明文字 ----
  let tx = 890
  let groups = (
    (315, 440, (
      "抗性机制",
      "选择与育种计划",
      "种源研究",
    ), none),
    (470, 640, (
      "抗性种子生产",
      "抗性材料无性繁殖：",
      "　绿篱、扦插苗、",
      "　体细胞胚发生",
      "基因工程",
    ), none),
    (660, 760, (
      "林分组成与密度",
      "对象甲影响的",
      "生态学研究",
    ), none),
    (835, 1050, (
      "密度与遮阴调控",
      "象甲防治：生物、",
      "物理、化学",
      "象甲信息化合物",
      "监测与调查技术",
      "决策支持系统、",
      "经济分析",
    ), 4),
    (1155, 1450, (
      "象甲对间伐的反应、",
      "修剪、施肥",
      "树木对象甲危害的反应",
      "象甲监测与防治",
      "同上",
      "决策支持系统、",
      "经济分析",
    ), none),
    (1505, 1735, (
      "危害等级",
      "　营林体系，",
      "　如群状择伐",
      "生长、产量与影响模型",
      "决策支持系统、",
      "经济分析",
    ), none),
  )
  for (y0, y1, lines, hlIdx) in groups {
    brace(826, y0, y1)
    let n = lines.len()
    let lh = if n >= 7 { 27 } else { 30 }
    let start = (y0 + y1) / 2 - (n - 1) * lh / 2
    for (i, ln) in lines.enumerate() {
      if hlIdx != none and i == hlIdx {
        draw.rect(P(tx - 6, start + i * lh - 15), P(tx + 265, start + i * lh + 15),
          fill: rgb("#E3E3E3"), stroke: none)
      }
      draw.content(P(tx + 125, start + i * lh), anchor: "center", text(size: 8.5pt)[#ln])
    }
  }
})
