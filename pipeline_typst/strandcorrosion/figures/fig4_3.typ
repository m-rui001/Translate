// 图 4.3 各拉拔试件裂缝分布与裂缝宽度实测值（S 系列与 R 系列共 22 个试件，示意重绘）
#set page(width: 15cm, height: 9.93cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 5.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 9.93)

  // 试件列表：(编号, 类型 S/R, 裂缝数量)
  let panels = (
    ("S-0", 7), ("S-1", 7), ("S-2", 8), ("S-3", 8),
    ("S-4", 8), ("S-5", 9), ("S-6", 9), ("S-7", 9),
    ("S-8", 10), ("S-9", 10), ("R-0", 8), ("R-1", 8),
    ("R-2", 9), ("R-3 (1)", 9), ("R-3 (3)", 9), ("R-4 (1)", 9),
    ("R-4 (2)", 9), ("R-5", 10), ("R-6 (1)", 10), ("R-6 (3)", 10),
    ("R-7 (1)", 10), ("R-7 (4)", 10),
  )
  let cols = 4
  let cw = 3.5
  let ch = 1.42
  let x0 = 0.45
  let y0 = 9.35
  for (i, p) in panels.enumerate() {
    let col = calc.rem(i, cols)
    let row = calc.floor(i / cols)
    let x = x0 + col * cw
    let ytop = y0 - row * ch
    let isR = p.at(0).starts-with("R")
    let nc = p.at(1)
    let w = 3.2
    let h = 0.72
    // 试件侧面（长条梁）
    rect((x, ytop - h), (x + w, ytop), fill: luma(247), stroke: 0.55pt + ink)
    // 底部锈蚀段（蓝色粗线，S 系列）或部分段（R 系列）
    if not isR {
      line((x + 0.45, ytop - h * 0.25), (x + w - 0.45, ytop - h * 0.25), stroke: 1.8pt + blue)
    } else {
      line((x + 0.85, ytop - h * 0.25), (x + w - 0.85, ytop - h * 0.25), stroke: 1.8pt + blue)
    }
    // 裂缝线（竖向 sine 线）
    for k in range(nc) {
      let cx = x + 0.35 + k * (w - 0.7) / calc.max(1, nc - 1)
      wavy((cx, ytop - h * 0.22), (cx + 0.04, ytop - 0.08), amp: 0.025, n: 6, seed: i * 9 + k, th: 0.45pt)
      // 裂缝宽度数字（仅标于部分裂缝，原图每缝均有小数字）
      if k < 7 {
        lbl(cx, ytop - h - 0.16, [0.#(10 + calc.rem(i * 3 + k * 7, 28))], size: 4.4pt, fill: luma(60))
      }
    }
    // 试件编号（左上）
    lbl(x + 0.06, ytop + 0.12, p.at(0), anchor: "west", size: 6pt, weight: "bold")
    // 平均裂缝宽度 W_ave
    lbl(x + w, ytop - h - 0.16, [$W_"ave"=$0.#(5 + calc.rem(i, 5))], anchor: "east", size: 4.6pt, weight: "bold")
  }
})
