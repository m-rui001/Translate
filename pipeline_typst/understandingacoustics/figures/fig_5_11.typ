// =====================================================================
// 图 5.11 —— 音叉实物照片（左上）、音叉振动模态示意（左下）、音叉阵列照片（右）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_11.png（952×640 px）
// 两幅照片用灰度矢量示意近似；左下示意图保留虚线振动轮廓与方向箭头、数字 "1024"。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 952
#let Hp = 640
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let st = 1.5pt + ink
#let thin = 1.0pt + ink
#let dash = (paint: ink, thickness: 1.0pt, dash: (4pt, 3pt))

// 小音叉（用于阵列）：叉股朝上，柄朝下
#let fork(x, y, s: 1, col: luma(30%)) = {
  let w = 5 * s; let h = 30 * s
  draw.line(P(x - w, y + h), P(x - w, y + 8 * s), P(x - w / 2, y + 2 * s), stroke: 1.3pt + col)
  draw.line(P(x + w, y + h), P(x + w, y + 8 * s), P(x + w / 2, y + 2 * s), stroke: 1.3pt + col)
  draw.line(P(x - w, y + h), P(x + w, y + h), stroke: 1.3pt + col)
  draw.line(P(x, y + h), P(x, y + h + 10 * s), stroke: 1.3pt + col)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ================= 左上：单只音叉照片（灰度示意） =================
  draw.rect(P(4, 4), P(310, 308), fill: luma(92%), stroke: 1pt + luma(50%))
  // 音叉（竖直放置，叉股朝上，柄朝下）
  let fy0 = 55
  draw.line(P(118, 250), P(118, 100), P(135, 62), stroke: 10pt + luma(40%))
  draw.line(P(192, 250), P(192, 100), P(175, 62), stroke: 10pt + luma(40%))
  draw.line(P(118, 250), P(192, 250), stroke: 11pt + luma(40%))
  draw.line(P(155, 250), P(155, 300), stroke: 12pt + luma(38%))
  // 高光
  draw.line(P(114, 245), P(114, 100), stroke: 2pt + luma(82%))
  draw.line(P(188, 245), P(188, 100), stroke: 2pt + luma(82%))
  // 叉股上的刻字 1024（浅灰）
  draw.content(P(155, 150), anchor: "center", text(size: 9pt, fill: luma(60%))[1024])
  // 底部夹持座
  draw.rect(P(70, 290), P(245, 308), fill: luma(35%), stroke: none)

  // ================= 左下：振动模态示意图 =================
  // 虚线轮廓（左右摆动的叉股）
  draw.line(P(62, 520), P(62, 390), P(48, 360), stroke: dash)
  draw.line(P(106, 520), P(106, 390), P(120, 360), stroke: dash)
  draw.line(P(62, 520), P(106, 520), stroke: dash)
  // 实线原形 U 形音叉
  draw.line(P(84, 520), P(84, 420), stroke: 2pt + ink)
  draw.line(P(180, 520), P(180, 420), stroke: 2pt + ink)
  // 叉股（两臂）——原图中示意为粗的 U 形
  draw.line(P(36, 462), P(120, 462), stroke: 2.5pt + ink)
  draw.line(P(120, 462), P(204, 462), stroke: 2.5pt + ink)
  // 中间柄向下
  draw.line(P(120, 462), P(120, 555), stroke: 2.5pt + ink)
  draw.line(P(120, 555), P(120, 585), stroke: 2.5pt + ink, mark: (end: "stealth", scale: 0.7))
  draw.circle(P(120, 594), radius: 4 * u, fill: ink, stroke: none)
  // 叉股端部的振动箭头
  draw.line(P(46, 445), P(46, 405), stroke: 1.3pt + ink, mark: (end: "stealth", scale: 0.55))
  draw.line(P(204, 445), P(204, 405), stroke: 1.3pt + ink, mark: (end: "stealth", scale: 0.55))
  draw.content(P(246, 425), anchor: "west", text(size: 9pt)[1024])
  // 虚线弧线（表示振动包络）
  draw.line(P(20, 390), P(70, 360), P(120, 372), P(170, 360), P(220, 390), stroke: dash, smooth: true)

  // ================= 右侧：音叉阵列照片（灰度示意） =================
  draw.rect(P(330, 4), P(948, 636), fill: luma(88%), stroke: 1pt + luma(55%))
  // 阵列底板/支架暗带
  draw.rect(P(330, 200), P(948, 240), fill: luma(62%), stroke: none)
  draw.rect(P(330, 430), P(948, 470), fill: luma(66%), stroke: none)
  // 多行多列小音叉（约 8 行 × 12 列）
  for row in range(0, 8) {
    let yy = 40 + row * 72
    for col in range(0, 12) {
      let xx = 362 + col * 49
      fork(xx, yy, s: 0.82, col: luma(32%))
    }
  }
  // 中央立柱/分隔暗线
  draw.line(P(640, 8), P(640, 632), stroke: 2pt + luma(55%))
})
