// =====================================================================
// 图 3.45 —— 1-癸烯的加氢 / 氢甲酰化 / 异构化反应网络示意
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_45.png（1066×455 px）
//
// 内容：
//   * 顶部三个产物框：加氢（HYD，黄）→ 癸烷；正氢甲酰化（nHYFO，绿）→ 十一醛；
//     异构氢甲酰化（isoHYFO，灰）→ 支链醛；
//   * 左侧底物框：1-癸烯（灰框 + 灰色圆标记）；
//   * 底部红色长框：异构化（ISO）生成的 2-/3-/4-/5-癸烯（顺/反），
//     之间以可逆箭头（r_ISO,2~4）相连；红色三角、蓝色倒三角、灰色左三角作标记；
//   * 竖直/水平箭头标注各反应速率 r 与 H2 / CO/H2。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 1066 : 455，宽 20 cm
#let u = 20 / 1066
#set page(width: 20cm, height: 455 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// typed-smiles 分子绘制助手（CeTZ 分组缩放）
//   x, y：分子中心（原图像素坐标）；s：缩放（键长 ≈ s cm）；
//   fs：原子标签字号；rot：旋转角；extra：透传 smiles-cetz 选项
//   （mirror / abbreviate 等）。
// ---------------------------------------------------------------------
#let mol(smiles, x, y, s: 0.36, fs: 6.5pt, rot: 0deg, extra: (:)) = {
  draw.group({
    draw.translate(P(x, y))
    draw.scale(s)
    draw.rotate(rot)
    smiles-cetz(smiles, origin: (0, 0), color: false, font-size: fs, bond-stroke: 0.35pt, ..extra)
  })
}

// 调色板（逐项取自原图）
#let c-yel  = rgb("#FDBD29") // 加氢（HYD）黄
#let c-grn  = rgb("#89C763") // 正氢甲酰化（nHYFO）绿
#let c-red  = rgb("#ED1C24") // 异构化（ISO）红
#let c-blue = rgb("#18AEE4") // 蓝色标记
#let c-gray = rgb("#939597") // 灰色标记 / 虚线
#let c-grey = rgb("#6D6E70") // 底物框灰
#let c-ink  = rgb("#222222") // 图示与文字
#let c-mol  = rgb("#2b2b2b") // 分子骨架线

// 线型
#let thin = stroke(paint: c-ink, thickness: 0.9pt)
#let arr  = stroke(paint: c-ink, thickness: 1pt)

// 函数：折线（像素坐标）
#let px-line(pts, st) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)

// 函数：圆角矩形框（用弧拟合四角；`r` 为圆角半径，px）
#let round-box(x0, y0, x1, y1, r, st, fill: none) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: fill, stroke: st)
}

// 函数：竖直箭头（向上），头部由两条斜线组成
#let arrow-up(x, y0, y1, st: arr, head: 8) = {
  draw.line(P(x, y0), P(x, y1), stroke: st)
  draw.line(P(x, y1 + head), P(x, y1), P(x - head * 0.55, y1 + head * 0.75), stroke: st)
  draw.line(P(x, y1), P(x + head * 0.55, y1 + head * 0.75), stroke: st)
}

// 函数：水平箭头（向右/向左）
#let arrow-h(x0, x1, y, dir: 1, st: arr, head: 8) = {
  let (a, b) = if dir > 0 { (x0, x1) } else { (x1, x0) }
  draw.line(P(a, y), P(b, y), stroke: st)
  draw.line(P(b - dir * head, y - head * 0.55), P(b, y), P(b - dir * head, y + head * 0.55), stroke: st)
}

// 函数：可逆箭头（上箭头向右、下箭头向左）
#let equil-arrow(x0, x1, y, gap: 8) = {
  arrow-h(x0, x1, y - gap / 2, dir: 1, head: 8)
  arrow-h(x1, x0, y + gap / 2, dir: -1, head: 8)
}

// 函数：空心正/倒/左三角形标记
#let tri-mark(x, y, dir, col, size: 11) = {
  let pts = if dir == "up" {
    ((x, y - size), (x + size * 0.9, y + size * 0.75), (x - size * 0.9, y + size * 0.75))
  } else if dir == "down" {
    ((x, y + size), (x + size * 0.9, y - size * 0.75), (x - size * 0.9, y - size * 0.75))
  } else {
    ((x - size, y), (x + size * 0.75, y - size * 0.9), (x + size * 0.75, y + size * 0.9))
  }
  draw.line(
    ..pts.map(p => P(p.at(0), p.at(1))),
    close: true,
    fill: white,
    stroke: stroke(paint: col, thickness: 1.8pt),
  )
}

