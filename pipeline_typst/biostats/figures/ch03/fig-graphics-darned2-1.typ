// 图 3.50 —— 改进版 RNA 编辑位点核型图（按 chr1..chr22, chrX, chrY 顺序，原图 800×960）
// 更高更窄的排列，每行一条染色体条与对应编辑位点标记；右侧图例同图 3.49。
#import "/figures/_vec_common.typ": *
#let W = 800
#let H = 960
#let u = 9 / W
#let c3 = rgb("#F8766D")
#let c5 = rgb("#00BA38")
#let cC = rgb("#619CFF")
#let cNA = rgb("#8C8C8C")

#let chroms = (
  ("chr1", 249), ("chr2", 243), ("chr3", 198), ("chr4", 191), ("chr5", 181),
  ("chr6", 171), ("chr7", 159), ("chr8", 146), ("chr9", 141), ("chr10", 135),
  ("chr11", 135), ("chr12", 133), ("chr13", 115), ("chr14", 107), ("chr15", 102),
  ("chr16", 90), ("chr17", 83), ("chr18", 80), ("chr19", 59), ("chr20", 63),
  ("chr21", 48), ("chr22", 51), ("chrX", 155), ("chrY", 57),
)

#fig(W, H, u, P => {
  let x0 = 30
  let scale = 1.62
  let row-h = 26
  let y0 = 14
  for (i, (name, len)) in chroms.enumerate() {
    let yy = y0 + i * 36
    box(P, 16, yy, 610, yy + row-h, fill: rgb("#EBEBEB"), paint: none)
    let xe = x0 + len * scale
    box(P, x0, yy + 4, xe, yy + row-h - 4, fill: white, paint: rgb("#555555"), sw: 1pt)
    let n = calc.round(len / 9) + 5
    for k in range(int(n)) {
      let hsh = calc.sin(i * 9.3 + k * 5.71 + 1) * 43758.5453
      let f = hsh - calc.floor(hsh)
      let xx = x0 + f * len * scale
      let h2 = calc.sin(i * 4.7 + k * 13.1 + 0.3) * 12345.678
      let f2 = h2 - calc.floor(h2)
      let col = if f2 < 0.25 { c3 } else if f2 < 0.38 { c5 } else if f2 < 0.56 { cC } else { cNA }
      seg(P, xx, yy + 4, xx, yy + row-h - 4, paint: col, sw: 1.3pt)
    }
    t(P, 620, yy + row-h / 2, name, size: 8pt, anchor: "start")
  }
  let ay = y0 + chroms.len() * 36 + 6
  seg(P, x0, ay, x0 + 250 * scale, ay, paint: rgb("#BDBDBD"), sw: 1.5pt)
  for vi in range(6) {
    let v = vi * 50
    let xx = x0 + v * scale
    seg(P, xx, ay, xx, ay + 6, paint: rgb("#555555"), sw: 1pt)
    t(P, xx, ay + 18, str(v) + " Mb", size: 7.6pt, anchor: "center")
  }
  // 图例
  let lx = 700
  let ly = 380
  t(P, lx, ly - 18, "exReg", size: 10pt, anchor: "start")
  for (j, (lab, col)) in (("3", c3), ("5", c5), ("C", cC), ("NA", cNA)).enumerate() {
    let yy = ly + j * 26
    box(P, lx, yy, lx + 20, yy + 20, fill: col, paint: none)
    t(P, lx + 26, yy + 14, lab, size: 8.5pt, anchor: "start")
  }
}, size: 8pt)
