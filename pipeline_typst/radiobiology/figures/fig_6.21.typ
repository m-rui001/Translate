// =====================================================================
// 图 6.21 —— 放射性核素治疗给药途径与摄取机制（口服/全身、载体化
// 放射性核素治疗 vs 天然亲和力核素）
// 原图：fig_6.21.png（1124×755 px）
// 纯 CeTZ 手绘：左侧给药途径标签、胶囊/药片/注射器、血管循环；
// 右侧中央细胞（细胞核、膜、受体）与 4 种载体、2 种天然亲和摄取；
// 底部蓝色说明框与黑色箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1124
#let H = 755
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 辐射标识（黄色圆 + 黑三叶草）
#let rad(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f2d64b"), stroke: (paint: rgb("#333333"), thickness: 1.8pt))
  for k in range(3) {
    let a0 = (-90 + k * 120 - 29) * 1deg
    let a1 = (-90 + k * 120 + 29) * 1deg
    let pts = (P(cx, cy), P(cx + r * 0.66 * calc.cos(a0), cy + r * 0.66 * calc.sin(a0)))
    for j in range(1, 7) {
      let a = a0 + (a1 - a0) * j / 6
      pts.push(P(cx + r * 0.66 * calc.cos(a), cy + r * 0.66 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#222222"), stroke: none)
  }
  draw.circle(P(cx, cy), radius: r * 0.17 * u, fill: rgb("#222222"), stroke: none)
}

// 紫边圆角标签框
#let labelbox(cx, cy, w, h, line1, line2) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: rgb("#ece4f0"), stroke: (paint: rgb("#6a3a7a"), thickness: 1.8pt), radius: 10pt)
  if line2 == "" {
    T(cx, cy, line1, size: 11pt)
  } else {
    T(cx, cy - 16, line1, size: 11pt)
    T(cx, cy + 16, line2, size: 11pt)
  }
}

// 蓝色说明框
#let bluebox(cx, cy, w, h, line1, line2) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: rgb("#eaf1fa"), stroke: (paint: rgb("#6a8ab8"), thickness: 1.6pt), radius: 8pt)
  T(cx, cy - (if line2 == "" { 0 } else { 15 }), line1, size: 10pt)
  if line2 != "" { T(cx, cy + 15, line2, size: 10pt) }
}