// 函数：带下标的速率文字 r_xxx
#let rate(x, y, s) = draw.content(
  P(x, y),
  text(size: 11pt, fill: c-ink)[r#sub(text(size: 1.15em)[#s])],
  anchor: "center",
)

// =====================================================================
// 开始绘制
// =====================================================================
#context canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(1066, 455), fill: white, stroke: none)

  // ===================================================================
  // 顶部左侧：加氢（HYD）→ 癸烷（decane）
  // ===================================================================
  {
    draw.content(P(141, 26), text(size: 14pt, fill: c-yel)[Hydrogenation (HYD)], anchor: "center")
    round-box(19, 51, 244, 127, 6, stroke(paint: c-yel, thickness: 2.2pt))
    // 癸烷 CH3(CH2)8CH3，SMILES = CCCCCCCCCC（10 个碳）
    mol("CCCCCCCCCC", 132, 76, s: 0.49)
    draw.content(P(133, 106), text(size: 10pt, fill: c-ink)[decane], anchor: "center")
    // 黄色六边形标记
    let hc = (237, 123)
    let hp = ()
    for i in range(0, 6) {
      let a = (i * 60 + 30) * 1deg
      hp.push(P(hc.at(0) + 8 * calc.cos(a), hc.at(1) + 8 * calc.sin(a)))
    }
    draw.line(..hp, close: true, fill: white, stroke: stroke(paint: c-yel, thickness: 1.6pt))
    // 反应箭头与速率
    arrow-up(148, 173, 141)
    rate(113, 160, "HYD")
    draw.content(P(160, 158), text(size: 10pt)[H#sub[2]], anchor: "center")
  }

  // ===================================================================
  // 顶部中间：正氢甲酰化（nHYFO）→ 十一醛（undecanal）
  // ===================================================================
  {
    draw.content(P(531, 26), text(size: 14pt, fill: c-grn)[Hydroformylation (nHYFO)], anchor: "center")
    round-box(395, 51, 660, 127, 6, stroke(paint: c-grn, thickness: 2.2pt))
    // 十一醛 O=CH-(CH2)9-CH3，SMILES = {H}C(=O)CCCCCCCCCC（11 个碳）
    // mirror: "vertical" 使 H 朝上、C=O 朝下、碳链向右（与原图一致）
    mol("{H}C(=O)CCCCCCCCCC", 525, 82, s: 0.47, fs: 13pt, extra: (mirror: "vertical"))
    draw.content(P(528, 108), text(size: 9.5pt, fill: c-ink)[undecanal], anchor: "center")
    // 绿色方形标记
    draw.rect(P(648, 116), P(665, 133), fill: white, stroke: stroke(paint: c-grn, thickness: 1.8pt))
    // 反应箭头与速率
    arrow-up(529, 212, 141)
    rate(484, 160, "nHYFO")
    draw.content(P(553, 158), text(size: 10pt)[CO/H#sub[2]], anchor: "center")
  }

  // ===================================================================
  // 顶部右侧：异构氢甲酰化（isoHYFO）→ 支链醛（branched aldehydes）
  // ===================================================================
  {
    draw.content(P(883, 26), text(size: 14pt, fill: c-ink)[Hydroformylation (isoHYFO)], anchor: "center")
    round-box(793, 50, 1003, 128, 6, stroke(paint: rgb("#B3B4B6"), thickness: 2.2pt))
    // 支链醛（示例：2-丁基己醛 OHC-CH(CH2CH2CH2CH3)-CH2CH2CH2CH3），
    // SMILES = CCCCC(CCCC)C=O，abbreviate CHO 把醛基画成 OHC 标签；
    // mirror: "vertical" 使 OHC 朝上、碳链水平（与原图一致）
    mol("CCCCC(CCCC){OHC}", 912, 80, s: 0.35, fs: 12pt, extra: (mirror: "vertical"))
    draw.content(P(924, 106), text(size: 8.5pt, weight: "bold", fill: c-ink)[branched aldehydes], anchor: "center")
    // 灰色菱形标记
    let dc = (1011, 125)
    draw.line(P(dc.at(0), dc.at(1) - 10), P(dc.at(0) + 10, dc.at(1)), P(dc.at(0), dc.at(1) + 10), P(dc.at(0) - 10, dc.at(1)), close: true, fill: white, stroke: stroke(paint: c-gray, thickness: 1.8pt))
    // 箭头 1：从水平连接线分出，向上进入支链醛框
    arrow-up(869, 214, 132)
    rate(804, 164, "isoHYFO,1")
    draw.content(P(903, 156), text(size: 10pt)[CO/H#sub[2]], anchor: "center")
    // 箭头 2：从底部括号的尖峰向上进入支链醛框
    arrow-up(988, 288, 141)
    rate(917, 250, "isoHYFO,2")
    draw.content(P(1004, 240), text(size: 10pt)[CO/H#sub[2]], anchor: "center")
  }

  // ===================================================================
  // 左侧：底物 1-癸烯（1-decene）
  // ===================================================================
  {
    round-box(18, 196, 237, 253, 6, stroke(paint: c-grey, thickness: 2.2pt))
    // 1-癸烯 CH2=CH-(CH2)7-CH3，SMILES = C=CCCCCCCCC（10 个碳）
    mol("C=CCCCCCCCC", 134, 208, s: 0.40)
    draw.content(P(100, 241), text(size: 9.5pt, fill: c-ink)[1-decene], anchor: "center")
    // 灰色圆形标记
    draw.circle(P(238, 248), radius: 8 * u, fill: white, stroke: stroke(paint: c-grey, thickness: 1.8pt))

    // 水平连接线：从底物框右侧延伸到 isoHYFO,1 的竖箭头底端
    draw.line(P(237, 212), P(869, 212), stroke: arr)

    // 底物与异构化之间的竖直可逆箭头（一对半箭头，与原图一致）+ 速率 r_ISO,1
    draw.line(P(131, 258), P(131, 295), stroke: arr)
    draw.line(P(131, 258), P(123, 267), stroke: arr)
    draw.line(P(135.5, 258), P(135.5, 296), stroke: arr)
    draw.line(P(135.5, 296), P(143.5, 288), stroke: arr)
    rate(96, 278, "ISO,1")
  }

  // ===================================================================
  // 底部：异构化产物（ISO）
  // ===================================================================
  {
    // 黑色长括号线（y = 303）与右侧尖峰（通向 isoHYFO,2 箭头）
    draw.line(..((18, 321), (18, 303), (980, 303)).map(p => P(p.at(0), p.at(1))), stroke: arr)
    draw.line(P(980, 303), P(988, 286), P(996, 303), stroke: arr)
    draw.line(P(996, 303), P(1042, 303), P(1042, 321), stroke: arr)

    // 红色圆角长框
    round-box(18, 321, 1040, 405, 8, stroke(paint: c-red, thickness: 2.6pt))

    // 异构化红色标题（框下方）
    draw.content(P(131, 428), text(size: 14pt, fill: c-red)[Isomerization (ISO)], anchor: "center")

    // --- 四种癸烯结构（左端 !s 波浪键表示双键构型未指定，与原图一致） ---
    // cis/trans-2-decene：CH3!sCH=CH-(CH2)6-CH3，SMILES = C!sC=CCCCCCCC
    mol("C!sC=CCCCCCCC", 110, 350, s: 0.40)
    draw.content(P(107, 392), text(size: 10.5pt, fill: c-ink)[cis/trans-2-decene], anchor: "center")
    tri-mark(200, 392, "up", c-red)

    // cis/trans-3-decene：CH3!sCH2-CH=CH-(CH2)5-CH3，SMILES = C!sCC=CCCCCCC
    mol("C!sCC=CCCCCCC", 395, 350, s: 0.40)
    draw.content(P(386, 392), text(size: 10.5pt, fill: c-ink)[cis/trans-3-decene], anchor: "center")
    tri-mark(486, 392, "down", c-blue)

    // cis/trans-4-decene：SMILES = C!sCCC=CCCCCC
    mol("C!sCCC=CCCCCC", 658, 350, s: 0.40)
    draw.content(P(652, 392), text(size: 10.5pt, fill: c-ink)[cis/trans-4-decene], anchor: "center")
    tri-mark(756, 392, "left", c-gray)

    // cis/trans-5-decene：SMILES = C!sCCCC=CCCCC
    mol("C!sCCCC=CCCCC", 920, 350, s: 0.40)
    draw.content(P(917, 392), text(size: 10.5pt, fill: c-ink)[cis/trans-5-decene], anchor: "center")
    tri-mark(1020, 392, "left", c-gray)

    // --- 可逆箭头与速率 r_ISO,2 / 3 / 4 ---
    equil-arrow(245, 297, 364, gap: 5)
    rate(251, 342, "ISO,2")
    equil-arrow(517, 569, 364, gap: 5)
    rate(524, 342, "ISO,3")
    equil-arrow(780, 832, 364, gap: 5)
    rate(787, 342, "ISO,4")
  }
})
