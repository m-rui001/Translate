// 图 14.01：DFG 的逐步构建（事件日志 → 案例序列 → 直接跟随图）
// 原图 931×449：左侧事件日志表，右侧两组案例序列与对应的直接跟随图（DFG）。
#set page(width: 14.0cm, height: 14.0cm * 449 / 931, margin: 0pt, fill: white)
#set text(font: "Arial", size: 5.2pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 931.0
#let H = 449.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

// 活动与案例配色（与原图一致）
#let acol = (
  calendar: rgb("#b8b2da"), lecture: rgb("#e4d88a"), instructions: rgb("#e6a23c"),
  video: rgb("#2f7fb8"), assignment: rgb("#62bd72"),
)
#let seqcol = (
  C: rgb("#c2187c"), L: rgb("#f2c85b"), I: rgb("#f08a72"), V: rgb("#a51d78"),
  A: rgb("#b23a55"), T: rgb("#1ba39a"), P: rgb("#e58bb0"),
)

// 圆角小方块字母节点
#let letter(x, y, ch, fill, w: 21, h: 19, fs: 5pt) = {
  draw.rect(((x - w / 2) * u, -(y - h / 2) * u), ((x + w / 2) * u, -(y + h / 2) * u),
    radius: 1.5pt, fill: fill, stroke: 0.4pt + rgb("#444444"))
  draw.content((x * u, -y * u), anchor: "center", text(size: fs, fill: white, weight: "bold", ch))
}

