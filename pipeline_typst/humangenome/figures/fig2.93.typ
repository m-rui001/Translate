// 图 2.93 —— 突变率随基因组大小、有效群体大小及编码 DNA 的变化（三面板，对数坐标）
// 原图 1250×417
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1250
#let H = 417
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#222222")
  let blue = rgb("#1a1aa8")
  let teal = rgb("#1a8a8a")
  let red = rgb("#e02020")
  let brown = rgb("#8a5a3a")
  let blue2 = rgb("#4040c0")
  let red2 = rgb("#d02020")
  txt(15, 18, "A", size: 12.7pt, anchor: "west")
  txt(420, 18, "B", size: 12.7pt, anchor: "west")
  txt(850, 18, "C", size: 12.7pt, anchor: "west")
  // ---------- 面板助手 ----------
  let panel(ox, oy, pw, ph, xlab, ylab, xmin, xmax, ymin, ymax) = {
    rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1pt))
  }
  // A: 基因组大小 1e-3..1e2 Mb, 突变率 1e-11..1e-6
  let ax = 60
  let ay = 375
  let aw = 270
  let ah = 300
  let axs = (1e-3, 1e-2, 1e-1, 1e0, 1e1, 1e2)
  let ays = (1e-11, 1e-10, 1e-9, 1e-8, 1e-7, 1e-6)
  rect(ax, ay - ah, ax + aw, ay, stroke: st(o, 1pt))
  for (i, x) in axs.enumerate() {
    let px = ax + i / 5 * aw
    ln((px, ay), (px, ay + 5), stroke: st(o, 0.8pt))
    txt(px, ay + 18, "10" + super(str(i - 3)), size: 6pt)
  }
  for (i, y) in ays.enumerate() {
    let py = ay - i / 5 * ah
    ln((ax, py), (ax - 5, py), stroke: st(o, 0.8pt))
    txt(ax - 8, py, "10" + super(str(i - 11)), size: 6pt, anchor: "east", angle: 90deg)
  }
  txt(ax + aw / 2, ay + 36, "Genome Size (Mb)", size: 7.1pt)
  txt(22, ay - ah / 2, "Base-substitution Mutation Rate", size: 7.1pt, angle: 90deg)
  txt(15, ay - ah / 2 - 60, "(/ bp / generation)", size: 6.3pt, angle: 90deg)
  let alogx(x) = ax + (calc.log(x, base: 10) + 3) / 5 * aw
  let alogy(y) = ay - (calc.log(y, base: 10) + 11) / 5 * ah
  // 拟合线
  ln((alogx(0.009), alogy(3e-6)), (alogx(70), alogy(3e-10)), stroke: st(o, 0.8pt))
  // 数据点（各类）
  let dotsA = (
    (blue, 2.0, 5e-10), (blue, 2.2, 4.5e-10), (blue, 2.4, 2e-10), (blue, 3.0, 1.8e-10), (blue, 2.8, 6e-11),
    (blue, 2.0, 1e-9), (blue, 2.02, 1.05e-9), (blue, 2.1, 8e-10),
    (teal, 5.0, 6e-9), (teal, 5.5, 4e-8), (teal, 4.5, 4e-11), (teal, 4.0, 2e-11),
    (red, 0.03, 5e-7), (red, 0.05, 2.5e-8), (red, 0.06, 1.8e-8), (red, 0.065, 1.5e-8), (red, 0.07, 1.7e-8), (red, 0.08, 1.3e-8),
    (brown, 0.012, 1.2e-6), (brown, 0.017, 8e-7),
  )
  for (col, x, y) in dotsA {
    circle(alogx(x), alogy(y), 3.2, fill: col, stroke: none)
  }
  // 标注点圈
  circle(alogx(1.0), alogy(1.1e-8), 6, fill: none, stroke: st(blue, 0.8pt))
  txt(alogx(1.0) + 10, alogy(1.1e-8) - 3, "Mf", size: 6.5pt, anchor: "west")
  circle(alogx(2.0), alogy(1.1e-8), 5, fill: none, stroke: st(o, 0.6pt))
  circle(alogx(5.5), alogy(2e-10), 5, fill: none, stroke: st(o, 0.6pt))
  txt(alogx(4.5), alogy(6e-9), "Sc", size: 6pt)
  txt(alogx(8), alogy(3e-9), "Sp", size: 6pt)
  txt(alogx(20), alogy(4e-9), "Tb", size: 6pt)
  txt(alogx(30), alogy(8e-9), "Nc", size: 6pt)
  txt(alogx(50), alogy(2.5e-10), "Cr", size: 6pt)
  txt(alogx(20), alogy(2.5e-11), "Pt", size: 6pt)
  // 图例
  for (i, (col, lab)) in ((blue, "Eubacteria"), (teal, "Archaebacteria"), (o, "Eukaryotes"), (red, "Double-stranded viruses"), (brown, "Single-stranded viruses")).enumerate() {
    circle(ax + 12, ay - 130 + i * 15, 3.2, fill: col, stroke: none)
    txt(ax + 20, ay - 130 + i * 15, lab, size: 6pt, anchor: "west")
  }
  // ---------- B ----------
  let bx = 480
  let by = 375
  let bw = 270
  let bh = 300
  rect(bx, by - bh, bx + bw, by, stroke: st(o, 1pt))
  for (i, lab) in ("10⁵", "10⁶", "10⁷", "10⁸", "10⁹").enumerate() {
    let x = bx + i / 4 * bw
    ln((x, by), (x, by + 5), stroke: st(o, 0.8pt))
    txt(x, by + 18, lab, size: 6pt)
  }
  for (i, lab) in ("10⁻¹¹", "10⁻¹⁰", "10⁻⁹", "10⁻⁸").enumerate() {
    let y = by - i / 3 * bh
    ln((bx, y), (bx - 5, y), stroke: st(o, 0.8pt))
    txt(bx - 8, y, lab, size: 6pt, anchor: "east", angle: 90deg)
  }
  txt(bx + bw / 2, by + 36, "Effective Population Size", size: 7.1pt)
  txt(440, by - bh / 2, "Base-substitution Mutation Rate", size: 7.1pt, angle: 90deg)
  txt(428, by - bh / 2 - 60, "(/ bp / generation)", size: 6.3pt, angle: 90deg)
  let blogx(x) = bx + (calc.log(x, base: 10) - 5) / 4 * bw
  let blogy(y) = by - (calc.log(y, base: 10) + 11) / 3 * bh
  ln((blogx(1e5), blogy(4e-8)), (blogx(1.0e8), blogy(1e-11)), stroke: st(o, 0.8pt))
  ln((blogx(1e5), blogy(2e-8)), (blogx(3e8), blogy(7e-11)), stroke: st(o, 0.8pt))
  let dotsB = (
    (blue, 6e5, 1.1e-8), (blue, 5e6, 1.8e-9), (blue, 2e7, 3.3e-10), (blue, 8e7, 3e-10), (blue, 2.5e8, 1.2e-10),
    (o, 3e5, 2.4e-9), (o, 1e6, 5e-9), (o, 1.8e6, 1.5e-9), (o, 5e6, 4e-10), (o, 2e7, 3e-10), (o, 4e7, 6e-11), (o, 2e8, 2e-11),
    (blue, 1.6e7, 5e-10), (blue, 3e7, 3.5e-10), (blue, 1.2e8, 2.8e-10), (blue, 6e8, 1.6e-10),
  )
  for (col, x, y) in dotsB {
    circle(blogx(x), blogy(y), 3.2, fill: col, stroke: none)
  }
  let lblB = (("Mf", 6e5, 1.1e-8), ("Nc", 2e6, 5e-9), ("Pf", 3e5, 2.4e-9), ("Tb", 4e6, 2e-9), ("Sp", 1.8e6, 1.5e-9), ("Hp", 9e7, 1.8e-9), ("Pa", 1.6e7, 5e-10), ("Bs", 3e7, 3.5e-10), ("Sa", 2e7, 3.3e-10), ("Sc", 5e6, 4e-10), ("Cr", 1e7, 8e-11), ("Ec", 1.2e8, 2.8e-10), ("Tt", 8e7, 3e-10), ("Se", 6e8, 1.6e-10), ("Pt", 2e8, 2e-11))
  for (lab, x, y) in lblB {
    txt(blogx(x) + 5, blogy(y) - 3, lab, size: 6.5pt, anchor: "west")
  }
  // ---------- C ----------
  let cx = 915
  let cy = 375
  let cw = 270
  let ch = 300
  rect(cx, cy - ch, cx + cw, cy, stroke: st(o, 1pt))
  for (i, lab) in ("10⁴", "10⁵", "10⁶", "10⁷", "10⁸", "10⁹").enumerate() {
    let x = cx + i / 5 * cw
    ln((x, cy), (x, cy + 5), stroke: st(o, 0.8pt))
    txt(x, cy + 18, lab, size: 6pt)
  }
  for (i, lab) in ("10⁻⁴", "10⁻³", "10⁻²", "10⁻¹", "10⁰").enumerate() {
    let y = cy - i / 4 * ch
    ln((cx, y), (cx - 5, y), stroke: st(o, 0.8pt))
    txt(cx - 8, y, lab, size: 6pt, anchor: "east", angle: 90deg)
  }
  txt(cx + cw / 2, cy + 36, "Effective Population Size", size: 7.1pt)
  txt(880, cy - ch / 2, "Mutations / coding DNA / generation", size: 7.1pt, angle: 90deg)
  let clogx(x) = cx + (calc.log(x, base: 10) - 4) / 5 * cw
  let clogx2(x) = cx + (calc.log(x, base: 10) - 4.7) / 4.3 * cw
  let clogy(y) = cy - (calc.log(y, base: 10) + 4) / 4 * ch
  ln((clogx(2e5), clogy(0.1)), (clogx(1e9), clogy(5e-4)), stroke: st(o, 0.8pt))
  let dotsC = (
    (red2, 2.2e4, 1.0), (red2, 2.4e4, 0.42), (red2, 3e5, 0.3), (red2, 1e6, 0.10), (red2, 3e6, 0.055), (red2, 2e6, 0.04),
    (o, 5e4, 0.025), (o, 2e6, 0.03), (o, 3e6, 0.02), (o, 8e6, 0.005), (o, 3e7, 0.002), (o, 1e8, 0.0008),
    (blue, 1e6, 0.006), (blue, 4e6, 0.004), (blue, 2e7, 0.0012), (blue, 5e7, 0.001), (blue, 3e8, 0.0002), (blue, 5e8, 0.00012),
  )
  for (col, x, y) in dotsC {
    circle(clogx(x), clogy(y), 3.2, fill: col, stroke: none)
  }
  for (lab, x, y) in (("Mus", 2.2e4, 1.0), ("Homo", 2.4e4, 0.42), ("Arabidopsis", 3e5, 0.3), ("Drosophila", 1e6, 0.10), ("Caenorhabditis", 3e6, 0.055)) {
    txt(clogx(x) + 6, clogy(y) - 2, lab, size: 6.5pt, anchor: "west")
  }
  for (i, (col, lab)) in ((o, "Unicellular eukaryotes"), (blue, "Eubacteria"), (red, "Multicellular eukaryotes")).enumerate() {
    circle(cx + 15, cy - 95 + i * 15, 3.2, fill: col, stroke: none)
    txt(cx + 24, cy - 95 + i * 15, lab, size: 6pt, anchor: "west")
  }
})
