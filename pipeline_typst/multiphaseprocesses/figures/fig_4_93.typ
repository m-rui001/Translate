// =====================================================================
// 图 4.93 —— 二氧化硅纳米球表面改性后的颗粒性质
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_93.png（1062×735 px）
//
// 表格内容（5 列 × 5 行）：
//   Particle type | 50TMES | 50C18n- | 50C18n+ | 100C18n+
//   Surface modification：四种硅烷结构式 + 英文名称
//   ζ-Potential [mV]：-44 ± 3, -50 ± 3, +53 ± 4, +53 ± 4
//   Contact angle [°]：四幅接触角照片（含角度标注）+ 39±2, 113±3, 107±4, 105±3
//   AFM scan of particle layer / RMS roughness [nm]：四幅 AFM 高度图 + 10±2, 13±4, 17±4, 29±8
//
// 四种硅烷的结构式按原图逐键绘制：保留原图的 H₃C/CH₃/OCH₃ 缩写标签与
// [CH₂]₁₆ 括号长链写法，键与标签坐标均取自原图像素；其余文字、表格线、
// 照片示意、AFM 热图均用 CeTZ 按原图像素坐标绘制。
// 照片与 AFM 高度图为矢量示意近似（位置、尺寸、文字、色标与原图对应）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1062×735，宽 18 cm
#let W = 18
#let u = W / 1062 // 1 原图像素 = u cm
// typed-smiles 的键长由 canvas 的 length 决定：令 1 键长 = 22 px
#let bond-px = 20
#let L = bond-px * u
#set page(width: W * 1cm, height: 735 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

// 画布坐标：以「键长」为单位（1 单位 = 22 原图像素）
#let P(x, y) = (x / bond-px, -y / bond-px)

#let c-ink = rgb("#1A1A1A")
#let font-main = 10pt
#let font-name = 8.5pt

// 居中文字
#let ctext(x, y, body, size: font-main, weight: "regular") = draw.content(
  P(x, y), anchor: "center", text(size: size, weight: weight, fill: c-ink, body),
)

// ---------------------------------------------------------------------
// 接触角照片（矢量示意近似）
//   x0..x1, y0..y1：照片矩形；dome 参数控制液滴轮廓
// ---------------------------------------------------------------------
#let photo-bg(x0, x1, y0, y1) = {
  // 浅灰背景（中部略亮，模拟背光）
  draw.rect(P(x0, y0), P(x1, y1), fill: gradient.linear(rgb("#F4F5F7"), rgb("#C9CCD0"), rgb("#E8E9EB"), angle: -90deg), stroke: none)
}

// 平展基底暗带（照片下部）
#let photo-substrate(x0, x1, ytop, ybot) = {
  let g = gradient.linear(rgb("#1B1D20"), rgb("#05060A"), rgb("#101114"), angle: -90deg)
  draw.rect(P(x0, ytop), P(x1, ybot), fill: g, stroke: none)
}

// 座滴轮廓（暗色椭圆冠 + 白色高光孔）
#let sessile(cx, cy, rx, ry, hole-x: none, hole-y: none, hole-rx: 0, hole-ry: 0, hole-fill: rgb("#F7F8F9")) = {
  let g = gradient.linear(rgb("#3C4046"), rgb("#0B0D12"), rgb("#05060A"), angle: -110deg)
  // 注意：P() 的 1 坐标单位 = bond-px（20）个原图像素，因此半径要写“像素 / bond-px”，
  // 不能乘 u（u 是厘米/像素的换算系数，只在 canvas length 已设为 cm 时才对）。
  draw.circle(P(cx, cy), radius: (rx / bond-px, ry / bond-px), fill: g, stroke: none)
  if hole-rx > 0 {
    draw.circle(
      P(if hole-x == none { cx } else { hole-x }, if hole-y == none { cy } else { hole-y }),
      radius: (hole-rx / bond-px, hole-ry / bond-px), fill: hole-fill, stroke: none,
    )
  }
}

// 绿色角度标注
#let angle-label(x, y, s) = draw.content(P(x, y), anchor: "center", text(size: 6pt, fill: rgb("#1FA64A"), weight: "bold", s))

