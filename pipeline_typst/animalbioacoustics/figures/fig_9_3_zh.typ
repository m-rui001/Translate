// 图 9.3 仪器性能需求自查清单（英文问题 + 中文子问题）
#set page(width: 14cm, height: 5.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1135
#let H = 408
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(4, 4), P(W - 4, H - 6), fill: white, stroke: 1.2pt + ink)
  // 顶部复选问题
  draw.rect(P(22, 34), P(42, 52), fill: white, stroke: 1.4pt + ink)
  draw.line(P(25, 42), P(30, 48), P(39, 34), stroke: 1.8pt + ink)
  draw.content(P(54, 34), anchor: "west", text(size: 9pt, fill: ink)[仪器是否满足研究所需的灵敏度（噪声基底足够低，可记录足够小的幅值）、动态范围（可记录的幅值范围）、频率范围（录音机）与野外稳定性？])
  draw.content(P(80, 118), anchor: "west", text(size: 9pt, fill: ink)[仪器是否具有研究所要求的灵敏度（即足够低的噪底和可记录的最小振幅）、动态范围（即可记录的振幅范围）、频率范围（录音机）和野外稳定性？])
  draw.content(P(150, 166), anchor: "west", text(size: 9pt, fill: ink)[仪器是否能以足够的采样率记录所需频率范围？])
  draw.content(P(110, 214), anchor: "west", text(size: 9pt, fill: ink)[是否有质量控制程序来确保仪器性能满足要求（如周期性校准和测试）？])
  draw.content(P(150, 262), anchor: "west", text(size: 9pt, fill: ink)[仪器是否可靠，即不会导致大量缺失或偏差数据？])
  // 第二个复选框
  draw.rect(P(22, 306), P(42, 324), fill: white, stroke: 1.4pt + ink)
  draw.line(P(25, 314), P(30, 320), P(39, 306), stroke: 1.8pt + ink)
  draw.content(P(54, 306), anchor: "west", text(size: 9pt, fill: ink)[是否需要针对研究问题开展预试验（pilot study）以评估仪器与野外条件的匹配性？])
})
