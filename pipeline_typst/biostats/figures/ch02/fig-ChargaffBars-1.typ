// 图 2.9 —— Chargaff 表中不同物种的碱基组成条形图（原图 1920×960）
// 2 行 × 4 列面板：每个面板为某物种的 G、C、T、A 四条横向条形柱（0–20 刻度，柱可超过 20）。
#import "/figures/_vec_common.typ": *
#let W = 1920
#let H = 960
#let u = 14 / W

// 每个面板的数据：(标题, 填充色, (G, C, T, A) 数值)
#let panels = (
  ("人胸腺", rgb("#D97A2B"), (20.8, 21.0, 30.9, 32.3)),
  ("结核分枝杆菌", rgb("#4E9078"), (32.3, 31.9, 13.5, 13.9)),
  ("鸡红细胞", rgb("#4F7D8C"), (23.9, 22.8, 32.3, 31.9)),
  ("羊肝", rgb("#D26145"), (22.9, 22.7, 32.3, 32.3)),
  ("海胆", rgb("#689E14"), (17.2, 17.6, 31.8, 32.3)),
  ("小麦", rgb("#A88314"), (27.1, 27.0, 32.2, 32.3)),
  ("酵母", rgb("#008B94"), (16.9, 18.5, 32.3, 30.9)),
  ("大肠杆菌", rgb("#9B292B"), (32.0, 32.3, 29.5, 30.8)),
)

#fig(W, H, u, P => {
  let bw0 = 114 // 柱左缘
  let sx = 11.3 // 每单位像素
  let bands = ((124, 200), (213, 289), (302, 378), (391, 467))
  let labels = ("G", "C", "T", "A")
  for idx in range(8) {
    let pr = calc.floor(idx / 4)
    let pc = calc.rem(idx, 4)
    let (title, col, vals) = panels.at(idx)
    let ox = pc * 480
    let oy = pr * 480
    // 面板标题
    t(P, ox + 240, oy + 62, title, size: 12pt, weight: "bold", anchor: "center")
    // 顶部坐标轴（0,10,20）与彩色刻度标签
    seg(P, ox + 104, oy + 112, ox + 350, oy + 112, paint: col, sw: 1.4pt)
    for (v, lab) in ((0, "0"), (10, "10"), (20, "20")) {
      let xx = ox + bw0 + v * sx
      seg(P, xx, oy + 100, xx, oy + 124, paint: col, sw: 1.4pt)
      t(P, xx, oy + 88, lab, size: 10pt, fill: col, anchor: "center")
    }
    // 四条柱与左侧碱基标签
    for k in range(4) {
      let (y0, y1) = bands.at(k)
      let xx = ox + bw0 + vals.at(k) * sx
      box(P, ox + bw0, oy + y0, xx, oy + y1, fill: col, paint: black, sw: 1.2pt)
      t(P, ox + 104, oy + (y0 + y1) / 2, labels.at(k), size: 14pt, fill: col, anchor: "end")
    }
  }
}, size: 9pt)
