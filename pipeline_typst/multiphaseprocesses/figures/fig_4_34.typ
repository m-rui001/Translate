// =====================================================================
// 图 4.34 —— 端烯/Rh/SulfoXantphos 催化体系的氢甲酰化—还原胺化及异构化网络
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_34.png（898×1382 px）
//
// 原图是一张"横排"流程图逆时针旋转 90° 后竖排放置的（所有文字自下而上
// 阅读）。本文件直接在"横向设计坐标" (lx, ly)（1382×898，即原图顺时针
// 旋转 90° 后的画面）中正常水平作图，最后用 Typst rotate(-90deg) 把整块
// 横向画布（24.63 cm × 16 cm）旋转成竖向页面（16 cm × 24.63 cm）。
// 这样所有文字、原子标签与分子骨架一起旋转，方向与原图完全一致。
//
// 骨架结构式一律用社区专业化学库 typed-smiles（SMILES → 骨架式）绘制，
// 其余文字、箭头、条件与绿色产物框用 CeTZ 按原图坐标摆放。
//
// 本图各分子对应的 SMILES（R = -C₇H₁₅）：
//   1-decene (1)        R–CH₂–CH=CH₂                : "{R}CC=C"
//   l-aldehydes (l-2)   R–(CH₂)₃–CHO                : "{R}CCCC=O"
//   l-enamines (l-3)    R–(CH₂)₂–CH=CH–NEt₂         : "{R}CCC=C{NEt_2}"
//   l-amines (l-4)      R–(CH₂)₄–NEt₂               : "{R}CCCC{NEt_2}"
//   iso-alkenes iso-(1) R–CH=CH–CH₃（内烯烃，代表异构体）: "{R}C=CC"
//   alkane (5)          R–(CH₂)₂–CH₃                : "{R}CCC"
//   alcohols (6)        R–CH₂–CH(CH₃)–CH₂OH         : "{R}CC(C)CO"
//   aldol condensates   R–(CH₂)₂–C(CHO)=CH–(CH₂)₃–R : "O=CC(CC{R})=CCCC{R}"
//   iso-aldehydes       R–CH₂–CH(CH₃)–CHO           : "{R}CC(C)C=O"
//   iso-enamines        R–CH₂–C(CH₃)=CH–NEt₂        : "{R}CC(C)=C{NEt_2}"
//   iso-amines          R–CH₂–CH(CH₃)–CH₂–NEt₂      : "{R}CC(C)C{NEt_2}"
//   配体 L（SulfoXantphos，2,7-二磺酸钠-4,5-双二苯膦基-9,9-二甲基呫吨）：
//     "CC1(C)c2cc({NaO_3S})cc({PPh_2})c2Oc2c1cc({SO_3Na})cc2{PPh_2}"
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 竖向页面：宽 898 px → 16 cm
#let W = 16
#let u = W / 898
// 画布单位 L：1 个 CeTZ 坐标单位 = L cm，同时作为 typed-smiles 的键长参数
#let L = 0.45
#set page(width: W * 1cm, height: 1382 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

// 横向设计坐标 (lx, ly) → 画布坐标（单位 L cm）
#let P(lx, ly) = (lx * u / L, -ly * u / L)

#let c-ink  = rgb("#000000")
#let c-green = rgb("#89C763") // 绿色产物框填充色（取自原图）
#let bd-st  = stroke(paint: c-ink, thickness: 1.2pt)
#let dash-st = stroke(paint: c-ink, thickness: 1.2pt, dash: (9pt, 6pt))

#let ln(x1, y1, x2, y2, st: bd-st) = draw.line(P(x1, y1), P(x2, y2), stroke: st)

// 文字（设计坐标中正常水平书写；整幅画布最后统一旋转到竖向页面）
#let at(lx, ly, body, size: 9pt, weight: "regular", style: "normal", fill: c-ink) = draw.content(
  P(lx, ly),
  text(size: size, weight: weight, style: style, fill: fill, body),
  anchor: "center",
)

// 分子骨架（typed-smiles 排版，直接在设计坐标中水平摆放）
// zoom > 1 时绕分子中心整体放大骨架（原子标签字号不变）
#let mol(s, lx, ly, fs: 10pt, zoom: 1, ..args) = {
  let p = P(lx, ly)
  draw.group({
    if zoom != 1 { draw.scale(zoom, origin: p) }
    smiles-cetz(
      s, origin: p, color: false, scale: L, font-size: fs,
      bond-stroke: 0.9pt, ..args,
    )
  })
}

