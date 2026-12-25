// =====================================================================
// 图 1.3 —— “谷仓着火了！”：以送水方式类比三种传热机制
// 原图：figures/fig01-03.png（1986×2247 px）
// 1 消防水龙带直射（↔ 热辐射）；2 传桶队列（↔ 热传导）；3 单人提桶（↔ 热对流）
// 卡通场景用简化的矢量人物/建筑示意重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 2247
#let u = W / 1986
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 15.02cm, height: 17.52cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Comic Sans MS", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 简化人物：头 + 躯干 + 两腿（x,y 为脚下点，h 为身高）
#let person(x, y, h, lean: 0) = {
  let hd = h * 0.16
  draw.circle(P(x, y - h + hd), radius: hd * u * 1cm, fill: white, stroke: 1.6pt)
  let sh = (x, y - h + 2 * hd)
  let hip = (x + lean, y - h * 0.40)
  draw.line(P(sh.at(0), sh.at(1)), P(hip.at(0), hip.at(1)), stroke: 2.2pt)
  // 手臂
  draw.line(P(sh.at(0), sh.at(1)), P(sh.at(0) - h * 0.20, y - h * 0.58), stroke: 2pt)
  draw.line(P(sh.at(0), sh.at(1)), P(sh.at(0) + h * 0.20, y - h * 0.58), stroke: 2pt)
  // 腿
  draw.line(P(hip.at(0), hip.at(1)), P(x - h * 0.16, y), stroke: 2.2pt)
  draw.line(P(hip.at(0), hip.at(1)), P(x + h * 0.16, y), stroke: 2.2pt)
}

// 水桶：上宽下窄的梯形
#let bucket(x, y) = {
  let w = 34
  let h = 40
  draw.line(
    P(x - w / 2, y), P(x + w / 2, y), P(x + w / 2 - 8, y + h), P(x - w / 2 + 8, y + h),
    fill: white, stroke: 1.8pt, close: true,
  )
  draw.line(P(x - w / 2, y), P(x - w / 2 + 10, y - 14), stroke: 1.4pt)
  draw.line(P(x - w / 2 + 10, y - 14), P(x + w / 2 - 10, y - 14), stroke: 1.4pt)
  draw.line(P(x + w / 2, y), P(x + w / 2 - 10, y - 14), stroke: 1.4pt)
}

