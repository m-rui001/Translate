// ============================================================
// 图 15.4 —— (a) 手机“所有联系人”界面截图重绘；
//             (b) 定位朋友（1.3 Locate Friend）的任务分解树
// 原图：figures/fig_15_4.png（1050×1219 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1050
#let H = 1219
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 9pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 手机联系人界面 ============
  draw.content(P(8, 18), anchor: "west", text(size: 11pt)[(a)])

  // 手机外框（圆角矩形）
  draw.rect(P(222, 22), P(822, 900), radius: 6 * u, fill: rgb("#f4f4f4"),
    stroke: (paint: rgb("#222222"), thickness: 2pt))

  // 状态栏（黑底）
  draw.rect(P(224, 24), P(820, 68), fill: rgb("#111111"), stroke: none)
  draw.content(P(238, 46), anchor: "west", text(size: 8.4pt, fill: white)[▪▪▪▪ vodafone UK])
  draw.content(P(430, 46), anchor: "center", text(size: 8.4pt, fill: white)[08:19])
  // Wi-Fi 与 蓝牙/电池小图标
  draw.circle(P(352, 46), radius: 6 * u, stroke: (paint: white, thickness: 1pt))
  draw.circle(P(352, 46), radius: 2 * u, fill: white)
  draw.rect(P(742, 38), P(760, 54), fill: none, stroke: (paint: white, thickness: 1pt))
  draw.rect(P(760, 41), P(766, 51), fill: white, stroke: none)
  draw.rect(P(744, 40), P(752, 52), fill: white, stroke: none)

  // 导航栏（蓝色渐变示意为两段蓝色）
  draw.rect(P(224, 68), P(820, 132), fill: rgb("#7a9cc8"), stroke: none)
  draw.rect(P(224, 68), P(820, 100), fill: rgb("#9fb8dc"), stroke: none)
  // 返回按钮“Groups”、标题“All Contacts”、按钮“Cancel”
  draw.rect(P(238, 82), P(352, 120), radius: 8 * u, fill: rgb("#4a74b0"),
    stroke: (paint: rgb("#2e4f80"), thickness: 1pt))
  draw.content(P(295, 101), anchor: "center", text(size: 10.4pt, fill: white)[分组])
  draw.content(P(520, 100), anchor: "center", text(size: 15.5pt, weight: "bold", fill: white)[全部联系人])
  draw.rect(P(692, 82), P(806, 120), radius: 8 * u, fill: rgb("#4a74b0"),
    stroke: (paint: rgb("#2e4f80"), thickness: 1pt))
  draw.content(P(749, 101), anchor: "center", text(size: 10.4pt, fill: white)[取消])

  // 搜索/分组条
  draw.rect(P(224, 132), P(820, 168), fill: rgb("#b9bcc2"), stroke: none)
  draw.content(P(240, 150), anchor: "west", text(size: 15pt, weight: "bold", fill: white)[J])
  // 放大镜图标
  draw.circle(P(782, 148), radius: 6 * u, stroke: (paint: rgb("#666666"), thickness: 1.2pt))
  draw.line(P(787, 153), P(793, 159), stroke: (paint: rgb("#666666"), thickness: 1.4pt))

  // 联系人列表
  let names = (
    ("John", "Gray"), ("Johnson", "Dave"), ("johnston", "ian"), ("Johnston", "Peter"),
    ("Jolliffe", "Matthew"), ("Jones", "Christopher"), ("Jones", "Ed"), ("Jones", "Jon"),
    ("Jones", "Matt"),
  )
  let y0 = 168
  let rh = 81.3
  for (i, (sur, given)) in names.enumerate() {
    let yy = y0 + i * rh
    // 行分隔线
    if i > 0 {
      draw.line(P(224, yy), P(820, yy), stroke: (paint: rgb("#b0b0b0"), thickness: 0.8pt))
    }
    // 姓（粗体）+ 名（常规），同处一行排版
    draw.content(P(236, yy + rh / 2), anchor: "west",
      text(size: 15.5pt)[#strong(sur) #given])
  }
  draw.line(P(224, y0 + 9 * rh), P(820, y0 + 9 * rh), stroke: (paint: rgb("#b0b0b0"), thickness: 0.8pt))

  // 右侧字母索引
  let letters = ("A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M",
    "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z", "#")
  for (i, ch) in letters.enumerate() {
    draw.content(P(804, 182 + i * 25.6), anchor: "center",
      text(size: 8.2pt, weight: "bold", fill: rgb("#333333"))[#ch])
  }

  // ============ (b) 任务分解树 ============
  draw.content(P(8, 918), anchor: "west", text(size: 11pt)[(b)])

  let tbox(x0, y0, x1, y1, l1, l2) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 1.2pt))
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 - 16), anchor: "center", text(size: 11.2pt)[#l1])
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 + 18), anchor: "center", text(size: 11.2pt)[#l2])
  }
  tbox(384, 946, 646, 1032, [1.3 查找好友], [1/2])
  tbox(8, 1086, 296, 1178, [1.3.1 向下滚动], [滑动])
  tbox(348, 1086, 692, 1178, [1.3.2 向下滚动], [使用纵向索引])
  tbox(744, 1086, 1042, 1178, [1.3.3 确认姓名], [])

  // 三条分支箭头
  let arrow(x1, y1, x2, y2) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 1.2pt),
      mark: (end: "stealth", size: 5pt))
  }
  arrow(430, 1032, 160, 1084)
  arrow(520, 1032, 520, 1084)
  arrow(600, 1032, 890, 1084)
}, length: 1cm)
