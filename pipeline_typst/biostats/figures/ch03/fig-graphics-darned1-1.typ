// 图 3.49 —— 标注 RNA 编辑位点的核型图（按字典序排列染色体，原图 640×720，ggplot 风格）
// 每行一条灰色背景带与白色染色体条；条上短竖线标出 RNA 编辑位点类别 exReg：
// 3（粉红）、5（绿）、C（蓝）、NA（灰）。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 720
#let u = 8.5 / W
#let c3 = rgb("#F8766D")
#let c5 = rgb("#00BA38")
#let cC = rgb("#619CFF")
#let cNA = rgb("#8C8C8C")

// 按字典序排列的染色体及长度（Mb）
#let chroms = (
  ("chr1", 249), ("chr10", 135), ("chr11", 135), ("chr12", 133), ("chr13", 115),
  ("chr14", 107), ("chr15", 102), ("chr16", 90), ("chr17", 83), ("chr18", 80),
  ("chr19", 59), ("chr2", 243), ("chr20", 63), ("chr21", 48), ("chr22", 51),
  ("chr3", 198), ("chr4", 191), ("chr5", 181), ("chr6", 171), ("chr7", 159),
  ("chr8", 146), ("chr9", 141), ("chrX", 155),
)

#fig(W, H, u, P => {
  let x0 = 28
  let scale = 1.52 // 每 Mb 像素
  let row-h = 24
  let y0 = 16
  // 每条染色体
  for (i, (name, len)) in chroms.enumerate() {
    let yy = y0 + i * 28
    // 灰色背景带
    box(P, 16, yy, 545, yy + row-h, fill: rgb("#EBEBEB"), paint: none)
    // 白色染色体条
    let xe = x0 + len * scale
    box(P, x0, yy + 3, xe, yy + row-h - 3, fill: white, paint: rgb("#555555"), sw: 0.9pt)
    // 沿条随机分布的编辑位点短竖线（颜色由哈希决定）
    let n = calc.round(len / 12) + 4
    for k in range(int(n)) {
      let hsh = calc.sin(i * 13.7 + k * 7.31) * 43758.5453
      let f = hsh - calc.floor(hsh)
      let xx = x0 + f * len * scale
      let h2 = calc.sin(i * 3.1 + k * 11.7 + 0.5) * 12345.678
      let f2 = h2 - calc.floor(h2)
      let col = if f2 < 0.22 { c3 } else if f2 < 0.32 { c5 } else if f2 < 0.48 { cC } else { cNA }
      seg(P, xx, yy + 3, xx, yy + row-h - 3, paint: col, sw: 1.4pt)
    }
    // 右侧标签
    t(P, 556, yy + row-h / 2, name, size: 8pt, anchor: "start")
  }
  // x 轴刻度（0–250 Mb）
  let ay = y0 + chroms.len() * 28 + 4
  seg(P, x0, ay, x0 + 250 * scale, ay, paint: rgb("#BDBDBD"), sw: 1.5pt)
  for vi in range(6) {
    let v = vi * 50
    let xx = x0 + v * scale
    seg(P, xx, ay, xx, ay + 5, paint: rgb("#555555"), sw: 1pt)
    t(P, xx, ay + 17, str(v) + " Mb", size: 7.6pt, anchor: "center")
  }
  // 图例
  let lx = 590
  let ly = 250
  t(P, lx, ly - 18, "exReg", size: 10pt, anchor: "start")
  for (j, (lab, col)) in (("3", c3), ("5", c5), ("C", cC), ("NA", cNA)).enumerate() {
    let yy = ly + j * 24
    box(P, lx, yy, lx + 18, yy + 18, fill: col, paint: none)
    t(P, lx + 24, yy + 13, lab, size: 8pt, anchor: "start")
  }
}, size: 8pt)