// ---------------------------------------------------------------------
// AFM 高度图（矢量示意近似；seed 固定，可复现）
// ---------------------------------------------------------------------
#let afm-panel(x0, y0, sz, seed: 7, bright: 0.7, contrast: 1.0, dark: false) = {
  let base0 = rgb("#FFF2B8").lighten((bright - 0.6) * 15%)
  draw.rect(P(x0, y0), P(x0 + sz, y0 + sz), fill: gradient.linear(base0, rgb("#F7B84A"), rgb("#D9762A"), angle: -60deg), stroke: none)
  let st = seed * 7919 + 17
  let palette = (
    (rgb("#FFFBDF"), 72%), (rgb("#FFE07A"), 72%), (rgb("#F7A93C"), 75%),
    (rgb("#D06A22"), 72%), (rgb("#9A2C14"), 70%), (rgb("#4A100C"), 65%),
  )
  for i in range(90) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r1 = st / 2147483648
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r2 = st / 2147483648
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r3 = st / 2147483648
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r4 = st / 2147483648
    let rr = sz * (0.03 + 0.085 * r3)
    let px = x0 + rr + r1 * (sz - 2 * rr)
    let py = y0 + rr + r2 * (sz - 2 * rr)
    let bias = if dark { (px - x0) / sz * 0.5 + (py - y0) / sz * 0.5 } else { 0.45 }
    let k = calc.rem(int(((r4 * contrast) + (bias - 0.5) * 0.9 + 0.75) * palette.len()), palette.len())
    let c = palette.at(calc.clamp(k, 0, palette.len() - 1))
    draw.circle(P(px, py), radius: (rr * (0.8 + 0.5 * r3) / bond-px, rr * (0.7 + 0.5 * r1) / bond-px),
      fill: c.at(0).transparentize(c.at(1)), stroke: none)
  }
}

// AFM 面板坐标轴 + 色标
#let afm-axes(x0, x1, cbx, y0: 500, y1: 635) = {
  let ymid = (y0 + y1) / 2
  // 左轴
  draw.content(P(x0 - 7, y0), anchor: "east", text(size: 6.5pt)[1])
  draw.content(P(x0 - 7, ymid), anchor: "east", text(size: 6.5pt)[0.5])
  draw.content(P(x0 - 7, y1), anchor: "east", text(size: 6.5pt)[0])
  draw.content(P(x0 - 27, ymid), anchor: "center", text(size: 6.5pt, rotate(-90deg, reflow: true)[[μm]]))
  // 下轴
  draw.content(P(x0, y1 + 12), anchor: "center", text(size: 6.5pt)[0])
  draw.content(P((x0 + x1) / 2, y1 + 12), anchor: "center", text(size: 6.5pt)[0.5])
  draw.content(P(x1, y1 + 12), anchor: "center", text(size: 6.5pt)[1])
  draw.content(P((x0 + x1) / 2, y1 + 28), anchor: "center", text(size: 6.5pt)[[μm]])
  // 色标（上亮下暗）
  let cb = gradient.linear(
    rgb("#FFFDE0"), rgb("#FFE887"), rgb("#FFB038"), rgb("#D9621F"),
    rgb("#8A1A12"), rgb("#2A0B0D"), rgb("#050505"),
    angle: -90deg,
  )
  draw.rect(P(cbx, 533), P(cbx + 14, 612), fill: cb, stroke: none)
  draw.content(P(cbx + 7, 521), anchor: "center", text(size: 6pt)[70 nm])
  draw.content(P(cbx + 7, 624), anchor: "center", text(size: 6pt)[0 nm])
}

