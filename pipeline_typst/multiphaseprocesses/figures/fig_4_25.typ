// =====================================================================
// 图 4.25 —— 油酸甲酯与 4-辛烯的交叉复分解反应
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_25.png（924×200 px）
//
// 画面内容（有机分子骨架全部用 typed-smiles 按 SMILES 绘制）：
//   左上：油酸甲酯（Z-十八碳-9-烯酸甲酯）
//         SMILES  C{(CH_2)_(7)}/C=C\C{(CH_2)_(7)}C(=O){OMe}（mirror horizontal）
//   左下：4-辛烯（双键构型未定，波浪键）
//         SMILES  CCC=CC!sCCC
//   右侧上：交叉复分解产物甲酯 CH₃(CH₂)₂CH=CH(CH₂)₇CO₂Me
//         SMILES  {MeO}C(=O){(CH_2)_(7)}C=CC!sCCC
//   右侧下：另一烯烃产物 CH₃(CH₂)₇CH=CH(CH₂)₂CH₃
//         SMILES  C{(CH_2)_(7)}C=CC!sCCC（mirror vertical）
//   最右：Grubbs 第二代催化剂
//         苄叉基部分 [Ru]=CH–Ph：SMILES  [Ru]=Cc1ccccc1（rotation: 30deg）
//         NHC 配体（MesN/NMes 五元环）：SMILES  {MesN}1CC{NMes}[C]1（rotation: 108deg，
//         并用 offset 把 MesN 左移、NMes 右移，使 N 原子保持与环键相连、文字与原图一致）
//         Ru 上的 Cl、PCy₃ 与卡宾–Ru 键等金属中心连接用 CeTZ 以 Ru 锚点定位。
// 其余条件文字、箭头、产率标注用 CeTZ 按原图像素坐标摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：宽 16 cm，按原图 924 : 200 比例
#let W = 16
#let H = 200
#let u = W / 924
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// 分子键长（cm）：1 个键长单位 = 30pt × s
#let s = 0.42
#let LEN = 30pt * s
// 1 个画布单位对应的厘米数
#let F = s * 30 / 28.3464567
// 原图像素坐标 → 画布坐标（y 向上）
#let P(x, y) = (x * u / F, -y * u / F)

#let c-ink = rgb("#1A1A1A")
#let sw-arrow = stroke(paint: c-ink, thickness: 1.2pt)
#let sw-bond = stroke(paint: c-ink, thickness: 1pt)

