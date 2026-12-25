// 图 3.14 —— 全球人群的祖源结构：A. STRUCTURE 条形图 B. 群体聚类树（按地区着色）
// 原图 1280×1280
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1280
#let H = 1280
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let regcol = (rgb("#e8405a"), rgb("#8a5a2a"), rgb("#3a9a3a"), rgb("#2a8ad0"), rgb("#f0a030"), rgb("#3a3ad0"), rgb("#8a2a8a"))
  // 地区分组：名, 颜色索引, 群体列表
  let groups = (
    ("Africa", 0, ("San", "Mbuti", "Biaka", "Yoruba", "Mandenka", "Bantu", "Mozabite")),
    ("Mid.East", 1, ("Bedouin", "Palestinian", "Druze")),
    ("Europe", 2, ("Adygei", "Sardinian", "Tuscan", "Italian", "French", "Orcadian", "Basque", "Russian")),
    ("C.S.Asia", 3, ("Makrani", "Balochi", "Brahui", "Kalash", "Burusho", "Pathan", "Sindhi", "Uygur")),
    ("E.Asia", 4, ("Hazara", "Yakut", "Mongolian", "Oroqen", "Hezhen", "Daur", "Xibo", "Tu", "Mongola", "Naxi", "Yi", "Yizu", "Han", "Japanese", "Tujia", "She", "Miaozu", "Lahu", "Dai", "Cambodian")),
    ("Oceania", 5, ("Papuan", "Melanesian")),
    ("America", 6, ("Pima", "Maya", "Colombian", "Karitiana", "Surui")),
  )
  let total = 0
  for g in groups { total += g.at(2).len() }
  let x0 = 19
  let barw = 1245
  let cw = barw / total
  txt(12, 22, "A", size: 14pt, weight: "bold", anchor: "west")
  let xi = x0
  // 先画地区顶栏线段与标签、底部群体标签
  for (gname, ci, pops) in groups {
    let gx0 = xi
    let gw = pops.len() * cw
    ln((gx0, 60), (gx0 + gw, 60), stroke: st(regcol.at(ci), 2.4pt))
    txt(gx0 + gw / 2, 42, gname, size: 8pt)
    for (pi, pname) in pops.enumerate() {
      let px = gx0 + pi * cw
      // 各群体的祖源成分（用确定性混合模拟）
      let comps = (
        if ci == 0 { (0.95, 0.03, 0, 0, 0, 0, 0) } else if ci == 1 { (0.25, 0.6, 0, 0, 0.1, 0, 0) } else if ci == 2 { (0.02, 0.08, 0.85, 0, 0.02, 0, 0) } else if ci == 3 { (0, 0.05, 0.1, 0.78, 0.01, 0, 0) } else if ci == 4 { (0, 0, 0.02, 0.02, 0.92, 0.02, 0) } else if ci == 5 { (0, 0, 0, 0.1, 0.02, 0.86, 0) } else { (0, 0, 0, 0, 0.15, 0, 0.83) }
      )
      // 每个群体条带内部再细分（模拟个体变异）
      let ytop = 68
      let ybot = 350
      for k2 in range(7) {
        let frac = comps.at(k2)
        if frac > 0.005 {
          let y1 = ytop + (1 - frac) * (ybot - ytop)
          rect(px, y1, px + cw - 0.3, ybot, fill: regcol.at(k2), stroke: none)
        }
      }
      // 加一点混杂细条
      for j in range(4) {
        let vx = px + cw * (0.2 + 0.2 * j)
        let mixc = if ci == 4 { regcol.at(0) } else if ci == 0 { regcol.at(4) } else if ci == 2 { regcol.at(4) } else { regcol.at(2) }
        if calc.rem(pi * 7 + j * 3, 5) == 0 {
          rect(px, ytop + (0.82 - 0.05 * ci) * (ybot - ytop), px + cw - 0.3, ybot, fill: mixc.transparentize(70%), stroke: none)
        }
      }
      // 底部群体名
      txt(px + cw / 2, 360, pname, size: 6.5pt, angle: 90deg)
    }
    xi += gw
  }
  // 外框
  rect(x0, 68, x0 + barw, 350, stroke: st(o, 1.2pt))
  // 分隔线
  xi = x0
  for (gname, ci, pops) in groups {
    xi += pops.len() * cw
    ln((xi, 68), (xi, 350), stroke: st(o, 1.2pt))
  }
  // 图例
  let lx = 560
  for (i, g) in groups.enumerate() {
    let yy = 385 + i * 16
    rect(lx + i * 100, yy, lx + 14 + i * 100, yy + 10, fill: regcol.at(g.at(1)), stroke: none)
    txt(lx + 18 + i * 100, yy + 6, g.at(0), size: 7pt, anchor: "west")
  }
  // ---------- B 系统发育树 ----------
  txt(880, 455, "B", size: 14pt, weight: "bold", anchor: "west")
  // 按颜色分组的叶标签（自底向上）
  let leaves = (
    (6, "Surui"), (6, "Karitiana"), (6, "Colombian"), (6, "Maya"), (6, "Pima"),
    (5, "Melanesian"), (5, "Papuan"),
    (4, "Cambodian"), (4, "Dai"), (4, "Lahu"), (4, "Miaozu"), (4, "She"), (4, "Tujia"), (4, "Japanese"), (4, "Han"), (4, "Yizu"), (4, "Naxi"), (4, "Tu"), (4, "Xibo"), (4, "Mongola"), (4, "Mongolian"), (4, "Hezhen"), (4, "Daur"), (4, "Oroqen"), (4, "Yakut"),
    (3, "Uygur"), (3, "Hazara"), (3, "Burusho"), (3, "Kalash"), (3, "Pathan"), (3, "Sindhi"), (3, "Makrani"), (3, "Brahui"), (3, "Balochi"),
    (2, "Adygei"), (2, "Russian"), (2, "Orcadian"), (2, "French"), (2, "Basque"), (2, "Italian"), (2, "Sardinian"), (2, "Tuscan"),
    (1, "Druze"), (1, "Palestinian"), (1, "Bedouin"), (1, "Mozabite"),
    (0, "Yoruba"), (0, "Mandenka"), (0, "Bantu"), (0, "Biaka Pygmies"), (0, "Mbuti Pygmies"), (0, "San"),
  )
  let ly0 = 500
  let ldy = 14.5
  let basex = 700
  let spine = 600
  // 用阶梯式树干近似：每叶向左连接到主干，主干以阶梯收缩
  let n = leaves.len()
  for (i, (ci, lab)) in leaves.enumerate() {
    let y = ly0 + (n - 1 - i) * ldy
    let xlen = 60 + calc.rem(i * 6, 4) * 14
    ln((basex - xlen, y), (basex, y), stroke: st(o, 0.7pt))
    txt(basex + 4, y, lab, size: 8pt, fill: regcol.at(ci), anchor: "west")
  }
  // 竖直主干（自底向上，x 逐级右移）
  let prevy = ly0 + (n - 1) * ldy
  for i in range(n) {
    let y = ly0 + (n - 1 - i) * ldy
    let x = 500 + i * 4
    if i > 0 {
      ln((x, y), (x, prevy), stroke: st(o, 0.7pt))
    }
    ln((x, y), (basex - (60 + calc.rem(i * 6, 4) * 14), y), stroke: st(o, 0.7pt))
    prevy = y
  }
  // 根部星号
  txt(470, ly0 + (n - 1) * ldy - 12, "*", size: 12pt)
})
