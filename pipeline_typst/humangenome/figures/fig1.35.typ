// 图 1.35 —— 编码区一小段中四种基因变异：同义、错义、无义、移码
// 原图 2314×2112，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2314
#let H = 2112
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b34c9")
  let red = rgb("#d02a1e")
  let m = 8.5pt
  // A. 参考基因组
  txt(10, 80, "A.", size: 11pt, anchor: "west")
  txt(110, 80, "参考基因组", size: 10pt, anchor: "west")
  ln((95, 98), (760, 98), stroke: st(ink, 2pt))
  txt(350, 190, "DNA :", size: m, fill: blue, anchor: "west")
  txt(370, 260, "PROTEIN :", size: m, anchor: "west")
  txt(830, 190, "GTT ATAT GGA G", size: m, fill: blue, anchor: "west")
  let codons = ("GTT", "AGA", "TAT", "GGA")
  let aas = ("VAL", "ARG", "TYR", "ALA")
  for i in range(4) {
    let x = 830 + i * 190
    txt(x, 190, codons.at(i), size: m, fill: blue, anchor: "west")
    txt(x, 260, aas.at(i), size: m, anchor: "west")
    // 竖线分隔
    ln((x - 25, 140), (x - 25, 310), stroke: st(ink, 1.6pt))
  }
  ln((830 + 4 * 190 - 25, 140), (830 + 4 * 190 - 25, 310), stroke: st(ink, 1.6pt))
  txt(830 - 70, 190, "--- ", size: m, anchor: "west")
  txt(830 + 4 * 190 + 10, 190, "---", size: m, fill: blue, anchor: "west")
  txt(830 - 70, 260, "--- ", size: m, anchor: "west")
  txt(830 + 4 * 190 + 10, 260, "---", size: m, anchor: "west")
  // 阅读框标注
  txt(1600, 50, "翻译", size: 8.5pt, anchor: "west")
  txt(1600, 85, "READING", size: 8.5pt, anchor: "west")
  txt(1660, 130, "FRAME", size: 8.5pt, anchor: "west")
  arr((1680, 160), (1580, 235), col: ink, t: 1.8pt, scale: 0.7)
  // B. 变异类型
  txt(10, 450, "B.", size: 11pt, anchor: "west")
  txt(110, 450, "VARIANT TYPES", size: 10pt, anchor: "west")
  ln((95, 470), (650, 470), stroke: st(ink, 2pt))
  // 四个变异的类别与说明
  let rows = (
    ("1. SYNONYMOUS", "NO PROTEIN\nCHANGE"),
    ("2. NON-SYNONYMOUS/\n     MISSENSE", "CHANGE ONE\nAMINO ACID"),
    ("3. STOP/\n     NONSENSE", "STOP TRUNCATES\nPROTEIN"),
    ("4. FRAMESHIFT\n     (INDEL)", "INDEL SHIFTS\nREADING FRAME"),
  )
  let ys = (680, 940, 1200, 1460)
  for (i, (lab, note)) in rows.enumerate() {
    txt(70, ys.at(i) + 30, lab, size: 8.5pt, anchor: "west")
    if i < 3 {
      txt(1900, ys.at(i) + 30, note, size: 8.5pt, anchor: "west")
    } else {
      txt(1810, ys.at(i) + 10, note, size: 8.5pt, anchor: "west")
    }
  }
  // 序列矩阵
  let xs = (790, 990, 1290, 1570)
  let seqs = (
    (("GTT", "AGG", "TAT", "GGA"), ("VAL", "ARG", "TYR", "ALA"), "syn"),
    (("GTT", "GGA", "TAT", "GGA"), ("VAL", "GLY", "TYR", "ALA"), "mis"),
    (("GTT", "TGA", "TAT", "GGA"), ("VAL", "STOP", "", ""), "nons"),
    (("GTT", "AAG", "ATA", "TGG") , ("VAL", "LYS", "ILE", "TRP"), "frame"),
  )
  for i in range(4) {
    let y = ys.at(i)
    let (dna, pro, kind) = seqs.at(i)
    ln((760, y - 40), (760, y + 200), stroke: st(blue, 1.4pt))
    ln((1770, y - 40), (1770, y + 200), stroke: st(blue, 1.4pt))
    for j in range(4) {
      if dna.at(j).len() == 0 { continue }
      let x = xs.at(j)
      let c = if (kind == "syn" and j == 1) { red } else if (kind == "mis" and j == 1) { red } else if (kind == "nons" and j == 1) { red } else if (kind == "frame" and j == 1) { red } else { blue }
      txt(x, y, dna.at(j), size: m, fill: c, anchor: "west")
      let pc = if (kind == "mis" and j == 1) or (kind == "nons" and j == 1) { red } else if kind == "frame" and j == 1 { red } else { ink }
      txt(x, y + 70, pro.at(j), size: m, fill: pc, anchor: "west")
      if j < 3 { ln((x + 165, y - 30), (x + 165, y + 110), stroke: st(ink, 1.2pt)) }
    }
    if kind == "nons" {
      ln((xs.at(2) - 20, y + 70), (xs.at(3) + 80, y + 70), stroke: st(red, 2.4pt))
    }
    if kind == "frame" {
      txt(1800, y + 120, "A", size: m, fill: ink)
      // 下方插入注释
      txt(1070, 1760, "INSERTION OF 'A'", size: 8pt, anchor: "west")
      txt(1280, 1760, "A", size: 8pt, fill: red, anchor: "west")
      curve(((1080, 1735), (1060, 1680), (1040, 1600), (1050, 1520)), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.6, fill: ink))
    }
  }
})
