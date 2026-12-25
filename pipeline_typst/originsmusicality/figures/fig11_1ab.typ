// 图 11-1（A、B）　夜莺歌曲的层级组织（CeTZ 重绘）
// A：雄夜莺约两分钟连续夜间鸣唱的频谱图（9 行，约 30 首依次发出的独特歌曲，
//    方框标出与第 2 首同型的第 31 首歌曲）；
// B：(i) 一种歌曲类型的振幅包络，(ii) 其频谱图，标出结构成分 b、b、p、y。
// 注：频谱图为按原图布局与音节分布绘制的矢量示意（非逐像素声学数据）。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 14cm, height: 584 / 555 * 14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 555
#let H = 584
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let g(v) = luma(calc.clamp(v, 0, 255) / 255 * 100%)

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ═══════════ 面板 A：连续鸣唱频谱图 ═══════════
  content(P(2, 3), anchor: "north-west", text(size: 9pt)[A])
  // 灰色高亮框（第 2 首 / 第 31 首同型歌曲）
  rect(P(167, 18), P(248, 52), fill: g(205), stroke: none)
  rect(P(393, 299), P(469, 332), fill: g(205), stroke: none)

  // 外框与 9 行分隔线
  for r in range(10) {
    let yy = 17 + r * 35.1
    line(P(35, yy), P(523, yy), stroke: 0.7pt + g(90))
  }
  line(P(35, 17), P(35, 333), stroke: 0.7pt + g(90))
  line(P(523, 17), P(523, 333), stroke: 0.7pt + g(90))

  // 每行 4 个歌曲片段（由确定性正弦函数生成小音节块，模拟频谱图上的音节分布）
  let clusters = ((68, 150), (170, 262), (300, 392), (430, 512))
  for r in range(9) {
    let cy = 17 + r * 35.1 + 17.5
    for (ci, cl) in clusters.enumerate() {
      let (x0, x1) = cl
      let n = 12 + calc.rem(r * 3 + ci * 2, 5)
      for k in range(n) {
        let t = (k + 0.5) / n
        let x = x0 + (x1 - x0) * t
        // 音高轨迹：随歌曲与位置变化，在中线上下起伏
        let ph = r * 1.3 + ci * 2.1 + k * 0.9
        let dy = -9 * calc.sin(ph) * (0.5 + 0.5 * calc.sin(t * 3.1 + r))
        let w = 1.6 + 1.4 * calc.abs(calc.sin(k * 1.7 + r))
        let h = 2.2 + 2.0 * calc.abs(calc.cos(k * 1.1 + ci))
        // 音节块（加粗短线或椭圆，模拟小黑斑）
        if calc.rem(k + r + ci, 3) == 0 {
          line(P(x - w, cy + dy), P(x + w, cy + dy), stroke: 2.0pt + black, line-cap: "round")
        } else {
          circle(P(x, cy + dy), radius: (w * 0.55 * u, h * 0.55 * u), fill: black, stroke: none)
        }
        // 偶尔叠加竖直细线（宽带瞬态）
        if calc.rem(k * 2 + r, 5) == 0 {
          line(P(x, cy + dy - 4), P(x, cy + dy + 4), stroke: 0.6pt + g(60))
        }
      }
    }
  }
  // 左侧纵轴标题
  content(P(12, 170), anchor: "center", angle: -90deg, text(size: 9pt)[频率（kHz）])
  content(P(520, 337), anchor: "north-east", text(size: 7.5pt)[时间（s）])

  // ═══════════ 面板 B ═══════════
  content(P(2, 311), anchor: "north-west", text(size: 9pt)[B])
  content(P(14, 388), anchor: "center", text(size: 8pt)[(i)])
  content(P(14, 460), anchor: "center", text(size: 8pt)[(ii)])
  content(P(516, 360), anchor: "east", text(size: 7.5pt)[时间（s）])

  // 波形框
  line(P(35, 369), P(523, 369), stroke: 0.8pt + black)
  line(P(35, 403), P(523, 403), stroke: 0.8pt + black)
  line(P(35, 369), P(35, 403), stroke: 0.8pt + black)
  line(P(523, 369), P(523, 403), stroke: 0.8pt + black)
  // 分段竖线
  for xx in (50, 135, 290, 490, 520) {
    line(P(xx, 369), P(xx, 403), stroke: 0.6pt + g(70))
  }
  // 波形基线
  let wbase = 386
  line(P(38, wbase), P(520, wbase), stroke: 0.7pt + black)
  // 振幅包络（上下对称的黑色填充）：位置对应声音事件
  let pulses = (
    (78, 1.6), (108, 2.4), (130, 2.2), (168, 3.0), (180, 3.4), (192, 2.2),
    (212, 2.2), (224, 3.2), (236, 3.6), (248, 3.2), (260, 3.6), (272, 3.0),
    (300, 4.2), (315, 10), (330, 9), (345, 9), (360, 10), (375, 9), (390, 10),
    (405, 9), (420, 10), (435, 9), (450, 10), (465, 9), (480, 10), (507, 6),
  )
  for (px, amp) in pulses {
    let w = if px > 500 { 4.5 } else if px > 290 { 6.5 } else { 4.5 }
    circle(P(px, wbase), radius: (w * u, amp * u), fill: black, stroke: none)
  }

  // 频谱图框（5 个灰度分区）
  let segs = ((50, 135), (135, 290), (290, 490), (490, 520))
  for (a, b) in segs {
    rect(P(a, 403), P(b, 568), fill: g(236), stroke: none)
  }
  line(P(35, 403), P(523, 403), stroke: 0.8pt + black)
  line(P(35, 568), P(523, 568), stroke: 0.8pt + black)
  line(P(35, 403), P(35, 568), stroke: 0.8pt + black)
  line(P(523, 403), P(523, 568), stroke: 0.8pt + black)
  for xx in (50, 135, 290, 490, 520) {
    line(P(xx, 403), P(xx, 568), stroke: 0.6pt + g(70))
  }

  // 各成分的频谱音节示意
  // 第一段 b：极弱音节（x≈85..115）
  let minor = ((82, 490, 4, 10), (100, 468, 5, 12), (112, 440, 4, 8))
  for (px, py, w, h) in minor {
    line(P(px, py - h), P(px + 2, py + h), stroke: 1.1pt + g(70), line-cap: "round")
  }
  // 第二段 b：渐强音节群（x≈150..270）
  for k in range(11) {
    let px = 152 + k * 10.5
    let py = 470 - 3 * calc.sin(k * 0.8)
    line(P(px, py - 9), P(px + 3, py + 10), stroke: 1.4pt + g(45), line-cap: "round")
    line(P(px + 6, 505 - 2 * calc.sin(k * 1.3)), P(px + 8, 520 - 2 * calc.sin(k * 1.3)), stroke: 0.9pt + g(70))
  }
  // 中段至 p：周期性音节（13 个，深黑色）
  for k in range(13) {
    let px = 303 + k * 14.5
    let top = 455 - 6 * calc.sin(k * 0.5)
    line(P(px, top), P(px + 2, 548), stroke: 1.8pt + g(30), line-cap: "round")
    line(P(px - 2, 480 + 5 * calc.cos(k)), P(px + 3, 530 + 5 * calc.cos(k)), stroke: 1.2pt + g(45))
    // 上方弱谐波成分
    for j in range(3) {
      line(P(px - 1 + j * 3, 525 + j * 4), P(px + 1 + j * 3, 543 + j * 4), stroke: 0.7pt + g(80))
    }
  }
  // 最后一段 y：收尾音节（x≈500..515）
  line(P(500, 455), P(505, 520), P(512, 540), P(516, 470), stroke: 1.8pt + g(30), line-join: "round")
  line(P(506, 430), P(510, 470), stroke: 1.1pt + g(60))

  // 时间与结构标签
  content(P(210, 408), anchor: "north", text(size: 8pt, fill: black)[1])
  content(P(408, 408), anchor: "north", text(size: 8pt, fill: black)[2])
  for (px, lab) in ((85, "b"), (200, "b"), (400, "p"), (512, "y")) {
    content(P(px, 571), anchor: "north", text(size: 8pt)[#lab])
  }
})
