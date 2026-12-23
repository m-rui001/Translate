// =====================================================================
// 图 4.28 —— CO 插入 / 钯催化末端烯烃烷氧羰基化制线性二酯
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_28.png（581×154 px）
//
// 有机分子骨架全部用 typed-smiles（SMILES → 骨架式）绘制：
//   左侧反应物：10-十一碳烯酸甲酯（甲基 10-十一碳烯酸酯）
//       SMILES  {MeO}C(=O){(CH_2)_(7)}C=C
//       = MeO–C(=O)–(CH₂)₇–CH=CH₂（{MeO} 为甲氧基文字标签，
//         {(CH_2)_(7)} 为重复亚甲基链的文字标签）
//   右侧产物：线性二酯 MeO–C(=O)–(CH₂)₉–C(=O)–OMe
//       SMILES  {MeO}C(=O){(CH_2)_(9)}C(=O){>OMe}
// 其余文字、箭头、条件用 CeTZ 按原图像素坐标摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 14
#let H = 154
#let u = W / 581
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 分子骨架的键长（cm）：typed-smiles 在 CeTZ 中以 30pt × s 为一个键长单位
#let s = 0.55
// 画布单位：1 个键长单位 = 30pt × s（约 0.42 cm）
#let LEN = 30pt * s
// 1 个画布单位对应的厘米数，用于把原图像素坐标换算成画布单位
#let F = s * 30 / 28.3464567
// 原图像素 → 画布坐标（左上原点，y 向下 → 画布 y 向上）
#let P(x, y) = (x * u / F, -y * u / F)

#let c-ink = rgb("#1A1A1A")
// 反应箭头线宽
#let arrow-st = stroke(paint: c-ink, thickness: 1.3pt)

// 居中文字
#let lbl(x, y, body, size: 12pt, weight: "regular", style: "normal") = {
  draw.content(P(x, y),
    text(size: size, weight: weight, style: style, fill: c-ink, body),
    anchor: "center")
}

#context canvas(length: LEN, {
  // 白色底板固定整页边界
  draw.rect(P(0, 0), P(581, 154), fill: white, stroke: none)

  // ================= 左侧：反应物（甲基 10-十一碳烯酸酯） =================
  // MeO–C(=O)–(CH₂)₇–CH=CH₂（carbonyl O 朝上、烯键朝右下，与原图一致）
  smiles-cetz(
    "{MeO}C(=O){(CH_2)_(7)}C=C",
    origin: P(66, 56), color: false, scale: s, font-size: 8pt,
  )

  // ================= 反应箭头与条件 =================
  // 水平主箭头：x 163 → 318，y = 58
  draw.line(P(163, 58), P(318, 58), stroke: arrow-st)
  draw.line(P(318, 58), P(304, 49), stroke: arrow-st)
  draw.line(P(318, 58), P(304, 67), stroke: arrow-st)

  // 箭头上方：CO / [Pd]
  lbl(236, 21, [CO])
  lbl(239, 43, [[Pd]])

  // 箭头下方第一行：MeOH/n-dodecane（MeOH 粗体，n 斜体）
  draw.content(P(236, 91),
    text(size: 12.5pt, fill: c-ink)[
      #text(weight: "bold")[MeOH]/#emph[n]-dodecane
    ], anchor: "center")
  // 箭头下方第二行：90°C, 30 bar CO, 2 h
  lbl(234, 112, [90°C, 30 bar CO, 2 h], size: 12.5pt)

  // ================= 右侧：线性二酯产物 =================
  // MeO–C(=O)–(CH₂)₉–C(=O)–OMe：两端羰基 O 均朝上，OMe 在右端
  smiles-cetz(
    "{MeO}C(=O){(CH_2)_(9)}C({OMe})=O",
    origin: P(458, 55), color: false, scale: s, font-size: 8pt,
  )

  // 产物说明两行文字
  lbl(458, 111, [linear product], size: 12.5pt, weight: "bold")
  lbl(461, 134, [extracted product = 0.6-1.2 g], size: 12.5pt)
})
