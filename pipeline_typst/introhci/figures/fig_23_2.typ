// ============================================================
// 图 23.2 —— 音频文件“Get Info”窗口（文件名 message-66957-2020-12-11-1608）
// 含 Details/Artwork/Lyrics/Options/Sorting/File 选项卡及元数据表单
// 原图：figures/fig_23_2.png（1122×1502 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1122
#let H = 1502
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let lblc = rgb("#6a6a6a")
#let field-c = rgb("#a8a8a8")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 11pt)

// 元数据输入框
#let field(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 4 * u, fill: white,
    stroke: (paint: field-c, thickness: 1.4pt))
}
// 右对齐标签
#let lab(x, y, s, size: 11.5pt) = {
  draw.content(P(x, y), anchor: "east", text(size: size, fill: lblc)[#s])
}
// 空心五角星
#let star(cx, cy, r) = {
  let pts = ()
  for i in range(10) {
    let a = (-90 + i * 36) * 1deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, fill: none, stroke: (paint: rgb("#4a70b0"), thickness: 1.2pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(3, 3), P(1119, 1499), fill: none, stroke: (paint: rgb("#222222"), thickness: 2pt))

  // ---------- 顶部灰色标题区 ----------
  draw.rect(P(5, 5), P(1117, 270), fill: rgb("#d9d9d9"), stroke: none)
  draw.rect(P(5, 5), P(1117, 150), fill: rgb("#e6e6e6"), stroke: none)
  // 音符图标底板
  draw.rect(P(42, 42), P(246, 246), radius: 10 * u, fill: rgb("#eeeeee"),
    stroke: (paint: rgb("#dddddd"), thickness: 1.4pt))
  // 双音符（两个符头 + 符干 + 梁）
  draw.circle(P(112, 200), radius: 22 * u, fill: rgb("#bdbdbd"))
  draw.circle(P(198, 178), radius: 22 * u, fill: rgb("#bdbdbd"))
  draw.rect(P(118, 92), P(136, 200), fill: rgb("#bdbdbd"), stroke: none)
  draw.rect(P(204, 68), P(222, 178), fill: rgb("#bdbdbd"), stroke: none)
  draw.line(P(118, 92), P(222, 68), P(222, 110), P(118, 134),
    fill: rgb("#bdbdbd"), stroke: none, close: true)
  // 文件名
  draw.content(P(295, 106), anchor: "west",
    text(size: 18pt, fill: ink)[message-66957-2020-12-11-1608])

  // ---------- 选项卡 ----------
  let tabs = (("Details", 56, 226), ("Artwork", 226, 416), ("Lyrics", 416, 560),
    ("Options", 560, 720), ("Sorting", 720, 880), ("File", 880, 1050))
  draw.rect(P(56, 288), P(1050, 350), radius: 8 * u, fill: white,
    stroke: (paint: rgb("#c8c8c8"), thickness: 1.4pt))
  for (i, (name, x0, x1)) in tabs.enumerate() {
    if i == 0 {
      draw.rect(P(x0, 289), P(x1, 349), radius: 7 * u, fill: rgb("#8a8a8a"), stroke: none)
      draw.content(P((x0 + x1) / 2, 319), anchor: "center",
        text(size: 12.5pt, weight: "bold", fill: white)[#name])
    } else {
      if i > 1 {
        draw.line(P(x0, 292), P(x0, 346), stroke: (paint: rgb("#cccccc"), thickness: 1.2pt))
      }
      draw.content(P((x0 + x1) / 2, 319), anchor: "center",
        text(size: 12.5pt, fill: ink)[#name])
    }
  }

  // ---------- 表单 ----------
  // title（含排序箭头）
  draw.content(P(262, 412), anchor: "east", text(size: 11.5pt, fill: lblc)[title])
  draw.line(P(272, 398), P(280, 392), P(288, 398), stroke: (paint: lblc, thickness: 1.2pt))
  draw.line(P(272, 414), P(280, 420), P(288, 414), stroke: (paint: lblc, thickness: 1.2pt))
  field(292, 392, 1055, 438)
  draw.content(P(302, 415), anchor: "west", text(size: 11.5pt)[message-66957-2020-12-11-1608])

  // 其余文本框
  lab(262, 478, [artist]); field(292, 456, 1055, 502)
  lab(262, 545, [album]); field(292, 523, 1055, 569)
  lab(262, 612, [album artist]); field(292, 590, 1055, 636)
  lab(262, 680, [composer]); field(292, 658, 1055, 704)

  // Show composer 复选框
  draw.rect(P(292, 722), P(320, 750), radius: 4 * u, fill: white,
    stroke: (paint: field-c, thickness: 1.4pt))
  draw.content(P(332, 736), anchor: "west", text(size: 11.5pt)[Show composer in all views])

  // grouping
  lab(262, 795, [grouping]); field(292, 773, 1055, 819)

  // genre 下拉框
  lab(262, 860, [genre]); field(292, 838, 458, 884)
  draw.line(P(438, 855), P(448, 866), P(458, 855), stroke: (paint: ink, thickness: 1.6pt))

  // year
  lab(262, 926, [year]); field(292, 904, 458, 950)

  // track
  lab(262, 990, [track])
  field(292, 968, 350, 1014)
  draw.content(P(362, 990), anchor: "center", text(size: 11.5pt, fill: lblc)[of])
  field(400, 968, 458, 1014)

  // disc number
  lab(262, 1052, [disc number])
  field(292, 1030, 350, 1076)
  draw.content(P(362, 1052), anchor: "center", text(size: 11.5pt, fill: lblc)[of])
  field(400, 1030, 458, 1076)

  // compilation
  lab(262, 1094, [compilation])
  draw.rect(P(292, 1080), P(320, 1108), radius: 4 * u, fill: white,
    stroke: (paint: field-c, thickness: 1.4pt))
  draw.content(P(332, 1094), anchor: "west",
    text(size: 11.5pt)[Album is a compilation of songs by various artists])

  // rating：5 颗空心星 + 空心爱心
  lab(262, 1160, [rating])
  for i in range(5) {
    star(306 + i * 30, 1160, 13)
  }
  draw.content(P(462, 1160), anchor: "center", text(size: 15pt, fill: rgb("#4a70b0"))[♡])

  // bpm
  lab(262, 1202, [bpm]); field(292, 1180, 458, 1226)

  // play count 与 Reset 按钮
  lab(262, 1258, [play count])
  draw.content(P(292, 1258), anchor: "west",
    text(size: 11.5pt)[1 (Last played 11/12/2020, 18:18)])
  draw.rect(P(830, 1234), P(1055, 1288), radius: 8 * u, fill: white,
    stroke: (paint: rgb("#c0c0c0"), thickness: 1.4pt))
  draw.content(P(942, 1261), anchor: "center", text(size: 12pt)[Reset])

  // comments
  lab(262, 1338, [comments])
  field(292, 1314, 1055, 1358)

  // 底部按钮
  draw.rect(P(594, 1404), P(816, 1462), radius: 8 * u, fill: white,
    stroke: (paint: rgb("#c0c0c0"), thickness: 1.4pt))
  draw.content(P(705, 1433), anchor: "center", text(size: 12pt)[Cancel])
  draw.rect(P(840, 1404), P(1055, 1462), radius: 8 * u, fill: rgb("#5f95d0"),
    stroke: (paint: rgb("#3f75b0"), thickness: 1.4pt))
  draw.content(P(947, 1433), anchor: "center", text(size: 12pt, fill: white)[OK])
}, length: 1cm)
