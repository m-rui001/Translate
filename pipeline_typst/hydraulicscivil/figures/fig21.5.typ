// =====================================================================
// 图 21.5 —— WL_UP1 随 Q_MIK、Q_AWK 变化的 3D 曲面（定性重绘）
// 原图：figures/fig21.5.png（825×655）
// 蓝色曲面自左上（Q_MIK=70, Q_AWK=10, 412.45 m）向右下（Q_AWK=70）下降至约 412.15 m；
// 采用轴测投影显式构造网格曲面，峰位与下降方向与原图一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 825
#let H = 655
#let k = kit(W, H, wcm: 12.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let bluefill = rgb("#1010f0")
#let blueline = rgb("#0000b8")

// 投影：由 (Q_MIK, Q_AWK, z) 映射到原图像素坐标
#let proj(mik, awk, z) = {
  let X = 175 + (mik - 70) * 1.346 + (awk - 10) * 7.08
  let Y = 340 + (mik - 70) * 1.346 - (awk - 10) * 0.75 - (z - 412.15) / 0.30 * 240
  (X, Y)
}

// 曲面函数：左后 412.45 最高，沿 Q_MIK 与 Q_AWK 增大而下降
#let zfun(mik, awk) = {
  let v = (mik - 70) / 130
  let w = (awk - 10) / 60
  412.45 - 0.21 * v - 0.22 * w + 0.12 * v * w
}

// 单位阵（原图坐标中的轴向）
#let corner-low = ((175, 340), (350, 515), (775, 470), (600, 295))
#let corner-up = ((175, 100), (350, 275), (775, 230), (600, 55))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 曲面网格（背面先画、前面后画） ============
  let nq = 7
  let na = 12
  for i in range(nq) {
    for j in range(na) {
      let m0 = 70 + 130 * i / nq
      let m1 = 70 + 130 * (i + 1) / nq
      let a0 = 10 + 60 * j / na
      let a1 = 10 + 60 * (j + 1) / na
      let p00 = proj(m0, a0, zfun(m0, a0))
      let p10 = proj(m1, a0, zfun(m1, a0))
      let p11 = proj(m1, a1, zfun(m1, a1))
      let p01 = proj(m0, a1, zfun(m0, a1))
      draw.line(
        P(p00.at(0), p00.at(1)), P(p10.at(0), p10.at(1)),
        P(p11.at(0), p11.at(1)), P(p01.at(0), p01.at(1)), close: true,
        fill: bluefill, stroke: st(blueline, 0.5pt),
      )
    }
  }

  // ============ 坐标盒线框 ============
  // 底面
  draw.line(P(175, 340), P(350, 515), stroke: st(ink, 1.4pt))
  draw.line(P(350, 515), P(775, 470), stroke: st(ink, 1.4pt))
  draw.line(P(175, 340), P(600, 295), stroke: st(ink, 1.0pt, dash: (3pt, 3pt)))
  draw.line(P(600, 295), P(775, 470), stroke: st(ink, 1.0pt, dash: (3pt, 3pt)))
  // 竖边
  draw.line(P(175, 340), P(175, 100), stroke: st(ink, 1.4pt))
  draw.line(P(350, 515), P(350, 275), stroke: st(ink, 1.4pt))
  draw.line(P(775, 470), P(775, 230), stroke: st(ink, 1.4pt))
  // 顶面
  draw.line(P(175, 100), P(600, 55), stroke: st(ink, 1.4pt))
  draw.line(P(600, 55), P(775, 230), stroke: st(ink, 1.4pt))
  draw.line(P(350, 275), P(775, 230), stroke: st(ink, 1.4pt))

  // ============ 刻度与标签 ============
  // z 轴（WL_UP1）：412.15 … 412.45，每 0.05 一格
  for i in range(7) {
    let z = 412.15 + i * 0.05
    let y = 340 - (z - 412.15) / 0.30 * 240
    draw.line(P(175, y), P(165, y), stroke: st(ink, 1.0pt))
    let labs = ("412.15", "412.2", "412.25", "412.3", "412.35", "412.4", "412.45")
    txt(163, y + 2, labs.at(i), size: 8pt, anchor: "east")
  }
  // Q_MIK 轴刻度：70, 100, 150, 200
  for (mik, lab) in ((70, "70"), (100, "100"), (150, "150"), (200, "200")) {
    let x = 175 + (mik - 70) * 1.346
    let y = 340 + (mik - 70) * 1.346
    draw.line(P(x, y), P(x - 8, y + 12), stroke: st(ink, 1.0pt))
    txt(x - 22, y + 14, lab, size: 8pt, anchor: "east")
  }
  // Q_AWK 轴刻度：10 … 70
  for k2 in range(7) {
    let awk = 10 + k2 * 10
    let x = 350 + (awk - 10) * 7.08
    let y = 515 - (awk - 10) * 0.75
    draw.line(P(x, y), P(x + 8, y + 10), stroke: st(ink, 1.0pt))
    txt(x + 4, y + 14, str(awk), size: 8pt)
  }

  // 轴标题
  draw.content(P(42, 225), anchor: "center",
    text(size: 10pt, rotate(-90deg, reflow: true)[WL#sub[UP1] [m.a.s.l.]]))
  txt(70, 540, [Q#sub[MIK] [m#super[3]/s]], size: 10pt)
  txt(640, 552, [Q#sub[AWK] [m#super[3]/s]], size: 10pt)
})
