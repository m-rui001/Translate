// =====================================================================
// 图 9.6 —— 磺胺类药物与甲氧苄啶的抗菌机制（叶酸合成通路）：
//   磺胺(sulfonamide)竞争性抑制细菌的二氢蝶酸合酶，与 PABA 结构类似；
//   甲氧苄啶(trimethoprim)竞争性抑制细菌的二氢叶酸还原酶，与二氢叶酸类似；
//   细菌不能利用外源叶酸，故通路受阻 → 核苷酸合成停止。
// 原图：9.6.jpg（936×806）；分子骨架式用 typed-smiles 生成
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 806
#let wcm = 14.0
#let u = wcm / W
// 画布单位：1 单位 = L 厘米（键长 1 单位 ≈ 0.62cm）
#let L = 0.26
#let P(x, y) = (x * u / L, -y * u / L)
#let curve(pts, stroke: none, fill: none, close: false) = draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
#let circle(x, y, r, fill: none, stroke: none) = draw.circle(P(x, y), radius: r * u / L, fill: fill, stroke: stroke)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let hl-green = rgb("#dfe8c0")
#let hl-orange = rgb("#fce9b0")
#let enz-fill = rgb("#b07abc")
#let enz-l = rgb("#d8b4dc")
#let enz-d = rgb("#7a4a8a")
#let redx = rgb("#b8482a")
#let axg = rgb("#8a8a8a")

// 分子（无彩色杂原子，与原文黑白一致）
#let mol(smiles, x, y, fs: 9pt, rot: 0deg) = smiles-cetz(smiles, origin: P(x, y), color: false, font: "Arial",
  font-size: fs, bond-stroke: 1.15pt, rotation: rot)
// 灰色向下箭头
#let dn(x, y0, y1) = draw.line(P(x, y0), P(x, y1), stroke: st(axg, 4pt), mark: (end: "triangle", fill: axg, scale: 1.6))
// 酶（紫色月牙/碗状）
#let enzyme(cx, cy) = {
  // 主体：上缘微凹、下缘外凸的碗形
  let pts = ((cx - 88, cy - 12), (cx - 66, cy - 20), (cx - 30, cy - 14), (cx, cy - 4),
             (cx + 30, cy - 14), (cx + 66, cy - 20), (cx + 88, cy - 12),
             (cx + 92, cy + 8), (cx + 78, cy + 30), (cx + 48, cy + 42), (cx, cy + 46),
             (cx - 48, cy + 42), (cx - 78, cy + 30), (cx - 92, cy + 8))
  curve(pts, fill: enz-fill, stroke: st(enz-d, 1.6pt), close: true)
  // 内部高光（浅紫）
  curve(((cx - 62, cy + 2), (cx - 38, cy - 6), (cx, cy + 2), (cx + 38, cy - 6), (cx + 64, cy + 2),
         (cx + 46, cy + 22), (cx, cy + 30), (cx - 46, cy + 22)),
        fill: enz-l, stroke: none, close: true)
  draw.content(P(cx, cy + 18), text(size: 9pt, [酶]))
}
// 红色叉号（抑制）
#let cross(cx, cy, r: 15) = {
  draw.line(P(cx - r, cy - r), P(cx + r, cy + r), stroke: st(redx, 5.5pt))
  draw.line(P(cx - r, cy + r), P(cx + r, cy - r), stroke: st(redx, 5.5pt))
}
// 标注框（灰边）
#let note(x0, y0, x1, y1, lines) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(rgb("#8a8a8a"), 1.2pt))
  for (i, ln) in lines.enumerate() {
    draw.content(P(x0 + 6, y0 + 14 + i * 18), anchor: "west", text(size: 8.4pt, ln))
  }
}

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第一列：磺胺竞争抑制二氢蝶酸合酶 =================
  draw.content(P(120, 12), text(size: 9.2pt, [磺胺]))
  // 高亮底色：绿色 = 对位氨基苯环（模拟 PABA 苯环部分）；橙色 = 磺酰胺基（模拟羧基）
  draw.rect(P(54, 76), P(120, 140), fill: hl-green, stroke: none)
  draw.rect(P(70, 112), P(160, 168), fill: hl-orange, stroke: none)
  // 对氨基苯磺酰胺（R 为可变取代基占位）
  mol("Nc1ccc(S(=O)(=O)N{R})cc1", 110, 112, fs: 10pt)
  dn(110, 192, 216)
  enzyme(110, 248)
  cross(108, 318)
  note(0, 345, 222, 466, ([磺胺，一种结构], [PABA 的类似物，], [竞争性抑制], [二氢叶酸], [酸。]))

  // ================= 第二列：PABA → 甲氧苄啶抑制二氢叶酸还原酶 =================
  draw.content(P(370, 12), text(size: 9.2pt, [PABA]))
  draw.rect(P(285, 82), P(398, 166), fill: hl-green, stroke: none)
  draw.rect(P(398, 52), P(458, 110), fill: hl-orange, stroke: none)
  // 对氨基苯甲酸（PABA）
  mol("Nc1ccc(C(=O)O)cc1", 372, 116, fs: 9pt)
  dn(392, 192, 216)
  enzyme(392, 248)
  dn(392, 302, 326)
  // 甲氧苄啶（2,4-二氨基-5-(3,4,5-三甲氧基苄基)嘧啶）
  mol("COc1cc(Cc2cnc(N)nc2N)cc(OC)c1OC", 394, 402, fs: 10pt)
  draw.content(P(394, 500), text(size: 8.8pt, [甲氧苄啶]))
  dn(392, 516, 540)
  enzyme(392, 588)
  cross(392, 652)
  note(285, 678, 518, 800, ([甲氧苄啶，一种结构], [二氢叶酸的类似物，], [竞争性抑制], [四氢叶酸], [酸。]))

  // ================= 第三列：PABA → 二氢叶酸 → 四氢叶酸 → 核苷酸 =================
  draw.content(P(680, 12), text(size: 9.2pt, [PABA]))
  draw.rect(P(630, 82), P(742, 166), fill: hl-green, stroke: none)
  draw.rect(P(742, 52), P(802, 110), fill: hl-orange, stroke: none)
  mol("Nc1ccc(C(=O)O)cc1", 716, 116, fs: 9pt)
  dn(752, 192, 216)
  enzyme(752, 248)
  dn(752, 302, 326)
  // 二氢叶酸（7,8-二氢蝶酰谷氨酸）
  mol("C1C(NC2=C(N1)N=C(NC2=O)N)C3=CC=C(C=C3)C(=O)NC(CCC(=O)O)C(=O)O", 752, 416, fs: 10pt, rot: 90deg)
  draw.content(P(752, 492), text(size: 8.8pt, [二氢叶酸]))
  dn(752, 510, 532)
  enzyme(752, 584)
  dn(752, 640, 660)
  draw.content(P(752, 674), text(size: 9pt, [四氢叶酸]))
  dn(752, 690, 712)
  draw.content(P(752, 730), text(size: 9pt, [核苷酸]))
})
