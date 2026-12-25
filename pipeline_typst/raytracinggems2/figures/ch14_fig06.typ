// ============================================================
// 图 14-6：单帧路径追踪（左）与一百万个样本归一化累积（右）
// 原图 ch14_fig06.png（849×893）：顶部残留上一行正文（被裁切）与
// 绿色分隔线；其下为 12 行 CUDA 风格累积代码（含语法着色）；
// 下方左右两幅室内场景渲染——左为 1 spp 的强噪声图，右为累积后
// 的清晰图（木梁、立柱、书架与卡片）。底部深绿色分隔线。
// 渲染画面为矢量示意近似。
// ============================================================
#set page(width: 849pt, height: 893pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let bluec = rgb(28, 92, 158)
#let purplec = rgb(112, 58, 168)
#let greenc = rgb(104, 160, 46)
#let mono = ("Consolas", "DejaVu Sans Mono", "Courier New")

// 代码行：行号 + 带语法着色的代码
#let codeline(n, y, body) = {
  draw.content(P(44, y), anchor: "east", text(size: 14.2pt, fill: rgb(20, 20, 20), font: mono)[#n])
  draw.content(P(80, y), anchor: "west", text(size: 14.4pt, fill: rgb(24, 24, 24), font: mono)[#body])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 893), fill: white, stroke: none)

  // ===== 顶部被裁切的正文与绿色分隔线 =====
  draw.content(P(32, 0), anchor: "north-west", box(width: 700pt, height: 6pt, clip: true, align(bottom, text(size: 19pt, fill: rgb(20, 20, 20))[
      and then average the result per pixel.
    ])))
// ===== 12 行代码（行中心 y = 56 + (n-1)*23.65） =====
  let y0 = 56
  let dy = 23.65
  codeline(1, y0 + 0 * dy, [#text(fill: bluec)[uint2] launchIndex = #text(fill: purplec, "DispatchRaysIndex")#text[()]#text[.xy;]])
  codeline(2, y0 + 1 * dy, [#text(fill: greenc, style: "italic", "// Trace a path for the current pixel.")])
  codeline(3, y0 + 2 * dy, [#text(fill: greenc, style: "italic", "// ...")])
  codeline(4, y0 + 3 * dy, [#text(fill: greenc, style: "italic", "// Get the accumulated color.")])
  codeline(5, y0 + 4 * dy, [#text(fill: bluec)[float3] previousColor = accumulationBuffer[launchIndex].rgb;])
  // 第 6 行空行
  codeline(7, y0 + 6 * dy, [#text(fill: greenc, style: "italic", "// Add the current image's results.")])
  codeline(8, y0 + 7 * dy, [#text(fill: bluec)[float3] accumulatedColor = previousColor + radiance;])
  codeline(9, y0 + 8 * dy, [accumulationBuffer[launchIndex] = #text(fill: bluec, "float4")#text[(accumulatedColor, 1.f);]])
  // 第 10 行空行
  codeline(11, y0 + 10 * dy, [#text(fill: greenc, style: "italic", "// Normalize the accumulated results to get the final result.")])
  codeline(12, y0 + 11 * dy, [#text(fill: bluec)[return] linearToSrgb(accumulatedColor / gData.accumulatedFrames);])

  // ===== 左图：单帧路径追踪（强噪声） =====
  draw.rect(P(28, 394), P(430, 838), fill: rgb(8, 8, 8), stroke: 1pt + rgb(30, 30, 30))
  // 左侧大窗（亮灰矩形，带窗格）
  draw.rect(P(52, 438), P(190, 612), fill: rgb(196, 196, 196), stroke: 2pt + rgb(60, 60, 60))
  draw.line(P(121, 440), P(121, 610), stroke: 3pt + rgb(50, 50, 50))
  draw.line(P(54, 525), P(188, 525), stroke: 3pt + rgb(50, 50, 50))
  draw.rect(P(64, 450), P(112, 512), fill: rgb(226, 226, 226), stroke: none)
  // 右侧小窗
  draw.rect(P(270, 510), P(336, 618), fill: rgb(172, 172, 172), stroke: 2pt + rgb(50, 50, 50))
  draw.line(P(303, 512), P(303, 616), stroke: 2.4pt + rgb(50, 50, 50))
  draw.line(P(272, 566), P(334, 566), stroke: 2.4pt + rgb(50, 50, 50))
  // 底部受光地面/家具轮廓
  draw.rect(P(28, 724), P(430, 838), fill: rgb(58, 58, 58), stroke: none)
  draw.rect(P(70, 690), P(380, 730), fill: rgb(104, 104, 104), stroke: none)
  // 全幅采样噪声（大量明暗斑点）
  for i in range(520) {
    let fx = calc.rem(i * 0.6180339887 + 0.11, 1)
    let fy = calc.rem(i * 0.7548776662 + 0.37, 1)
    let x = 31 + fx * 396
    let y = 397 + fy * 438
    let r = 0.9 + 1.5 * calc.abs(calc.sin(i * 1.9))
    let v = 150 + 90 * calc.sin(i * 2.7)
    draw.circle(P(x, y), radius: r, fill: rgb(int(v), int(v), int(v)), stroke: none)
  }

  // ===== 右图：一百万样本累积（清晰室内） =====
  draw.rect(P(445, 394), P(842, 838), fill: rgb(176, 176, 176), stroke: 1pt + rgb(30, 30, 30))
  // 顶部斜向木梁（深灰棕色）
  for i in range(6) {
    let t = i / 5
    draw.line(P(446, 410 + t * 44), P(700 - t * 30, 398 + t * 18), stroke: 12pt + rgb(84, 80, 74))
    draw.line(P(700 - t * 30, 398 + t * 18), P(842, 430 + t * 40), stroke: 10pt + rgb(70, 66, 60))
  }
  // 天花板与后墙
  draw.rect(P(520, 470), P(842, 716), fill: rgb(196, 196, 194), stroke: none)
  // 左侧暗色墙/门框
  draw.rect(P(445, 394), P(506, 838), fill: rgb(112, 112, 110), stroke: none)
  draw.rect(P(455, 560), P(493, 720), fill: rgb(60, 58, 56), stroke: none)
  // 立柱（中央偏左，棕灰色带明暗）
  draw.rect(P(502, 394), P(536, 838), fill: rgb(118, 112, 104), stroke: none)
  draw.rect(P(506, 394), P(516, 838), fill: rgb(154, 148, 140), stroke: none)
  draw.rect(P(526, 394), P(536, 838), fill: rgb(86, 80, 74), stroke: none)
  // 书架/柜子（x 540..660, y 480..700）
  draw.rect(P(540, 486), P(658, 704), fill: rgb(154, 150, 142), stroke: 2pt + rgb(76, 72, 66))
  for sy in (538, 590, 642) {
    draw.line(P(542, sy), P(656, sy), stroke: 4pt + rgb(92, 88, 80))
  }
  // 架上物件：小相框/书/卡片（含字母标牌 A/B/C）
  draw.rect(P(548, 500), P(586, 534), fill: rgb(226, 222, 212), stroke: 1.4pt + rgb(80, 76, 70))
  draw.rect(P(596, 504), P(620, 534), fill: rgb(90, 86, 80), stroke: none)
  draw.rect(P(628, 498), P(652, 534), fill: rgb(206, 200, 188), stroke: 1.2pt + rgb(80, 76, 70))
  draw.rect(P(550, 548), P(580, 588), fill: rgb(110, 104, 96), stroke: none)
  draw.rect(P(588, 548), P(612, 588), fill: rgb(214, 208, 198), stroke: 1.2pt + rgb(80, 76, 70))
  draw.rect(P(620, 552), P(650, 588), fill: rgb(86, 82, 76), stroke: none)
  // 字母卡片（A、B、C 白色小牌，深色字）
  let card(x, y, ch, sz: 15pt) = {
    draw.rect(P(x, y), P(x + 28, y + 24), fill: rgb(244, 242, 236), stroke: 1.2pt + rgb(70, 66, 60))
    draw.content(P(x + 14, y + 12), anchor: "center", text(size: sz, fill: rgb(34, 34, 34), weight: "bold", font: ("Arial", "Noto Sans SC"))[#ch])
  }
  card(586, 604, "A")
  card(624, 612, "B", sz: 14pt)
  card(604, 662, "C")
  card(552, 654, "A", sz: 13pt)
  // 桌面/矮柜与地面
  draw.rect(P(540, 700), P(675, 724), fill: rgb(98, 92, 86), stroke: none)
  draw.rect(P(536, 724), P(842, 838), fill: rgb(188, 184, 176), stroke: none)
  draw.line(P(536, 752), P(842, 748), stroke: 2pt + rgb(150, 146, 138))
  draw.line(P(640, 724), P(600, 838), stroke: 2pt + rgb(158, 154, 146))
  // 右侧墙面的投影/暗角
  draw.rect(P(760, 470), P(842, 720), fill: rgb(158, 158, 156), stroke: none)
  draw.line(P(760, 470), P(842, 520), stroke: 1.5pt + rgb(140, 140, 138))

  // ===== 底部深绿色分隔线 =====
  draw.line(P(14, 860), P(836, 860), stroke: 5pt + rgb(0, 71, 49))
})
