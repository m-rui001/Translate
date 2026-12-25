// =====================================================================
// 图 31.4 —— 使命感、工作投入、意义/责任与主动应对模型（CeTZ 手工重绘）
// 原图 1500×1030 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 1030
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7.5pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let box(x0, y0, x1, y1, body, sz: 8pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: stroke(thickness: 0.8pt))
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), block(width: (x1 - x0 - 20) * U * 1cm, align(center, text(size: sz, body))))
  }
  draw.circle(P(800, 520), radius: (430 * U, 330 * U), stroke: stroke(thickness: 0.8pt), fill: none)
  box(420, 120, 650, 250, [工作-\\ 参与度])
  box(720, 100, 1030, 240, [含义\\ 时代\\ 活力\\ （以及保护这些的愿望）])
  box(720, 760, 1030, 900, [过载\\ 道德困境\\ 误认\\ 倦怠\\ （并希望避免这些）])
  box(360, 480, 540, 600, [职责])
  box(620, 450, 760, 540, [感觉\\ 呼叫])
  box(760, 430, 940, 560, [召唤/召唤\\ 比赛])
  box(980, 440, 1250, 560, [内省►感性►反思])
  box(1210, 660, 1430, 790, [积极应对])
  let arr(pts, both: false, dash: false) = draw.line(..pts.map(((p)) => P(p.at(0), p.at(1))), stroke: stroke(thickness: 0.9pt, dash: if dash { "dashed" } else { none }), mark: (start: "stealth", end: "stealth", fill: black, size: 3.5pt))
  arr(((540, 540), (618, 510)))
  arr(((760, 495), (755, 420), (620, 300), (540, 260)), dash: true)
  arr(((940, 500), (978, 500)))
  arr(((1250, 500), (1450, 500), (1460, 650), (1340, 680)))
  arr(((640, 700), (640, 760)))
  arr(((1100, 600), (1180, 700)), dash: true)
  arr(((870, 610), (860, 760)), dash: true)
  arr(((760, 460), (700, 300), (700, 270)), dash: true)
})
