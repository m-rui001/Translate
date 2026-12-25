// ============================================================
// 图 18-3：WebRays Wavefront / Megakernel 光线求交管线
// 顶部为 4 个阶段框（Setup → Init → Update → Execute），
// 下方为 Host-side / Device-side API 函数清单。坐标 849×318 像素。
// ============================================================
#set page(width: 849pt, height: 318pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let lgray = rgb(228, 228, 228)
#let dgray = rgb(200, 200, 200)
#let greenink = rgb(130, 175, 20)

// 阶段框
#let stage(x0, x1, fill, title, lines) = {
  draw.rect(P(x0, 44), P(x1, 148), fill: fill, stroke: 1.3pt + black, radius: 8pt)
  draw.content(P((x0 + x1) / 2, 62), anchor: "center", text(size: 13pt)[#title])
  for k in range(lines.len()) {
    draw.content(P(x0 + 10, 86 + k * 18), anchor: "west", text(size: 11pt)[#lines.at(k)])
  }
}
#let arrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 2pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 318), fill: white, stroke: none)

  draw.content(P(440, 20), anchor: "center", text(size: 16pt, weight: "bold")[WebRays Wavefront/Megakernel Ray Intersection Pipelines])

  stage(18, 190, lgray, [Setup], ([1. Create WebRays], [Context]))
  stage(214, 402, lgray, [Init], ([1. Create ADS], [2. Create Buffers]))
  stage(426, 622, dgray, [Update], ([1. Build ADS], [2. Stitch &], [   Compile Shaders]))
  stage(646, 838, dgray, [Execute], ([1. Ray Generation], [2. Wavefront Model], [1. Megakernel Model]))
  arrow(190, 214, 96)
  arrow(402, 426, 96)
  arrow(622, 646, 96)

  // 下方 API 说明框
  draw.rect(P(16, 166), P(838, 292), fill: white, stroke: 1.2pt + black)
  draw.content(P(24, 182), anchor: "west", text(size: 11pt)[WebGLIntersectionEngine\[…\].])
  draw.content(P(342, 182), anchor: "west", text(size: 11pt)[CreateAdsf…\], AddShapel…\],])
  draw.content(P(342, 196), anchor: "west", text(size: 11pt)[AddInstance\[…\],])
  draw.content(P(342, 210), anchor: "west", text(size: 11pt)[RayBufferRequirements\[…\],])
  draw.content(P(342, 224), anchor: "west", text(size: 11pt)[IntersectionBufferRequirements\[…\],])
  draw.content(P(342, 238), anchor: "west", text(size: 11pt)[OcclusionBufferRequirements\[…\],])
  draw.content(P(560, 182), anchor: "west", text(size: 11pt)[Update\[…\], UpdateInstance\[…\],])
  draw.content(P(560, 196), anchor: "west", text(size: 11pt)[GetSceneAccessorString\[…\],])
  draw.content(P(560, 210), anchor: "west", text(size: 11pt)[GetSceneAccessorBindings\[…\],])
  draw.content(P(748, 182), anchor: "west", text(size: 11pt)[QueryIntersection\[…\],])
  draw.content(P(748, 196), anchor: "west", text(size: 11pt)[QueryOcclusion\[…\],])
  draw.content(P(748, 210), anchor: "west", text(size: 11pt)[wr_QueryIntersection()])
  draw.content(P(748, 224), anchor: "west", text(size: 11pt)[wr_QueryOcclusion()])
  draw.content(P(748, 238), anchor: "west", text(size: 11pt)[wr_GetInterpolatedPosition()])
  draw.content(P(748, 252), anchor: "west", text(size: 11pt)[…])
  draw.content(P(24, 278), anchor: "west", text(size: 11pt, fill: greenink)[Host-side API])
  draw.content(P(748, 278), anchor: "west", text(size: 11pt, fill: greenink)[Device-side API])

  draw.line(P(14, 304), P(836, 304), stroke: 4pt + rgb(0, 71, 49))
})
