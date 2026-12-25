// 图 9.4 —— β-内酰胺类抗生素的核心结构与 R 基团（中文重绘）
// 上：青霉素类、头孢菌素类、单环 β-内酰胺类、碳青霉烯类母核及 β-内酰胺环
// 下：青霉素 G、青霉素 V、氨苄西林、阿莫西林、甲氧西林的 R 基团、抗菌谱与给药途径
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1050
#let H = 700
#let wcm = 15.0
#let u = wcm / W
#let L = 0.36
#let P(x, y) = (x * u / L, -y * u / L)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

#let ink = rgb("#263845")
#let mag = rgb("#c040a0")
#let tbl = rgb("#e6eef6")
#let tblb = rgb("#7a9ab8")

#let mol(smiles, x, y, fs: 9.2pt) = smiles-cetz(smiles, origin: P(x, y), color: false, font: "Arial",
  font-size: fs, bond-stroke: 1.15pt)

// β-内酰胺环标注与指示箭头
#let blactam(cx) = {
  draw.content(P(cx - 88, 88), anchor: "center", text(size: 8.6pt, fill: mag)[β-内酰胺环])
  draw.line(P(cx - 28, 100), P(cx - 8, 110), stroke: (paint: mag, thickness: 2.2pt),
    mark: (end: "stealth", fill: mag, scale: 1.25))
}
#let subname(cx, s) = {
  draw.content(P(cx, 208), anchor: "center", text(size: 10pt, weight: "bold", fill: ink)[#s])
}

// 表格单元格
#let cell(x0, y0, x1, y1, fill: white) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: (paint: tblb, thickness: 1.1pt))
}
#let ctext(x, y0, lines, size: 9.4pt, dy: 22, weight: "regular") = {
  for (i, ln) in lines.enumerate() {
    draw.content(P(x, y0 + i * dy), anchor: "center", text(size: size, weight: weight, fill: ink)[#ln])
  }
}

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：四个 β-内酰胺类母核 =================
  let centers = (158, 416, 654, 910)

  // 1 青霉素类
  blactam(centers.at(0))
  mol("{R}C(=O)NC1C(=O)N2C1SC(C)(C)C2C(=O)O", centers.at(0), 78, fs: 9.0pt)
  subname(centers.at(0), [青霉素类])

  // 2 头孢菌素类
  blactam(centers.at(1))
  mol("{R}C(=O)NC1C(=O)N2C1SCC=C2C(=O)O", centers.at(1), 78, fs: 9.0pt)
  subname(centers.at(1), [头孢菌素类])

  // 3 单环 β-内酰胺类
  blactam(centers.at(2))
  mol("{R}C(=O)NC1C(=O)N1S(=O)(=O)O", centers.at(2), 78, fs: 9.0pt)
  subname(centers.at(2), [单环 β-内酰胺类])

  // 4 碳青霉烯类
  blactam(centers.at(3))
  mol("{R}SC1=C(C(=O)O)N2C(=O)C1N2C(C)C(O)C", centers.at(3), 78, fs: 9.0pt)
  subname(centers.at(3), [碳青霉烯类])

  // ================= 表格 =================
  let cx = (30, 196, 358, 520, 682, 844, 1006)
  let ry = (255, 367, 435, 567, 663)
  let mid = (cx.at(0) + cx.at(1)) / 2

  // 首列（浅蓝底）
  cell(30, 255, 196, 663, fill: tbl)
  draw.content(P(mid, 311), anchor: "center", text(size: 10.2pt, weight: "bold", fill: ink)[R 基团])
  draw.content(P(mid, 401), anchor: "center", text(size: 10.2pt, weight: "bold", fill: ink)[药物名称])
  draw.content(P(mid, 495), anchor: "center", text(size: 10.2pt, weight: "bold", fill: ink)[抗菌谱])
  draw.content(P(mid, 615), anchor: "center", text(size: 10.2pt, weight: "bold", fill: ink)[给药途径])

  // 数据单元格
  for c in range(1, 6) {
    for r in range(0, 4) {
      cell(cx.at(c), ry.at(r), cx.at(c + 1), ry.at(r + 1), fill: white)
    }
  }

  // ---- 第 1 行：R 基团（骨架式）----
  // 青霉素 G
  draw.content(P(212, 311), anchor: "east", text(size: 9.4pt, weight: "bold")[R—])
  mol("Cc1ccccc1", 286, 305, fs: 9.2pt)
  // 青霉素 V
  draw.content(P(374, 311), anchor: "east", text(size: 9.4pt, weight: "bold")[R—])
  mol("COCc1ccccc1", 448, 305, fs: 9.2pt)
  // 氨苄西林
  draw.content(P(536, 311), anchor: "east", text(size: 9.4pt, weight: "bold")[R—])
  mol("NC(c1ccccc1)C", 610, 305, fs: 9.0pt)
  // 阿莫西林
  draw.content(P(698, 311), anchor: "east", text(size: 9.4pt, weight: "bold")[R—])
  mol("NC(c1ccc(O)cc1)C", 772, 305, fs: 9.0pt)
  // 甲氧西林
  draw.content(P(860, 311), anchor: "east", text(size: 9.4pt, weight: "bold")[R—])
  mol("COc1cccc(OC)c1C", 932, 305, fs: 8.8pt)

  // ---- 第 2 行：药物名称 ----
  let names = ([青霉素 G], [青霉素 V], [氨苄西林], [阿莫西林], [甲氧西林])
  for (c, nm) in names.enumerate() {
    draw.content(P((cx.at(c + 1) + cx.at(c + 2)) / 2, 401), anchor: "center",
      text(size: 9.8pt, weight: "medium", fill: ink)[#nm])
  }

  // ---- 第 3 行：抗菌谱 ----
  ctext(277, 487, ([G⁺ 及少数], [G⁻]), size: 9.2pt, dy: 22)
  ctext(439, 487, ([与青霉素 G], [相似]), size: 9.2pt, dy: 22)
  ctext(601, 476, ([G⁺ 及更多], [G⁻；强于], [青霉素]), size: 9.2pt, dy: 22)
  ctext(763, 487, ([与氨苄西林], [相似]), size: 9.2pt, dy: 22)
  ctext(925, 465, ([仅 G⁺（包括], [产 β-内酰胺], [酶菌株）]), size: 8.9pt, dy: 22)

  // ---- 第 4 行：给药途径 ----
  ctext(277, 606, ([胃肠外给药],), size: 9.2pt)
  ctext(439, 606, ([口服],), size: 9.2pt)
  ctext(601, 595, ([胃肠外及], [口服]), size: 9.2pt, dy: 22)
  ctext(763, 595, ([口服（优于], [氨苄西林）]), size: 9.2pt, dy: 22)
  ctext(925, 606, ([胃肠外给药],), size: 9.2pt)
})
