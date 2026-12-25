// ============================================================
// 图 24-4：Mitchell 最佳候选采样算法伪代码（849×558 像素）
// 外层遍历样本、内层遍历候选，计算 ToroidalDistance 并保留最远候选。
// ============================================================
#set page(width: 849pt, height: 558pt, margin: 0pt)
#set text(font: ("Consolas", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let code(y, s) = draw.content(P(44, y), anchor: "west", text(font: "Consolas", size: 11.5pt, raw(s)))

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 558), fill: white, stroke: none)
  let y0 = 38; let dy = 21.4
  // 缩进导轨（浅灰竖线）
  for (x, top, bot) in (
    (52, 30, 508), (88, 66, 470), (120, 102, 438), (152, 132, 372), (184, 162, 348),
  ) {
    draw.line(P(x, top), P(x, bot), stroke: 0.9pt + rgb(180, 180, 180))
  }
  code(y0 + 0 * dy, "samples = {};")
  code(y0 + 1 * dy, "for sampleIndex in {0, NumSamples} do")
  code(y0 + 2 * dy, "  bestScore = -∞;")
  code(y0 + 3 * dy, "  bestCandidate = {0};")
  code(y0 + 4 * dy, "  for candidateIndex in {0, sampleIndex + 1} do")
  code(y0 + 5 * dy, "    score = ∞;")
  code(y0 + 6 * dy, "    candidate = GenerateRandomCandidate();")
  code(y0 + 7 * dy, "    for testSample ∈ samples do")
  code(y0 + 8 * dy, "      testScore = ToroidalDistance(candidate, testSample);")
  code(y0 + 9 * dy, "      score = min(score, testScore);")
  code(y0 + 10 * dy, "    if score > bestScore then")
  code(y0 + 11 * dy, "      bestScore = score;")
  code(y0 + 12 * dy, "      bestCandidate = candidate;")
  code(y0 + 13 * dy, "  samples.add(bestCandidate);")
  code(y0 + 14 * dy, "return samples;")
  draw.line(P(14, 540), P(836, 540), stroke: 4pt + rgb(0, 71, 49))
})