// Y 形抗体
#let antibody(cx, cy, color: rgb("#6a6aa8"), scale: 1) = {
  draw.line(P(cx, cy + 20 * scale), P(cx, cy), stroke: (paint: color, thickness: 5pt * scale))
  draw.line(P(cx, cy), P(cx - 16 * scale, cy - 18 * scale), stroke: (paint: color, thickness: 5pt * scale))
  draw.line(P(cx, cy), P(cx + 16 * scale, cy - 18 * scale), stroke: (paint: color, thickness: 5pt * scale))
  // 两条重链外侧
  draw.line(P(cx, cy + 2), P(cx - 22 * scale, cy - 14 * scale), stroke: (paint: color, thickness: 3pt * scale))
  draw.line(P(cx, cy + 2), P(cx + 22 * scale, cy - 14 * scale), stroke: (paint: color, thickness: 3pt * scale))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：给药途径 =================
  labelbox(150, 68, 212, 72, [给药], [途径])
  // 胶囊（紫/灰）
  for (x, y, a) in ((44, 178, -35deg), (90, 215, -30deg), (140, 185, -32deg)) {
    draw.circle(P(x - 12, y), radius: 13 * u, fill: rgb("#8e6aa8"), stroke: none)
    draw.circle(P(x + 12, y), radius: 13 * u, fill: rgb("#d0d4dc"), stroke: none)
    draw.rect(P(x - 12, y - 12), P(x + 12, y + 12), fill: rgb("#f6f6f6"), stroke: none)
    draw.circle(P(x - 12, y), radius: 13 * u, fill: rgb("#8e6aa8"), stroke: none)
  }
  T(38, 272, [口服], size: 11pt)
  rad(160, 172, 28)
  // 注射器
  draw.rect(P(236, 140), P(256, 205), fill: rgb("#e8f2fa"), stroke: rgb("#8a9ab0"), radius: 3pt)
  draw.rect(P(240, 136), P(252, 142), fill: rgb("#b8c4d0"), stroke: none)
  draw.line(P(246, 205), P(246, 232), stroke: (paint: rgb("#8a9ab0"), thickness: 2pt))
  draw.line(P(232, 130), P(232, 215), stroke: (paint: rgb("#8a9ab0"), thickness: 3pt))
  draw.line(P(232, 130), P(260, 130), stroke: (paint: rgb("#8a9ab0"), thickness: 3pt))
  T(250, 272, [全身给药], size: 11pt)

  // 黑色弯箭头向下
  let pts = ()
  for i in range(20) {
    let t = i / 19
    pts.push((140 + 18 * calc.sin(t * 180deg), 300 + t * 150))
  }
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: (paint: black, thickness: 4pt))
  }
  draw.line(P(140, 450), P(126, 426), stroke: (paint: black, thickness: 4pt))
  draw.line(P(140, 450), P(154, 426), stroke: (paint: black, thickness: 4pt))

  // ================= 左下：血管（Systemic circulation） =================
  let ves = (P(28, 540), P(120, 492), P(300, 520), P(500, 560), P(580, 590), P(590, 660), P(500, 700), P(300, 676), P(120, 650), P(28, 640))
  draw.line(..ves, close: true, fill: rgb("#f2b8bc"), stroke: (paint: rgb("#c94a5a"), thickness: 6pt))
  // 血管内辐核素
  rad(130, 570, 26)
  rad(350, 590, 26)
  rad(484, 632, 26)
  labelbox(322, 724, 238, 48, [体循环], "")

  // ================= 右上：两支标签 =================
  labelbox(700, 42, 264, 62, [载体化], [放射性核素治疗])
  labelbox(1018, 42, 208, 62, [天然亲和力], [放射性核素])

  // ================= 中右：细胞与受体 =================
  // 细胞核（红褐色）
  let npts = ()
  for i in range(24) {
    let a = i / 24 * 360deg
    let rr = 128 * (1 + 0.03 * calc.sin(5 * a))
    npts.push(P(822 + rr * 0.82 * calc.cos(a), 268 + rr * calc.sin(a)))
  }
  draw.line(..npts, close: true, fill: rgb("#c97072"), stroke: rgb("#a85a5c"))
  // 细胞质（粉色，带波浪边）
  let cpts = ()
  for i in range(40) {
    let a = i / 40 * 360deg
    let rr = 1 + 0.05 * calc.sin(9 * a)
    cpts.push(P(760 + 118 * rr * calc.cos(a), 286 + 150 * rr * calc.sin(a)))
  }
  draw.line(..cpts, close: true, fill: rgb("#f6c6ca"), stroke: (paint: rgb("#d99a9e"), thickness: 1.4pt))
  // 细胞核中心辐核素
  rad(792, 280, 38)
  // 受体（左侧细胞膜上的紫色/蓝色 Y/楔形）
  let rec(cx, cy, label) = {
    draw.line(P(cx - 22, cy), P(cx, cy), stroke: (paint: rgb("#6a3a9a"), thickness: 7pt))
    draw.line(P(cx, cy), P(cx + 18, cy - 16), stroke: (paint: rgb("#6a3a9a"), thickness: 6pt))
    draw.line(P(cx, cy), P(cx + 20, cy + 4), stroke: (paint: rgb("#6a3a9a"), thickness: 6pt))
    T(cx - 52, cy - 24, label, size: 8pt)
  }
  rec(708, 178, "PSMA")
  rec(720, 270, "SSTR")
  rec(720, 378, "CD20")
  // 载体抗体 + 辐核素（左侧）
  for (yy, lab) in ((164, "177Lu-PSMA-617"), (252, "177Lu-DOTATATE"), (356, "90Y-Ibritumomab"), (382, "tiuxetan (Zevalin)")) {
    let tx = if yy == 382 { 432 } else { 450 }
    T(tx, yy, lab, size: 10pt)
  }
  // 抗体 + 黄色核素
  rad(584, 164, 15)
  antibody(634, 160, scale: 0.8)
  rad(580, 258, 15)
  antibody(628, 264, scale: 0.8)
  rad(582, 378, 15)
  antibody(628, 374, scale: 0.8)
  // 小锁/钥匙图标（顶部）
  draw.line(P(576, 96), P(600, 112), stroke: (paint: black, thickness: 4pt))
  draw.circle(P(576, 92), radius: 7 * u, fill: none, stroke: (paint: black, thickness: 3pt))
  draw.circle(P(668, 112), radius: 12 * u, fill: black, stroke: none)
  draw.rect(P(660, 116), P(676, 130), fill: black, stroke: none, radius: 2pt)

  // ================= 最右：天然亲和力摄取 =================
  // 另一块细胞膜/骨（粉色）
  let bpts = ()
  for i in range(32) {
    let a = i / 32 * 360deg
    bpts.push(P(966 + 88 * calc.cos(a), 280 + 132 * calc.sin(a)))
  }
  draw.line(..bpts, close: true, fill: rgb("#f6c6ca"), stroke: (paint: rgb("#d99a9e"), thickness: 1.4pt))
  // 骨样组织（蓝色块）
  let osteo = ()
  for i in range(24) {
    let a = (30 + i * 8) * 1deg
    osteo.push(P(968 + 110 * calc.cos(a), 330 + 144 * calc.sin(a)))
  }
  draw.line(..osteo, close: true, fill: rgb("#cfe3f2"), stroke: (paint: rgb("#2a3a5a"), thickness: 5pt, dash: (3pt, 3pt)))
  T(858, 332, [骨样组织], size: 10pt)
  // NIS 蓝色转运体
  draw.rect(P(916, 152), P(958, 196), fill: rgb("#8fc0e8"), stroke: (paint: rgb("#2a5a9a"), thickness: 2pt), radius: 8pt)
  T(890, 144, [NIS], size: 10pt)
  T(1004, 168, [Na], size: 9pt)
  T(1022, 162, [131], size: 6pt)
  T(1034, 168, [I], size: 9pt)
  rad(1046, 148, 12)
  // 箭头：NIS 摄取
  draw.line(P(982, 174), P(930, 208), stroke: (paint: black, thickness: 1.8pt))
  draw.line(P(930, 208), P(946, 204), stroke: 1.8pt)
  draw.line(P(930, 208), P(942, 194), stroke: 1.8pt)
  T(1000, 252, [成骨细胞], size: 10pt)
  // 223RaCl2
  T(1076, 408, [223RaCl2], size: 9pt)
  rad(1042, 372, 12)
  draw.line(P(1028, 380), P(976, 356), stroke: (paint: black, thickness: 1.6pt))

  // ================= 底部说明框 =================
  bluebox(676, 502, 250, 76, [基于蛋白（过）表达], [的摄取])
  bluebox(980, 502, 250, 76, [基于亲和力的摄取], "")
  // 弯曲黑箭头（抗原表达框 → 左下方）
  let apts = ()
  for i in range(18) {
    let t = i / 17
    apts.push((950 - t * 290, 570 + 30 * t + 12 * calc.sin(t * 180deg)))
  }
  for i in range(apts.len() - 1) {
    draw.line(P(apts.at(i).at(0), apts.at(i).at(1)), P(apts.at(i + 1).at(0), apts.at(i + 1).at(1)), stroke: (paint: black, thickness: 4pt))
  }
  draw.line(P(820, 555), P(792, 548), stroke: (paint: black, thickness: 4pt))
  draw.line(P(820, 555), P(790, 566), stroke: (paint: black, thickness: 4pt))
})