#context canvas(length: LEN, {
  // 白色底板
  draw.rect(P(0, 0), P(924, 200), fill: white, stroke: none)

  // ================= 1. 左上：油酸甲酯 =================
  // MeO–C(=O)–(CH₂)₇–CH=CH–(CH₂)₇–CH₃（顺式双键）
  smiles-cetz(
    "C{(CH_2)_(7)}/C=C\\C{(CH_2)_(7)}C(=O){MeO}",
    origin: P(100, 50), color: false, scale: s, font-size: 7.5pt, mirror: "horizontal",
  )

  // ================= 2. 左下：4-辛烯（波浪键） =================
  smiles-cetz(
    "CCC=CC!sCCC",
    origin: P(112, 150), color: false, scale: s, font-size: 7.5pt,
  )

  // 左侧反应物之间的加号
  draw.content(P(105, 103), anchor: "center",
    text(size: 13pt, weight: "bold", fill: c-ink)[+])

  // ================= 3. 反应箭头与条件 =================
  // 上箭头（向右）
  draw.line(P(222, 97), P(410, 97), stroke: sw-arrow)
  draw.line(P(398, 89), P(411, 97), stroke: sw-arrow)
  draw.line(P(398, 105), P(411, 97), stroke: sw-arrow)
  // 下箭头（向左）
  draw.line(P(222, 114), P(409, 114), stroke: sw-arrow)
  draw.line(P(232, 105), P(221, 114), stroke: sw-arrow)
  draw.line(P(232, 123), P(221, 114), stroke: sw-arrow)

  // 箭头上方条件
  draw.content(P(334, 81), anchor: "center",
    text(size: 10pt, fill: c-ink)[0.5 mol% \[Ru\]])
  // 箭头下方条件
  draw.content(P(314, 133), anchor: "center",
    text(size: 10pt, fill: c-ink)[ethylene glycol/MeOH])
  draw.content(P(316, 166), anchor: "center",
    text(size: 10pt, fill: c-ink)[T = 50°C])

  // ================= 4. 右上：甲酯产物 =================
  // MeO–C(=O)–(CH₂)₇–CH=CH–CH₂CH₂CH₃（烯键构型未定，波浪键）
  smiles-cetz(
    "{MeO}C(=O){(CH_2)_(7)}C=CC!sCCC",
    origin: P(564, 48), color: false, scale: s, font-size: 7.5pt,
  )
  // 产率
  draw.content(P(700, 48), anchor: "center",
    text(size: 11.5pt, fill: c-ink)[Y = 63%])

  // 加号
  draw.content(P(555, 104), anchor: "center",
    text(size: 13pt, weight: "bold", fill: c-ink)[+])

  // ================= 5. 右下：烯烃产物 =================
  // CH₃–(CH₂)₇–CH=CH–CH₂CH₂CH₃
  smiles-cetz(
    "C{(CH_2)_(7)}C=CC!sCCC",
    origin: P(586, 150), color: false, scale: s, font-size: 7.5pt, mirror: "vertical",
  )

  // ================= 6. 最右：Grubbs 第二代催化剂 =================
  // 苄叉基 [Ru]=CH–Ph：苯环 + Ru 标签由 SMILES 生成
  smiles-cetz(
    "[Ru]=Cc1ccccc1", name: "bz", origin: P(849, 157),
    color: false, scale: s, font-size: 8pt, rotation: 30deg,
  )
  // NHC 配体：五元环（MesN/NMes + 卡宾碳），旋转 108° 使卡宾碳朝下
  smiles-cetz(
    "{MesN|offset=(-0.45, 0)}1CC{NMes|offset=(0.45, 0)}[C]1", name: "nhc", origin: P(804, 71),
    color: false, scale: s, font-size: 8pt, rotation: 108deg,
  )

  // 卡宾碳 → Ru 的配位键（从 NHC 卡宾碳到 Ru 标签上缘）
  draw.line("nhc.atom-4", (rel: (0, 0.42), to: "bz.atom-0"), stroke: sw-bond)

  // Cl 配体（右上，虚线楔形键）
  let ru = (rel: (0, 0), to: "bz.atom-0")
  let cu = (rel: (1.30, 0.85), to: "bz.atom-0")   // Cl 中心
  draw.content(cu, anchor: "center", text(size: 8pt, fill: c-ink)[Cl])
  // 沿 Ru→Cl 方向作 3 段垂直短划（虚线楔形）
  {
    let vx = 1.30
    let vy = 0.85
    let len = calc.sqrt(vx * vx + vy * vy)
    let px = -vy / len
    let py = vx / len
    for (t, hw) in ((0.34, 0.035), (0.46, 0.065), (0.58, 0.095)) {
      let cx = t * vx
      let cy = t * vy
      draw.line(
        (rel: (cx - px * hw, cy - py * hw), to: "bz.atom-0"),
        (rel: (cx + px * hw, cy + py * hw), to: "bz.atom-0"),
        stroke: sw-bond,
      )
    }
  }

  // Cl 配体（左下，实心楔形键；Cl 紧邻楔形尖端，与 [Ru] = 保持间距）
  draw.content((rel: (-1.02, -0.74), to: "bz.atom-0"), anchor: "center",
    text(size: 8pt, fill: c-ink)[Cl])
  draw.line(
    (rel: (-0.28, -0.16), to: "bz.atom-0"),
    (rel: (-0.65, -0.58), to: "bz.atom-0"),
    (rel: (-0.74, -0.42), to: "bz.atom-0"),
    close: true, fill: c-ink, stroke: none,
  )

  // PCy₃ 配体（下方）：Ru–P 键 + 标签
  draw.line((rel: (0, -0.32), to: "bz.atom-0"), (rel: (0.10, -0.80), to: "bz.atom-0"),
    stroke: sw-bond)
  draw.content((rel: (0.30, -1.15), to: "bz.atom-0"), anchor: "center",
    text(size: 8pt, fill: c-ink)[PCy#sub[3]])

  // 左侧的 [Ru] = 文字标注
  draw.content((rel: (-2.65, -0.70), to: "bz.atom-0"), anchor: "center",
    text(size: 9pt, fill: c-ink)[\[Ru\] =])
})