#context canvas(length: L * 1cm, {
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(1062, 735), fill: white, stroke: none)

  // 表格线先画在底层，保证横跨两列的长结构式与名称不被竖线切断（原图亦然）
  for y in (12.5, 52, 184.5, 237, 485, 721.5) {
    draw.line(P(12, y), P(1048, y), stroke: 1.1pt + c-ink)
  }
  for x in (162.5, 384, 605) {
    draw.line(P(x, 12.5), P(x, 721.5), stroke: 1.1pt + c-ink)
  }
  // 50C18n+ 与 100C18n+ 在结构式/名称行合并为跨列单元格，中缝竖线在该行不画
  draw.line(P(828.5, 12.5), P(828.5, 52), stroke: 1.1pt + c-ink)
  draw.line(P(828.5, 184.5), P(828.5, 721.5), stroke: 1.1pt + c-ink)

  // ---- 表面改性剂结构式的手工绘制辅助（骨架 + 缩写标签，坐标取自原图像素） ----
  let bline(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: c-ink, thickness: 0.75pt, cap: "round"))
  let alab(x, y, body, size: 7.2pt) = draw.content(P(x, y), anchor: "center", text(size: size, fill: c-ink, body))
  let bracket(x, y0, y1, left: true) = {
    let d = if left { 7 } else { -7 }
    bline(x, y0, x, y1)
    bline(x, y0, x + d, y0)
    bline(x, y1, x + d, y1)
  }

  // =================== 表头 ===================
  ctext(87, 32, [粒子类型], weight: "bold")
  ctext(273, 32, [50TMES], weight: "bold")
  ctext(494.5, 32, [50C18n-], weight: "bold")
  ctext(716.5, 32, [50C18n#super[+]], weight: "bold")
  ctext(938, 32, [100C18n#super[+]], weight: "bold")

  // =================== 第一行：表面改性 ===================
  ctext(87, 70, [表面])
  ctext(87, 94, [修饰])

  // --- 50TMES：乙氧基(三甲基)硅烷（Si 中心，左/上/下三个 CH3，右侧 O–CH2–CH3） ---
  // 原子标签（均为原图的缩写写法，含正确下标）
  alab(247, 80, [H#sub[3]C])
  alab(276, 59, [CH#sub[3]])
  alab(276, 120, [CH#sub[3]])
  alab(276, 82, [Si])
  alab(315, 82, [O])
  alab(360, 84, [CH#sub[3]])
  // 键：左 CH3–Si、上/下 CH3–Si、Si–O、O–CH2、CH2–CH3
  bline(258, 80, 267, 80)
  bline(276, 68, 276, 74)
  bline(276, 90, 276, 111)
  bline(285, 82, 306, 82)
  bline(324, 76, 335, 66)
  bline(335, 66, 351, 77)
  ctext(273, 151, [乙氧基(三甲基)硅烷], size: font-name)

  // --- 50C18n-：H3C–[CH2]16–CH2–Si(OCH3)3（长链按原图括号缩写） ---
  alab(397, 84, [H#sub[3]C])
  bracket(429, 72, 100, left: true)
  alab(447, 84, [CH#sub[2]])
  bracket(465, 72, 100, left: false)
  alab(469, 98, [16], size: 6pt)
  alab(489, 84, [CH#sub[2]])
  alab(518, 84, [Si])
  alab(531, 61, [H#sub[3]CO])
  alab(561, 84, [OCH#sub[3]])
  alab(531, 112, [H#sub[3]CO])
  bline(408, 84, 429, 84)
  bline(465, 84, 477, 84)
  bline(499, 84, 508, 84)
  bline(518, 74, 518, 68)
  bline(527, 84, 540, 84)
  bline(518, 93, 518, 102)
  ctext(494.5, 151, [三甲氧基（十八烷基）硅烷], size: font-name)

  // --- 50C18n+ / 100C18n+：共用的长链季铵盐结构式（横跨两列） ---
  alab(694, 84, [H#sub[3]C])
  bracket(727, 72, 100, left: true)
  alab(744, 84, [CH#sub[2]])
  bracket(761, 72, 100, left: false)
  alab(766, 98, [16], size: 6pt)
  alab(787, 84, [CH#sub[2]])
  alab(816, 84, [N#super[+]])
  alab(817, 59, [CH#sub[3]])
  alab(817, 112, [CH#sub[3]])
  // 季铵氮右侧的丙基链：CH2–CH2–CH2–Si
  alab(904, 82, [Si])
  alab(918, 60, [OCH#sub[3]])
  alab(954, 82, [OCH#sub[3]])
  alab(918, 112, [OCH#sub[3]])
  bline(705, 84, 727, 84)
  bline(761, 84, 777, 84)
  bline(797, 84, 806, 82)
  // N 上下的两个甲基
  bline(816, 74, 816, 66)
  bline(816, 93, 816, 101)
  // N–CH2–CH2–CH2–Si 折线
  bline(825, 79, 843, 70)
  bline(843, 70, 861, 84)
  bline(861, 84, 881, 72)
  bline(881, 72, 894, 79)
  bline(895, 79, 901, 82)
  // Si 上/右/下的三个 OCH3
  bline(904, 73, 904, 66)
  bline(913, 82, 932, 82)
  bline(904, 91, 904, 101)
  // 氯离子（原图位于长链下方、N 左侧）
  alab(800, 124, [Cl#super[−]], size: 7pt)
  // 名称两行（居中于 50C18n+ 与 100C18n+ 两列之上）
  ctext(826.5, 147, [二甲基十八烷基[3-(三甲氧基硅基)丙基]], size: font-name)
  ctext(826.5, 168, [氯化铵], size: font-name)

  // =================== 第二行：ζ 电位 ===================
  ctext(87, 198, [ζ电位])
  ctext(87, 220, [[mV]])
  ctext(273, 211, [-44 ± 3])
  ctext(494.5, 211, [-50 ± 3])
  ctext(716.5, 211, [+53 ± 4])
  ctext(938, 211, [+53 ± 4])

  // =================== 第三行：接触角照片 ===================
  ctext(87, 443, [接触角])
  ctext(87, 468, [[°]])

  // --- 照片 1：50TMES 亲水铺展（原图绿色标注 39.6°） ---
  photo-bg(174, 371, 244, 442)
  photo-substrate(174, 371, 353, 371)
  // 扁平液滴（厚约 26 px、宽约 156 px），中部仅有一条暗灰色水平反光（不是亮白孔）
  sessile(272, 346, 78, 13, hole-x: 272, hole-y: 347, hole-rx: 58, hole-ry: 2.5, hole-fill: rgb("#6E747C"))
  angle-label(198, 356, [39.6°])
  angle-label(340, 356, [39.6°])
  ctext(273, 460, [39 ± 2])

  // --- 照片 2：50C18n- 疏水球冠（原图绿色标注 113.4°） ---
  photo-bg(386, 584, 244, 442)
  photo-substrate(386, 584, 340, 370)
  // 大球冠（顶部约 y=250、基线与基底带相接），中央竖向亮反光穿过基底带
  sessile(490, 312, 74, 62, hole-x: 490, hole-y: 340, hole-rx: 18, hole-ry: 48)
  angle-label(426, 374, [113.4°])
  angle-label(551, 374, [113.4°])
  ctext(494.5, 460, [113 ± 3])

  // --- 照片 3：50C18n+ 疏水球冠（原图绿色标注 104.8°） ---
  photo-bg(611, 809, 244, 442)
  photo-substrate(611, 809, 340, 370)
  sessile(713, 310, 74, 60, hole-x: 713, hole-y: 340, hole-rx: 18, hole-ry: 46)
  angle-label(648, 374, [104.8°])
  angle-label(773, 374, [104.8°])
  ctext(716.5, 460, [107 ± 4])

  // --- 照片 4：100C18n+ 独立球滴（无角度标注） ---
  photo-bg(874, 1020, 246, 442)
  // 原图第四幅为立在基底上的大球滴：底部为深色基底带，液滴几乎占满画幅高度
  photo-substrate(874, 1020, 402, 442)
  sessile(940, 365, 60, 68, hole-x: 940, hole-y: 368, hole-rx: 19, hole-ry: 20)
  ctext(938, 460, [105 ± 3])

  // =================== 第四行：AFM 与 RMS 粗糙度 ===================
  ctext(87, 500, [AFM扫描])
  ctext(87, 527, [颗粒层])
  ctext(87, 656, [RMS])
  ctext(87, 684, [粗糙度])
  ctext(87, 706, [[nm]])

  // 四幅 AFM 高度图（1 μm × 1 μm）
  afm-panel(198, 500, 135, seed: 7, bright: 0.85, contrast: 1.15)
  afm-panel(421, 500, 135, seed: 23, bright: 0.55, contrast: 0.9)
  afm-panel(643, 501, 135, seed: 41, bright: 0.62, contrast: 1.0)
  afm-panel(862, 499, 135, seed: 59, bright: 0.78, contrast: 1.2, dark: true)
  afm-axes(198, 333, 341)
  afm-axes(421, 556, 564)
  afm-axes(643, 778, 786)
  afm-axes(862, 997, 1005)

  // RMS 粗糙度测量值
  ctext(273, 682, [10 ± 2])
  ctext(494.5, 682, [13 ± 4])
  ctext(716.5, 682, [17 ± 4])
  ctext(938, 682, [29 ± 8])

})
