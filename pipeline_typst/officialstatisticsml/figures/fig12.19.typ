// 图 12.19　TERRA 主要架构层次与组件
// 从左到右依次为 Sources（EUROSTAT / ISTAT GITHUB 数据源）→ Update → Storage（元数据/图数据/时间序列数据）
// → Processing（三个 Server）→ Visualization（Other / Graph analysis / Time series，带 TERRA 标识）。
#set page(width: 15cm, height: 15cm * 751 / 1352, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1352
#let H = 751
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let blue = rgb("#2f6fa8")
  let green = rgb("#4f9a4a")
  let dark = rgb("#3a3a3a")
  let pale = rgb("#f2f4f6")

  // 顶部列标题
  for (x, title) in ((62, [Sources]), (300, [Update]), (505, [Storage]), (790, [Processing]), (1080, [Visualization])) {
    draw.content(P(x, 22), text(size: 8.6pt, weight: "bold", fill: blue, title))
  }
  // 列分隔虚线
  for x in (258, 452, 742, 1000, 1345) {
    draw.line(P(x, 10), P(x, 740), stroke: 0.8pt + luma(120), dash: (3pt, 3pt))
  }

  // ---------------- Sources ----------------
  draw.rect(P(15, 115), P(235, 355), fill: white, stroke: 1.0pt + luma(40), radius: 12pt)
  draw.content(P(125, 94), text(size: 8.2pt, weight: "bold", fill: dark)[EUROSTAT])
  let ds = ([ANNUAL POPULATION], [ANNUAL INDUSTR. PROD.], [ANNUAL UNEMP.], [PRODUCT], [TRANSPORT], [FCN CLASSIFICATION], [NSTR CLASSIFICATION], [CPA CLASSIFICATION])
  for (k, name) in ds.enumerate() {
    let yy = 132 + k * 27
    draw.rect(P(30, yy), P(212, yy + 22), fill: rgb("#e3ecf5"), stroke: 0.4pt + blue)
    draw.content(P(38, yy + 11), anchor: "west", text(size: 5.2pt, fill: luma(20), name))
  }
  // ISTAT GITHUB
  draw.rect(P(15, 400), P(235, 540), fill: white, stroke: 1.0pt + luma(40), radius: 12pt)
  draw.content(P(125, 380), text(size: 8.2pt, weight: "bold", fill: dark)[ISTAT GITHUB])
  let ds2 = ([NSTR ITA], [CPA 3-DIGIT ITA], [CPA 2-DIGIT ITA])
  for (k, name) in ds2.enumerate() {
    let yy = 418 + k * 27
    draw.rect(P(30, yy), P(212, yy + 22), fill: rgb("#e3ecf5"), stroke: 0.4pt + blue)
    draw.content(P(38, yy + 11), anchor: "west", text(size: 5.2pt, fill: luma(20), name))
  }

  // 粗箭头 + Update Batch 齿轮框
  draw.line(P(252, 330), P(430, 330), stroke: 1.0pt + luma(30))
  draw.line(P(252, 500), P(430, 500), stroke: 1.0pt + luma(30))
  draw.rect(P(300, 285), P(440, 420), fill: white, stroke: 1.0pt + luma(30))
  draw.circle(P(370, 350), radius: 22 * u, fill: white, stroke: 1.4pt + luma(40))
  draw.content(P(370, 445), text(size: 7.4pt, fill: dark)[Update \ Batch])

  // ---------------- Storage ----------------
  let st = (
    (y: 42, h: 180, title: [Metadata], items: ([classification], [general], [map], [trade]), col: rgb("#f3e2a0")),
    (y: 235, h: 240, title: [Graph data], items: ([Intra graph], [Intra graph trim], [Extra graph], [Extra graph trim]), col: rgb("#cde8c8")),
    (y: 490, h: 160, title: [Time series data], items: ([Import data], [Export data]), col: rgb("#cde8c8")),
  )
  for s in st {
    draw.rect(P(460, s.y), P(735, s.y + s.h), fill: white, stroke: 1.0pt + luma(35), radius: 12pt)
    draw.content(P(598, s.y + 20), text(size: 8.2pt, weight: "bold", fill: dark, s.title))
    for (k, it) in s.items.enumerate() {
      let yy = s.y + 42 + k * 30
      draw.rect(P(492, yy), P(704, yy + 24), fill: s.col, stroke: 0.4pt + luma(120))
      draw.rect(P(497, yy + 4), P(509, yy + 14), fill: rgb("#e2b93b"), stroke: none)
      draw.content(P(516, yy + 12), anchor: "west", text(size: 5.4pt, fill: luma(15), it))
    }
  }

  // ---------------- Processing ----------------
  let srv = (
    (y: 90, title: [Metadata \ Server], desc: [Other \ Interactive map \ Basket of products \ Classification / Filter], icon: "doc"),
    (y: 300, title: [Graph \ Analysis \ Server], desc: [Graph analysis \ UE – EXTRA UE \ Intra graph \ Extra graph \ Intra graph trim \ Extra graph trim], icon: "graph"),
    (y: 560, title: [Time Series \ Server], desc: [Time series \ Import data \ Export data], icon: "chart"),
  )
  for s in srv {
    // 粗向右空心箭头
    let y = s.y
    // 灰色实心粗箭头：从 Storage 右侧指向 Processing 列
    draw.line(P(748, y), P(990, y), stroke: 4pt + luma(60), mark: (end: "stealth"))
    draw.content(P(870, y - 30), text(size: 7.2pt, fill: dark, s.title))
  }

  // ---------------- Visualization ----------------
  draw.rect(P(1080, 40), P(1340, 230), fill: white, stroke: 1.0pt + luma(35), radius: 12pt)
  draw.content(P(1200, 62), text(size: 8.4pt, weight: "bold", fill: dark)[Other])
  draw.rect(P(1100, 82), P(1300, 108), fill: rgb("#2f4a6a"), stroke: none)
  draw.content(P(1200, 95), text(size: 5.8pt, fill: white)[Interactive map])
  draw.rect(P(1100, 116), P(1300, 142), fill: rgb("#2f4a6a"), stroke: none)
  draw.content(P(1200, 129), text(size: 5.8pt, fill: white)[Basket of products])
  draw.rect(P(1100, 150), P(1300, 176), fill: rgb("#2f4a6a"), stroke: none)
  draw.content(P(1200, 163), text(size: 5.8pt, fill: white)[Classification / Filter])

  draw.rect(P(1080, 270), P(1340, 510), fill: white, stroke: 1.0pt + luma(35), radius: 12pt)
  draw.content(P(1200, 292), text(size: 8.4pt, weight: "bold", fill: dark)[Graph analysis])
  draw.rect(P(1100, 312), P(1300, 338), fill: rgb("#2f4a6a"), stroke: none)
  draw.content(P(1200, 325), text(size: 5.8pt, fill: white)[UE – EXTRA UE])
  for (k, t) in ([Intra graph], [Extra graph], [Intra graph trim], [Extra graph trim], [Intra graph trim]).enumerate() {
    let yy = 352 + calc.rem(k, 4) * 32
    if k < 4 {
      draw.rect(P(1120, yy), P(1280, yy + 24), fill: rgb("#d8e6f2"), stroke: 0.4pt + luma(110))
      draw.content(P(1200, yy + 12), text(size: 5.0pt, fill: luma(15), t))
    }
  }
  draw.rect(P(1100, 440), P(1300, 466), fill: rgb("#2f4a6a"), stroke: none)
  draw.content(P(1200, 453), text(size: 5.8pt, fill: white)[UE – World])
  for (k, t) in ([Intra graph], [Extra graph trim]).enumerate() {
    let yy = 474 + k * 20
    draw.rect(P(1120, yy), P(1280, yy + 16), fill: rgb("#d8e6f2"), stroke: 0.4pt + luma(110))
    draw.content(P(1200, yy + 8), text(size: 5.0pt, fill: luma(15), t))
  }

  draw.rect(P(1080, 560), P(1340, 700), fill: white, stroke: 1.0pt + luma(35), radius: 12pt)
  draw.content(P(1200, 582), text(size: 8.4pt, weight: "bold", fill: dark)[Time series])
  draw.rect(P(1100, 600), P(1300, 626), fill: rgb("#2f4a6a"), stroke: none)
  draw.content(P(1200, 613), text(size: 5.8pt, fill: white)[Time series])
  for (k, t) in ([Import data], [Export data]).enumerate() {
    let yy = 636 + k * 26
    draw.rect(P(1120, yy), P(1280, yy + 20), fill: rgb("#d8e6f2"), stroke: 0.4pt + luma(110))
    draw.content(P(1200, yy + 10), text(size: 5.0pt, fill: luma(15), t))
  }
  // TERRA 标识（右侧三个）
  for yy in (28, 258, 548) {
    draw.content(P(1270, yy), text(size: 9.4pt, weight: "bold", fill: rgb("#2f6fa8"))[TE])
    draw.content(P(1298, yy), text(size: 9.4pt, weight: "bold", fill: rgb("#4f9a4a"))[RRA])
  }
})