#context canvas({
  draw.rect(P(0, 0), P(1986, 2247), fill: white, stroke: none)

  // 顶部斜体台词
  draw.content(P(120, 80), text(size: fs(52), style: "italic")[快救火！谷仓着火了！], anchor: "west")

  // ---------- 右上：燃烧的谷仓 ----------
  // 谷仓主体
  draw.rect(P(1420, 260), P(1690, 480), fill: white, stroke: 2.4pt)
  // 屋顶
  draw.line(P(1400, 260), P(1555, 150), P(1710, 260), fill: white, stroke: 2.4pt, close: true)
  // 筒仓（圆顶）
  draw.rect(P(1690, 190), P(1800, 480), fill: white, stroke: 2.4pt)
  draw.arc(P(1745, 190), radius: 55 * u * 1cm, start: 180deg, stop: 360deg, stroke: 2.4pt)
  // 小房子
  draw.rect(P(1820, 300), P(1920, 480), fill: white, stroke: 2.4pt)
  draw.line(P(1810, 300), P(1870, 250), P(1930, 300), fill: white, stroke: 2.4pt, close: true)
  // 火焰（黄/橙多层）
  let flame = (x, y, w, h, col) => {
    let pts = (
      P(x, y), P(x - w * 0.5, y - h * 0.45), P(x - w * 0.15, y - h * 0.60),
      P(x - w * 0.30, y - h), P(x + w * 0.05, y - h * 0.72),
      P(x + w * 0.30, y - h * 0.92), P(x + w * 0.25, y - h * 0.45), P(x + w * 0.5, y),
    )
    draw.line(..pts, fill: col, stroke: 1.4pt, close: true)
  }
  // 谷仓前火焰
  flame(1465, 300, 120, 300, rgb("#f7c531"))
  flame(1485, 300, 80, 220, rgb("#ef8b2c"))
  // 谷仓顶部火焰
  flame(1560, 170, 90, 240, rgb("#f7c531"))
  flame(1575, 170, 55, 170, rgb("#ef8b2c"))
  // 窗
  draw.rect(P(1510, 330), P(1560, 400), fill: rgb("#f7c531"), stroke: 1.8pt)

  // ---------- 左侧：水井 ----------
  // 井台（木桶状）
  draw.line(P(190, 840), P(360, 840), P(345, 1010), P(205, 1010), fill: white, stroke: 2.2pt, close: true)
  // 井上木架 + 摇柄
  draw.line(P(200, 840), P(200, 700), stroke: 2.4pt)
  draw.line(P(340, 840), P(340, 700), stroke: 2.4pt)
  draw.line(P(200, 730), P(340, 730), stroke: 2.4pt)
  draw.line(P(190, 780), P(200, 730), stroke: 2.4pt)
  draw.line(P(200, 780), P(170, 780), stroke: 2.4pt)

  // ---------- 编号 1：水龙带直射 ----------
  // 站在井架上的消防员
  person(380, 700, 180, lean: 10)
  person(455, 720, 165, lean: 30)
  // 水龙带（蓝色双线，喷向谷仓）
  draw.line(P(430, 560), P(1360, 330), stroke: (paint: rgb("#3a6ea5"), thickness: 6pt))
  draw.line(P(430, 570), P(1360, 340), stroke: (paint: rgb("#7fa6cc"), thickness: 4pt))
  // 水流弧线
  for i in range(5) {
    draw.line(P(430 + i * 10, 555 + i * 2), P(1360, 325 + i * 3), stroke: (paint: rgb("#9fc1de"), thickness: 2pt))
  }
  draw.content(P(880, 270), text(size: fs(60))[1], anchor: "center")

  // ---------- 编号 2：传桶队列 ----------
  // 一队人从井边排到谷仓
  let px = 570
  let py = 1040
  for i in range(7) {
    person(px + i * 95, py + calc.rem(i, 2) * 20, 190, lean: 8)
    if i < 6 {
      bucket(px + i * 95 + 52, py - 110 + calc.rem(i, 2) * 10)
    }
  }
  draw.content(P(1040, 820), text(size: fs(60))[2], anchor: "center")
  // 谷仓旁接桶的人
  person(1320, 1010, 195, lean: -10)
  person(1480, 1000, 185, lean: 5)
  bucket(1390, 880)

  // ---------- 编号 3：单人提桶（底部弧形路径） ----------
  // 一条从井到谷仓的弧形虚线路径
  let arcpts = ()
  for i in range(31) {
    let t = i / 30
    // 二次贝塞尔：井底 -> 中下 -> 谷仓
    let x = (1 - t) * (1 - t) * 420 + 2 * (1 - t) * t * 1600 + t * t * 1520
    let y = (1 - t) * (1 - t) * 1100 + 2 * (1 - t) * t * 1960 + t * t * 1450
    arcpts.push(P(x, y))
  }
  draw.line(..arcpts, stroke: 2pt)

  // 跑步者
  person(1300, 1900, 230, lean: 25)
  // 其手中的桶
  bucket(1365, 1730)
  draw.content(P(1500, 1830), text(size: fs(60))[3], anchor: "center")

  // ---------- 底部说明文字 ----------
  draw.content(
    P(260, 1340),
    {
      set text(size: fs(29))
      par(leading: 1.3em)[
        把水比作热量，把人比作传热介质，则： \ \
        情形 1\ \ 水管把水从井直接送到谷仓，不依赖介质。这类似于真空或大多数气体中的#emph[热辐射]。 \ \
        情形 2\ \ 水通过传水队列这一介质从井送到谷仓。这类似于#emph[导热]。 \ \
        情形 3\ \ 介质变成单个跑步者提桶从井送到谷仓。这类似于#emph[对流]。
      ]
    },
    anchor: "north-west",
    width: 1400 * u * 1cm,
  )
})
