// =====================================================================
// 图 3.2 —— 20 种标准氨基酸按侧链性质分类
// 原图：figures/fig_3.2.png（1244×758）
// 全部 20 种氨基酸骨架式均由 typed-smiles 从 SMILES 生成；
// 分类标题与名称保留原图配色（红=带电侧链，绿=极性不带电，蓝=疏水，紫=特殊情况）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz
#import "_kit3.typ": ink, st

#let W = 1244
#let H = 758
// 键长约 17.5 像素；canvas length 决定 typed-smiles 的键长尺度
#let unit = 17.5
#let u = 14.0 / W
#let L = unit * u
#let P(x, y) = (x / unit, -y / unit)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let green = rgb("#0c8c20")
#let blue = rgb("#1414d8")
#let purple = rgb("#7030a8")

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 分类标题 ----------------
  let T(x, y, body, size: 8pt, fill: ink, weight: "bold", style: "normal") = {
    draw.content(P(x, y), anchor: "center", text(size: size, fill: fill, weight: weight, style: style, body))
  }
  T(280, 48, [带电侧链], size: 16pt, fill: red)
  T(105, 100, [中性 pH 下带正电], size: 11pt, fill: red, style: "italic")
  T(480, 100, [中性 pH 下带负电], size: 11pt, fill: red, style: "italic")
  T(890, 65, [极性不带电侧链], size: 12pt, fill: green)
  T(500, 460, [疏水性侧链], size: 17pt, fill: blue)
  T(1045, 460, [特殊情况], size: 17pt, fill: purple)

  // ---------------- 氨基酸表 ----------------
  // (名称, SMILES, 中心x, 中心y, 名称颜色, 名称dx, 名称dy)
  let list = (
    ("精氨酸", "N=C(N)NCCCC(N)C(=O)O", 85, 250, red, 0, 140),
    ("赖氨酸", "NCCCCC(N)C(=O)O", 235, 250, red, 0, 140),
    ("组氨酸", "NC(Cc1c[nH]cn1)C(=O)O", 375, 250, red, 0, 140),
    ("天冬氨酸", "NC(CC(=O)O)C(=O)O", 500, 255, red, 0, 140),
    ("谷氨酸", "NC(CCC(=O)O)C(=O)O", 630, 255, red, 0, 140),
    ("丝氨酸", "NC(CO)C(=O)O", 760, 245, green, 0, 135),
    ("苏氨酸", "NC(C(O)C)C(=O)O", 885, 250, green, 0, 145),
    ("天冬酰胺", "NC(CC(N)=O)C(=O)O", 1010, 250, green, 0, 145),
    ("谷氨酰胺", "NC(CCC(N)=O)C(=O)O", 1140, 255, green, 0, 155),
    ("丙氨酸", "NC(C)C(=O)O", 55, 590, blue, 0, 140),
    ("缬氨酸", "NC(C(C)C)C(=O)O", 160, 590, blue, 0, 145),
    ("亮氨酸", "NC(CC(C)C)C(=O)O", 270, 590, blue, 0, 145),
    ("异亮氨酸", "NC(C(C)CC)C(=O)O", 385, 590, blue, 0, 145),
    ("甲硫氨酸", "NC(CCSC)C(=O)O", 485, 590, blue, 0, 145),
    ("苯丙氨酸", "NC(Cc1ccccc1)C(=O)O", 600, 600, blue, 0, 135),
    ("酪氨酸", "NC(Cc1ccc(O)cc1)C(=O)O", 730, 590, blue, 0, 145),
    ("色氨酸", "NC(Cc1c[nH]c2ccccc12)C(=O)O", 850, 595, blue, 0, 155),
    ("半胱氨酸", "NC(CS)C(=O)O", 960, 585, purple, 0, 150),
    ("甘氨酸", "NCC(=O)O", 1055, 585, purple, 0, 130),
    ("脯氨酸", "OC(=O)C1CCCN1", 1150, 585, purple, 0, 145),
  )

  for (name, smi, cx, cy, col, dx, dy) in list {
    smiles-cetz(smi, origin: P(cx, cy), color: false, font-size: 6.2pt, bond-stroke: 0.9pt, rotation: 90deg)
    // α 碳标记（示意放在分子左侧，与原图 α 位置对应）
    T(cx - 20, cy + 2, [α], size: 7pt, fill: ink, weight: "bold", style: "italic")
    // 名称
    T(cx + dx, cy + 112, text(col, weight: "bold", size: 6.2pt, name))
  }
})
