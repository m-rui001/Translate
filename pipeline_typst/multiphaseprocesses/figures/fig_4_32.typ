// =====================================================================
// 图 4.32 —— 烯胺缩合 / 氢化 / 羟醛缩合反应网络
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_32.png（1061×625 px）
//
// 骨架结构式一律用社区专业化学库 typed-smiles（SMILES → 骨架式，
// 由 Rust/WASM 插件完成键长、键角与原子标注排版）绘制，其余文字、箭头、
// 条件、反应名称框用 CeTZ 按原图像素坐标摆放。
//
// 本图各分子对应的 SMILES（R 为自定义原子标签）：
//   醛 (1)          R–CH₂–CHO                 : "{R}CC=O"
//   烯胺 (2)        R–CH=CH–N(Et)₂            : "{R}C=CN(CC)CC"
//   胺 (3)          R–CH₂–CH₂–N(Et)₂          : "{R}CCN(CC)CC"
//   醇 (4)          R–CH₂–CH₂–OH              : "{R}CCO"
//   羟醛缩合物 (5)  R–CH=C(R)–CHO             : "{R}C=C({R})C=O"
//   1-decanal (1)   CH₃(CH₂)₈CHO              : "CCCCCCCCCC=O"
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 1061×625，宽 20 cm，保持原图宽高比
#let W = 20
#let u = W / 1061
// 画布单位 L：1 个 CeTZ 坐标单位 = L cm，同时作为 typed-smiles 的键长参数
// （smiles-cetz 的键长恒为 1 个当前坐标单位，故用 L=0.6 cm 控制骨架尺度）
#let L = 0.6
#set page(width: W * 1cm, height: 625 * u * 1cm, margin: 0pt)
#let c-ink = rgb("#1A1A1A")
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, fill: c-ink, lang: "en")

// 原图像素坐标（左上原点，y 向下）→ 画布坐标（cm，y 向上）
#let P(x, y) = (x * u / L, -y * u / L)

// 调色板
#let c-red = rgb("#EC1C24") // 反应路径红色
#let c-box = rgb("#555555") // 圆角框描边灰

// 笔画样式（仅用于箭头、框线与文字）
#let arrow-stroke = stroke(paint: c-ink, thickness: 1.3pt, cap: "round", join: "round")
#let red-solid = stroke(paint: c-red, thickness: 1.5pt, cap: "round", join: "round")
#let red-dash = stroke(paint: c-red, thickness: 1.5pt, cap: "round", dash: (8pt, 5pt))
#let box-stroke = stroke(paint: c-box, thickness: 1.4pt, join: "round")