// 竖向序列：xs 起点、ys 各节点 y 坐标列表、chars 字符合集、cols 各字符颜色
#let sequence(x, ys, chars, cols) = {
  for i in range(chars.len()) {
    letter(x, ys.at(i), chars.at(i), cols.at(chars.at(i)))
    if i + 1 < chars.len() {
      let y1 = ys.at(i) + 9.5
      let y2 = ys.at(i + 1) - 9.5
      draw.line((x * u, -y1 * u), (x * u, -y2 * u), stroke: 0.8pt + rgb("#333333"),
        mark: (end: "stealth", fill: rgb("#333333"), scale: 0.55))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左侧事件日志表 ============
  let rows = (
    ("Layla", "日历", "8.1.2023 18:44", "Layla_Session_1", "calendar", "m"),
    ("Sophia", "日历", "8.1.2023 18:45", "Sophia_Session_1", "calendar", "m"),
    ("Layla", "讲座", "8.1.2023 18:48", "Layla_Session_1", "lecture", "m"),
    ("Carmen", "日历", "8.1.2023 18:50", "Carmen_Session_1", "calendar", "t"),
    ("Sophia", "说明", "9.1.2023 18:51", "Sophia_Session_1", "instructions", "m"),
    ("Layla", "视频", "8.1.2023 18:52", "Layla_Session_1", "video", "m"),
    ("Sophia", "视频", "8.1.2023 18:53", "Sophia_Session_1", "video", "m"),
    ("Layla", "作业", "8.1.2023 18:54", "Layla_Session_1", "assignment", "m"),
    ("Carmen", "讲座", "8.1.2023 19:00", "Carmen_Session_1", "lecture", "t"),
    ("Sophia", "作业", "8.1.2023 19:01", "Sophia_Session_1", "assignment", "m"),
    ("Layla", "日历", "8.1.2023 19:11", "Layla_Session_2", "calendar", "p"),
    ("Carmen", "说明", "8.1.2023 19:12", "Carmen_Session_1", "instructions", "t"),
    ("Layla", "说明", "8.1.2023 19:14", "Layla_Session_2", "instructions", "p"),
    ("Carmen", "日历", "8.1.2023 19:16", "Carmen_Session_1", "calendar", "t"),
    ("Layla", "讲座", "8.1.2023 19:19", "Layla_Session_2", "lecture", "p"),
    ("Layla", "讲座", "8.1.2023 19:20", "Layla_Session_2", "lecture", "p"),
  )
  let case-col = (m: rgb("#b0358a"), t: rgb("#1f9e8f"), p: rgb("#dc87ab"))
  // 表头与分隔线
  let xs = (13, 64, 157, 285)
  let y0 = 22
  draw.content((xs.at(0) * u, -(y0 - 3) * u), anchor: "west", text(size: 4.9pt, weight: "bold", "User"))
  draw.content((xs.at(1) * u, -(y0 - 3) * u), anchor: "west", text(size: 4.9pt, weight: "bold", "Activity"))
  draw.content((xs.at(2) * u, -(y0 - 3) * u), anchor: "west", text(size: 4.9pt, weight: "bold", "时间"))
  draw.content((xs.at(3) * u, -(y0 - 3) * u), anchor: "west", text(size: 4.9pt, weight: "bold", "Case (session)"))
  draw.line((2 * u, -(y0 + 6) * u), (380 * u, -(y0 + 6) * u), stroke: 0.6pt + rgb("#888888"))
  for (i, r) in rows.enumerate() {
    let y = 40 + i * 25.3
    draw.content((xs.at(0) * u, -y * u), anchor: "west", text(size: 4.6pt, weight: "bold", r.at(0)))
    draw.content((xs.at(1) * u, -y * u), anchor: "west", text(size: 4.6pt, weight: "bold", fill: acol.at(r.at(4)), r.at(1)))
    draw.content((xs.at(2) * u, -y * u), anchor: "west", text(size: 4.6pt, weight: "bold", r.at(2)))
    draw.content((xs.at(3) * u, -y * u), anchor: "west", text(size: 4.6pt, weight: "bold", fill: case-col.at(r.at(5)), r.at(3)))
  }

  // ============ 第一组：案例序列面板 ============
  draw.rect(P(392, 0), P(665, 449), fill: rgb("#f7f7f7"), stroke: none)
  // 序列 1：C L V A（紫红系）
  sequence(412, (45, 92, 139, 186), "CLVA", (C: rgb("#a51d78"), L: rgb("#a51d78"), V: rgb("#a51d78"), A: rgb("#a51d78")))
  // 序列 2：C I V A
  sequence(452, (72, 119, 166, 213), "CIVA", (C: seqcol.C, I: seqcol.I, V: seqcol.V, A: rgb("#b23a45")))
  // 序列 3：C L I C（青色）
  sequence(494, (115, 162, 250, 338), "CLIC", (C: seqcol.T, L: seqcol.T, I: seqcol.T))
  // 序列 4：C I L L（粉色）
  sequence(532, (180, 228, 290, 352), "CILL", (C: seqcol.P, I: seqcol.P, L: seqcol.P))

  // 第一幅 DFG：C→{L,I}，{L,I}→V→A
  let dfg1 = (C: (575, 130), L: (535, 172), I: (615, 172), V: (575, 214), A: (575, 256))
  {
    draw.line(((575 - 10) * u, -(130 + 9.5) * u), ((535 + 10) * u, -(172 - 9.5) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
    draw.line(((575 + 10) * u, -(130 + 9.5) * u), ((615 - 10) * u, -(172 - 9.5) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
    draw.line(((535 + 10) * u, -(172 + 9.5) * u), ((575 - 10) * u, -(214 - 9.5) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
    draw.line(((615 - 10) * u, -(172 + 9.5) * u), ((575 + 10) * u, -(214 - 9.5) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
    draw.line((575 * u, -(214 + 9.5) * u), (575 * u, -(256 - 9.5) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
  }
  letter(575, 130, "C", rgb("#d9d4ee"), fs: 5pt)
  letter(535, 172, "L", rgb("#f5e6a8"), fs: 5pt)
  letter(615, 172, "I", rgb("#f5c18a"), fs: 5pt)
  letter(575, 214, "V", seqcol.V)
  letter(575, 256, "A", rgb("#8fc99a"))

  // 过渡箭头（双线）
  draw.line((682 * u, -224 * u), (704 * u, -224 * u), stroke: 1.6pt + rgb("#bdbdbd"))
  draw.line((704 * u, -218 * u), (682 * u, -218 * u), stroke: 1.6pt + rgb("#bdbdbd"))

  // ============ 第二组：加入回环与交互后的面板 ============
  draw.rect(P(712, 0), P(931, 449), fill: rgb("#f7f7f7"), stroke: none)
  sequence(732, (45, 92, 139, 186), "CLVA", (C: seqcol.C, L: seqcol.C, V: seqcol.C, A: seqcol.C))
  sequence(772, (72, 119, 166, 213), "CIVA", (C: seqcol.C, I: seqcol.I, V: seqcol.V, A: seqcol.A))
  sequence(814, (115, 162, 250, 338), "CLIC", (C: seqcol.T, L: seqcol.T, I: seqcol.T))
  sequence(852, (180, 228, 290, 352), "CILL", (C: seqcol.P, I: seqcol.P, L: seqcol.P))

  // 最终 DFG：C 与 {L,I} 双向/单向，L 自环，L/I → V → A
  let C2 = (825, 130)
  let L2 = (785, 172)
  let I2 = (865, 172)
  let V2 = (825, 214)
  let A2 = (825, 256)
  draw.line(((825 - 8) * u, -(130 + 9.5) * u), ((785 + 10) * u, -(172 - 9.5) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
  draw.line(((825 + 8) * u, -(130 + 9.5) * u), ((865 - 10) * u, -(172 - 9.5) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
  // L ↔ I 双向
  draw.line(((785 + 10) * u, -(172 - 3) * u), ((865 - 10) * u, -(172 - 3) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
  draw.line(((865 - 10) * u, -(172 + 3) * u), ((785 + 10) * u, -(172 + 3) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
  // L 自环
  draw.bezier(((785 - 10) * u, -(172 - 4) * u), ((785 - 10) * u, -(172 + 4) * u), ((785 - 26) * u, -(172 - 12) * u), ((785 - 26) * u, -(172 + 12) * u), stroke: 0.8pt + rgb("#333333"))
  draw.line(((785 + 10) * u, -(172 + 9.5) * u), ((825 - 8) * u, -(214 - 9.5) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
  draw.line(((865 - 10) * u, -(172 + 9.5) * u), ((825 + 8) * u, -(214 - 9.5) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
  draw.line((825 * u, -(214 + 9.5) * u), (825 * u, -(256 - 9.5) * u), stroke: 0.8pt + rgb("#333333"), mark: (end: "stealth", fill: rgb("#333333"), scale: 0.5))
  letter(825, 130, "C", rgb("#e0dcf2"), fs: 5pt)
  letter(785, 172, "L", rgb("#f5e6a8"), fs: 5pt)
  letter(865, 172, "I", rgb("#f5c18a"), fs: 5pt)
  letter(825, 214, "V", seqcol.V)
  letter(825, 256, "A", rgb("#8fc99a"))
})
