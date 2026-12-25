// Urakubo 等电生理与生化模型：A 电生理房室、B 突触后信号级联、C AMPAR 转运
#set page(width: 15cm, height: 5.47cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(1257, 458, wcm: 15.0)
#let (P, txt, rect, ln, arr, circle, curve) = (K.P, K.txt, K.rect, K.ln, K.arr, K.circle, K.curve)
// 简化小框
#let blk(x, y, w, h, lbl) = {
  rect(x, y, x + w, y + h, fill: white, stroke: st(ink, 0.7pt), radius: 2pt)
  txt(x + w / 2, y + h / 2, lbl, size: 4.5pt)
}
#context canvas({
  draw.rect(P(0,0), P(1257,458), fill: white, stroke: none)
  // ===== A =====
  txt(30, 22, [A], size: 9pt)
  txt(60, 40, [电生理], size: 6.5pt, anchor: "start")
  txt(60, 54, [隔室模型], size: 6.5pt, anchor: "start")
  // 树突柱与刺激电极
  for i in range(5) { rect(160 + i * 26, 80, 178 + i * 26, 160, fill: rgb("#e8e8e8"), stroke: st(ink, 0.6pt), radius: 6pt) }
  txt(170, 66, [突触前], size: 5pt); txt(180, 74, [刺激], size: 5pt)
  ln((150, 70), (190, 96), stroke: st(ink, 0.8pt))
  // 底部膜片与突触后记录
  rect(140, 220, 320, 238, fill: rgb("#f0f0f0"), stroke: st(ink, 0.6pt), radius: 6pt)
  txt(200, 250, [(Soma)], size: 5pt)
  txt(110, 270, [突触后], size: 5pt); txt(110, 280, [刺激], size: 5pt)
  // 左侧小电路
  for (x, y, lbl) in ((40, 150, [E_Na]), (40, 175, [E_K]), (40, 200, [E_leak]), (40, 225, [g_Na]), (40, 250, [g_K])) {
    ln((x, y + 8), (x + 40, y + 8), stroke: st(ink, 0.6pt)); txt(x, y, lbl, size: 4pt)
  }
  // ===== B =====
  txt(460, 22, [B], size: 9pt)
  txt(490, 40, [突触后], size: 6.5pt, anchor: "start")
  txt(490, 54, [信号级联], size: 6.5pt, anchor: "start")
  // 膜上受体
  for (x, lbl) in ((520, [NMDAR]), (555, [VGCC]), (590, [AMPAR])) {
    rect(x, 80, x + 24, 96, fill: rgb("#d0e0f5"), stroke: st(ink, 0.5pt)); txt(x + 12, 72, lbl, size: 4pt)
  }
  txt(520, 60, [Ca++], size: 5pt)
  // PSD 与信号分子
  for (x, y, lbl) in ((520, 120, [CaMKII]), (570, 120, [PP1]), (520, 160, [钙调神经磷酸酶]), (570, 165, [PKC]), (540, 200, [CaM]), (600, 200, [PKA])) {
    blk(x, y, 42, 20, lbl)
  }
  txt(520, 240, [胞质], size: 5pt)
  // ===== C =====
  txt(900, 22, [C], size: 9pt)
  txt(930, 40, [AMPAR 转运], size: 6.5pt, anchor: "start")
  // 膜与囊泡
  ln((950, 110), (1220, 110), stroke: st(ink, 0.8pt))
  ln((950, 130), (1220, 130), stroke: st(ink, 0.8pt))
  for (x, lbl) in ((980, [AMPAR]), (1040, [PICK1]), (1100, [NSF]), (1160, [Catal. subunit])) {
    blk(x, 88, 48, 18, lbl)
    blk(x, 140, 48, 20, lbl)
    arr((x + 24, 112), (x + 24, 138), t: 0.5pt, scale: 0.25)
  }
  txt(990, 180, [磷酸化], size: 4.5pt); txt(990, 190, [去磷酸化], size: 4.5pt)
  for (x, y, lbl) in ((1000, 210, [CaMKII]), (1060, 210, [PP1]), (1120, 210, [PKA]), (1180, 210, [PKC])) {
    blk(x, y, 42, 18, lbl)
  }
  txt(980, 260, [突触], size: 5pt); txt(1140, 260, [树突棘], size: 5pt)
})