// 文字（居中于指定像素坐标）
#let txt(x, y, body, size: 11pt) = draw.content(P(x, y), [#text(size: size, body)])
// 粗体名称 + 编号
#let name-tag(x, y1, y2, name, num) = {
  draw.content(P(x, y1), [#text(size: 11pt, name)])
  draw.content(P(x, y2), [#text(weight: "bold", size: 12pt, num)])
}

// 分子排版参数：原图键长约 27 px → 27·u ≈ 0.51 cm
#let mol-scale = L
#let mol-font = 10.5pt
#let mol-stroke = 1pt

// 波浪键（表示 R 基团/立体化学未指定的连接）：先用白色细线盖住原单键，
// 再沿两原子锚点之间画正弦波浪线；rot 为该分子相对默认朝向的旋转角
#let wavy-bond(a0, a1, rot: 0deg, amp: 0.1, t0: 0.2, t1: 0.86) = {
  let dir = 30deg + rot
  let px = -calc.sin(dir) * amp
  let py = calc.cos(dir) * amp
  draw.line(
    (rel: (0, 0), to: (a0, t0 * 100%, a1)),
    (rel: (0, 0), to: (a0, t1 * 100%, a1)),
    stroke: (paint: white, thickness: 2.6pt),
  )
  let pts = range(0, 13).map(i => {
    let t = t0 + (t1 - t0) * i / 12
    let sn = calc.sin(i / 12 * 360deg * 2.5)
    (rel: (sn * px, sn * py), to: (a0, t * 100%, a1))
  })
  draw.line(..pts, stroke: (paint: c-ink, thickness: 1pt, cap: "round", join: "round"))
}

#context canvas(length: L * 1cm, {
  // 白色底板：固定整幅图的画布边界
  draw.rect(P(0, 0), P(1061, 625), fill: white, stroke: none)

  // ===================================================================
  // 1) 顶部两个反应名称圆角框
  // ===================================================================
  draw.rect(P(52, 13), P(341, 51), radius: 10 * u / L, fill: white, stroke: box-stroke)
  draw.content(P(196, 32), [#text(weight: "bold", size: 13pt)[Enamine-condensation]])
  draw.rect(P(479, 13), P(665, 51), radius: 10 * u / L, fill: white, stroke: box-stroke)
  draw.content(P(572, 32), [#text(weight: "bold", size: 13pt)[Hydrogenation]])

  // ===================================================================
  // 2) 醛（1）→ 烯胺（2）：烯胺缩合
  // ===================================================================
  // 醛 (1)：R–CH₂–CH=O
  smiles-cetz(
    "{R}CC=O",
    origin: P(74, 160), color: false, scale: mol-scale, font-size: mol-font, bond-stroke: mol-stroke,
  )

  // 平衡箭头（两条平行线 + 半箭头）
  draw.line(P(137, 166), P(262, 166), stroke: arrow-stroke)
  draw.line(P(137, 172), P(262, 172), stroke: arrow-stroke)
  draw.line(P(254, 160), P(263, 166), stroke: arrow-stroke)
  draw.line(P(137, 172), P(148, 180), stroke: arrow-stroke)
  // 箭头上方胺：二乙胺 HN(CH2CH3)2（按原图骨架：HN 在左，两条乙基伸向右侧）
  draw.content(P(160, 128), text(size: 10.5pt, fill: c-ink)[HN], anchor: "center")
  draw.line(P(178, 124), P(193, 108), P(232, 108), stroke: stroke(paint: c-ink, thickness: mol-stroke, join: "round"))
  draw.line(P(178, 132), P(193, 148), P(232, 148), stroke: stroke(paint: c-ink, thickness: mol-stroke, join: "round"))
  // 下方脱水标记
  txt(207, 228, [−H#sub[2]O], size: 11pt)

  // 烯胺 (2)：R–CH=CH–N(Et)₂
  smiles-cetz(
    "{R}C=CN(CC)CC", name: "enam",
    origin: P(369, 150), color: false, scale: mol-scale, font-size: mol-font, bond-stroke: mol-stroke,
  )
  wavy-bond("enam.atom-0", "enam.atom-1")
  // 烯胺名称与编号
  name-tag(56, 246, 270, [aldehyde], [(1)])
  name-tag(340, 246, 270, [enamine], [(2)])

  // ===================================================================
  // 3) 烯胺（2）→ 胺（3）：氢化
  // ===================================================================
  draw.line(P(511, 170), P(580, 170), stroke: arrow-stroke)
  draw.line(P(572, 162), P(585, 170), P(572, 178), stroke: arrow-stroke)
  txt(560, 116, [H#sub[2]], size: 11pt)
  txt(565, 143, [[Rh]], size: 11pt)

  // 胺 (3)：R–CH₂–CH₂–N(Et)₂
  smiles-cetz(
    "{R}CCN(CC)CC",
    origin: P(724, 152), color: false, scale: mol-scale, font-size: mol-font, bond-stroke: mol-stroke,
  )
  name-tag(720, 246, 270, [amine], [(3)])

  // ===================================================================
  // 4) 红色反应路径
  // ===================================================================
  // 4a) 烯胺 (2) 向下 → 羟醛缩合水平箭头（实线）
  draw.line(P(365, 286), P(365, 393), stroke: red-solid)
  draw.line(P(358, 386), P(365, 400), P(372, 386), stroke: red-solid)
  // 4b) 醛 (1) → 羟醛缩合：向下、再向右
  draw.line(P(84, 286), P(84, 400), stroke: red-solid)
  draw.line(P(84, 400), P(450, 400), stroke: red-solid)
  draw.line(P(442, 392), P(458, 400), P(442, 408), stroke: red-solid)
  txt(255, 437, [−H#sub[2]O], size: 11pt)
  // 4c) 醛 (1) → 醇 (4)：红色虚线
  draw.line(P(30, 276), P(30, 515), stroke: red-dash)
  draw.line(P(30, 515), P(283, 515), stroke: red-dash)
  draw.line(P(276, 508), P(294, 516), P(276, 524), stroke: red-dash)

  // 羟醛缩合 / 加氢（左下）名称框
  draw.rect(P(103, 337), P(340, 373), radius: 10 * u / L, fill: white, stroke: box-stroke)
  draw.content(P(222, 355), [#text(weight: "bold", size: 12pt)[Aldol-condensation]])
  txt(68, 448, [H#sub[2]], size: 11pt)
  txt(68, 468, [[Rh]], size: 11pt)
  draw.rect(P(93, 467), P(277, 503), radius: 10 * u / L, fill: white, stroke: box-stroke)
  draw.content(P(185, 485), [#text(weight: "bold", size: 11.5pt)[Hydrogenation]])

  // ===================================================================
  // 5) 醇（4）：R–CH₂–CH₂–OH
  // ===================================================================
  smiles-cetz(
    "{R}CCO",
    origin: P(383, 514), color: false, scale: mol-scale, font-size: mol-font, bond-stroke: mol-stroke,
  )
  name-tag(385, 562, 590, [alcohol], [(4)])

  // ===================================================================
  // 6) 羟醛缩合物（5）：R–CH=C(R)–CHO
  // ===================================================================
  smiles-cetz(
    "{R}C=C({R})C=O", name: "aldol",
    origin: P(568, 385), color: false, scale: mol-scale, font-size: mol-font,
    bond-stroke: mol-stroke, rotation: -60deg,
  )
  wavy-bond("aldol.atom-0", "aldol.atom-1", rot: -60deg)
  draw.content(P(568, 455), [#text(size: 11pt)[aldol condensate]])
  draw.content(P(568, 485), [#text(weight: "bold", size: 12pt)[(5)]])

  // ===================================================================
  // 7) 右下：所用醛（1-decanal）展示框
  // ===================================================================
  draw.rect(P(663, 283), P(1030, 477), radius: 14 * u / L, fill: white, stroke: box-stroke)
  draw.rect(P(735, 300), P(957, 333), radius: 10 * u / L, fill: white, stroke: box-stroke)
  draw.content(P(846, 316), [#text(weight: "bold", size: 11.5pt)[Used aldehyde (1)]])
  // 1-decanal：CH₃(CH₂)₈CHO
  smiles-cetz(
    "CCCCCCCCCC=O",
    origin: P(846, 405), color: false, scale: mol-scale, font-size: mol-font, bond-stroke: mol-stroke,
  )
  draw.content(P(825, 463), [#text(size: 11.5pt)[1-decanal]])
})