// 直线箭头
#let sarr(x0, y0, x1, y1, size: 13) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  ln(x0, y0, x1 - ux * 3, y1 - uy * 3)
  let bx = x1 - ux * size
  let by = y1 - uy * size
  let px = -uy * size * 0.45
  let py = ux * size * 0.45
  ln(x1, y1, bx + px, by + py)
  ln(x1, y1, bx - px, by - py)
}

// 绿色圆角产物框 + 居中文字
#let green-box(x0, y0, x1, y1, label, sub) = {
  draw.rect(
    P(x0, y0),
    P(x1, y1),
    radius: 8 * u / L,
    fill: c-green,
    stroke: stroke(paint: c-ink, thickness: 1.4pt),
  )
  at((x0 + x1) / 2, y1 - 44, label, size: 10pt, weight: "bold", style: "italic")
  at((x0 + x1) / 2, y1 - 18, sub, size: 10pt, weight: "bold")
}

#place(center + horizon, rotate(-90deg, reflow: false, context canvas(length: L * 1cm, {
  // 白色底板，固定画布范围（用竖向页面坐标直接画满）
  draw.rect(P(0, 0), P(1382, 898), fill: white, stroke: none)

  // ===================================================================
  // 大框：外层实线圆角框、氢甲酰化虚线框、还原胺化虚线框
  // ===================================================================
  draw.rect(P(22, 288), P(1368, 585), radius: 12 * u / L, stroke: bd-st, fill: none)
  draw.rect(P(32, 348), P(645, 566), radius: 4 * u / L, stroke: dash-st, fill: none)
  draw.rect(P(411, 304), P(1362, 537), radius: 4 * u / L, stroke: dash-st, fill: none)

  // 区域标题（加粗）
  at(145, 550, [Hydroformylation], size: 9pt, weight: "bold")
  at(1245, 322, [Reductive Amination], size: 9pt, weight: "bold")
  at(1205, 565, [Hydroaminomethylation], size: 9pt, weight: "bold")
  // 取代基说明
  at(88, 594, [R: -C#sub[7]H#sub[15]], size: 9pt, weight: "bold")

  // ===================================================================
  // 1-decene (1) 白色圆角框与结构（R–CH₂–CH=CH₂）
  // ===================================================================
  draw.rect(P(98, 372), P(244, 530), radius: 10 * u / L, fill: white, stroke: bd-st)
  at(170, 498, text(size: 9pt, weight: "bold", [1-decene (1)]))
  mol("{R}CC=C", 165, 432, fs: 10pt)

  // ===================================================================
  // 三个绿色产物框及其结构
  // ===================================================================
  // --- l-aldehydes (l-2)：R–(CH₂)₃–CHO ---
  green-box(435, 371, 630, 528, [l-aldehydes], [(l-2)])
  mol("{R}CCCC=O", 520, 412, fs: 10pt)

  // --- l-enamines (l-3)：R–(CH₂)₂–CH=CH–NEt₂ ---
  green-box(787, 371, 995, 528, [l-enamines], [(l-3)])
  mol("{R}CCC=C{NEt_2}", 880, 418, fs: 10pt)

  // --- l-amines (l-4)：R–(CH₂)₄–NEt₂ ---
  green-box(1149, 371, 1359, 528, [l-amines], [(l-4)])
  mol("{R}CCCC{NEt_2}", 1240, 410, fs: 10pt)

  // ===================================================================
  // 主流程的水平箭头与条件
  // ===================================================================
  // 1-decene → l-aldehydes
  sarr(258, 435, 422, 435)
  at(312, 382, [CO/H#sub[2]], size: 9pt)
  at(318, 406, [\[Rh\]/L], size: 9pt)
  // l-aldehydes ⇄ l-enamines（可逆缩合）
  sarr(638, 425, 778, 425)
  sarr(778, 447, 638, 447)
  at(698, 398, [Et#sub[2]NH], size: 9pt)
  at(690, 418, [-H#sub[2]O], size: 9pt)
  // l-enamines → l-amines
  sarr(1005, 435, 1140, 435)
  at(1062, 403, [H#sub[2]], size: 9pt)
  at(1062, 425, [\[Rh\]], size: 9pt)

  // ===================================================================
  // 左侧支路：iso-alkenes / alkane / alcohols / aldol condensates
  // ===================================================================
  // iso-alkenes iso-(1)：R–CH=CH–（异构体混合物，SMILES 末端为 CH₂）
  mol("{R}C=CC", 72, 92, fs: 10pt)
  at(52, 152, [iso-alkenes], size: 9pt, weight: "bold", style: "italic")
  at(52, 176, [iso-(1)], size: 9pt, weight: "bold", style: "italic")

  // alkane (5)：R–(CH₂)₃–CH₃
  mol("{R}CCC", 290, 98, fs: 10pt)
  at(280, 160, [alkane (5)], size: 9pt, weight: "bold")

  // alcohols (6)：R–CH₂–CH(CH₃)–CH₂OH
  mol("{R}CC(C)CO", 508, 108, fs: 10pt)
  at(522, 160, [alcohols (6)], size: 9pt, weight: "bold")

  // 指向左上支路的三个小箭头
  sarr(110, 258, 68, 198)
  at(112, 236, [\[Rh\]], size: 9pt)
  sarr(250, 278, 296, 204)
  at(302, 238, [H#sub[2]], size: 9pt)
  at(302, 259, [\[Rh\]], size: 9pt)
  sarr(525, 278, 525, 198)
  at(547, 240, [H#sub[2]], size: 9pt)
  at(547, 262, [\[Rh\]], size: 9pt)

  // aldol condensates (7)：由 l-aldehydes 向上经羟醛缩合/脱水生成
  sarr(862, 292, 862, 220)
  at(908, 238, [#"+ l-2"], size: 9pt)
  at(908, 260, [-Et#sub[2]NH], size: 9pt)
  // 结构：R–(CH₂)₂–C(CHO)=CH–(CH₂)₃–R
  mol("O=CC(CC{R})=CCCC{R}", 838, 84, fs: 10pt, rotation: 240deg)
  at(862, 196, [aldol condensates (7)], size: 9pt, weight: "bold")

  // ===================================================================
  // 右下支路：iso-aldehydes / iso-enamines / iso-amines（方括号框）
  // ===================================================================
  // 1-decene 绕行 → iso-aldehydes（倾斜箭头）
  sarr(300, 600, 420, 715)
  at(382, 628, [CO/H#sub[2]], size: 9pt)
  at(388, 652, [\[Rh\]/L], size: 9pt)

  // iso-aldehydes (iso-2) 方括号
  ln(433, 725, 433, 884)
  ln(433, 725, 445, 725)
  ln(433, 884, 445, 884)
  ln(632, 725, 632, 884)
  ln(632, 725, 620, 725)
  ln(632, 884, 620, 884)
  mol("{R}CC(C)C=O", 535, 820, fs: 10pt)
  at(515, 856, [iso-aldehydes], size: 9pt, weight: "bold", style: "italic")
  at(515, 880, [(iso-2)], size: 9pt, weight: "bold")

  // iso-aldehydes ⇄ iso-enamines
  sarr(645, 790, 725, 790)
  sarr(725, 812, 645, 812)
  at(668, 764, [Et#sub[2]NH], size: 9pt)
  at(660, 784, [-H#sub[2]O], size: 9pt)

  // iso-enamines (iso-3) 方括号
  ln(790, 725, 790, 884)
  ln(790, 725, 802, 725)
  ln(790, 884, 802, 884)
  ln(980, 725, 980, 884)
  ln(980, 725, 968, 725)
  ln(980, 884, 968, 884)
  mol("{R}CC(C)=C{NEt_2}", 890, 820, fs: 10pt)
  at(872, 856, [iso-enamines], size: 9pt, weight: "bold", style: "italic")
  at(872, 880, [(iso-3)], size: 9pt, weight: "bold")

  // iso-enamines → iso-amines
  sarr(990, 800, 1120, 800)
  at(1048, 764, [H#sub[2]], size: 9pt)
  at(1048, 786, [\[Rh\]], size: 9pt)

  // iso-amines (iso-4)：R–CH₂–CH(CH₃)–CH₂–NEt₂
  mol("{R}CC(C)C{NEt_2}", 1250, 824, fs: 10pt)
  at(1240, 856, [iso-amines], size: 9pt, weight: "bold", style: "italic")
  at(1240, 880, [(iso-4)], size: 9pt, weight: "bold")

  // ===================================================================
  // 右上角：配体 L: SulfoXantphos 结构框
  // ===================================================================
  draw.rect(P(970, 15), P(1345, 225), radius: 8 * u / L, fill: white, stroke: bd-st)
  // 2,7-二磺酸钠-4,5-双(二苯膦基)-9,9-二甲基呫吨（PPh₂ / NaO₃S 用标签）
  mol("CC1(C)c2cc({NaO_3S})cc({PPh_2})c2Oc2c1cc({SO_3Na})cc2{PPh_2}", 1145, 122, fs: 10pt, zoom: 1.35, rotation: 180deg)
  at(1160, 198, [L: SulfoXantphos], size: 9pt, weight: "bold")
})))
