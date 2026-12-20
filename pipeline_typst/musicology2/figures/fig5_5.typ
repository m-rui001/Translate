// 图 5-5　十二调式体系概览（CeTZ 重绘，中文标注）
// 据 Wiering, The Language of the Modes, 第 9 页示意图改用音名与中文标签绘制。
#import "@preview/cetz:0.5.3": canvas, draw

#let mode-chart() = canvas({
  import draw: *
  let accent = rgb("#4a2a5a")
  let accent2 = rgb("#7a4a8c")
  let ink = luma(45)
  let soft = luma(80)
  // 每个调式条目：编号、中文名、结束音、是否正格（authentic）、音阶音名
  let modes = (
    (num: "1", name: "多利亚", final: "D", auth: true, notes: ("D", "E", "F", "G", "A", "B", "C", "D")),
    (num: "2", name: "副多利亚", final: "D", auth: false, notes: ("A", "B", "C", "D", "E", "F", "G", "A")),
    (num: "3", name: "弗里吉亚", final: "E", auth: true, notes: ("E", "F", "G", "A", "B", "C", "D", "E")),
    (num: "4", name: "副弗里吉亚", final: "E", auth: false, notes: ("B", "C", "D", "E", "F", "G", "A", "B")),
    (num: "5", name: "利底亚", final: "F", auth: true, notes: ("F", "G", "A", "B♭", "C", "D", "E", "F")),
    (num: "6", name: "副利底亚", final: "F", auth: false, notes: ("C", "D", "E", "F", "G", "A", "B♭", "C")),
    (num: "7", name: "混合利底亚", final: "G", auth: true, notes: ("G", "A", "B", "C", "D", "E", "F", "G")),
    (num: "8", name: "副混合利底亚", final: "G", auth: false, notes: ("D", "E", "F", "G", "A", "B", "C", "D")),
    (num: "9", name: "爱奥利亚", final: "A", auth: true, notes: ("A", "B", "C", "D", "E", "F", "G", "A")),
    (num: "10", name: "副爱奥利亚", final: "A", auth: false, notes: ("E", "F", "G", "A", "B", "C", "D", "E")),
    (num: "11", name: "伊奥尼亚", final: "C", auth: true, notes: ("C", "D", "E", "F", "G", "A", "B", "C")),
    (num: "12", name: "副伊奥尼亚", final: "C", auth: false, notes: ("G", "A", "B", "C", "D", "E", "F", "G")),
  )
  let top = 11.15
  let step = 1.62
  for i in range(6) {
    let y = top - i * step
    for j in range(2) {
      let m = modes.at(2 * i + j)
      let x = if j == 0 { 0.2 } else { 8.0 }
      let fill = if i < 4 { rgb("#fbf8fd") } else { rgb("#f4edf8") }
      rect((x, y - 0.58), (x + 6.75, y + 0.58), radius: 0.1, stroke: 0.55pt + luma(165), fill: fill)
      // 第一行：编号、调式名、结束音
      content((x + 0.16, y + 0.28), anchor: "west", text(size: 8.6pt, weight: "bold", fill: accent)[#m.num　#m.name] + text(size: 7.8pt, fill: soft)[（结束音：#m.final）])
      // 第二行：音阶音名，边界音（首音、中界音、末音）加粗标出
      let mid = if m.auth { 4 } else { 3 }
      let parts = ()
      for (k, nt) in m.notes.enumerate() {
        let boundary = k == 0 or k == mid or k == 7
        let piece = if boundary {
          text(size: 9pt, weight: "bold", fill: accent2, nt)
        } else {
          text(size: 8.8pt, fill: ink, nt)
        }
        if k < 7 {
          parts.push(piece + h(0.46em))
        } else {
          parts.push(piece)
        }
      }
      content((x + 0.16, y - 0.24), anchor: "west", parts.join())
    }
  }
  // 右侧括号：第 9—12 调式为十六世纪新增
  line((15.05, top - 4 * step + 0.55), (15.05, top - 5 * step - 0.55), stroke: 0.9pt + accent2)
  line((14.98, top - 4 * step + 0.55), (15.05, top - 4 * step + 0.55), stroke: 0.9pt + accent2)
  line((14.98, top - 5 * step - 0.55), (15.05, top - 5 * step - 0.55), stroke: 0.9pt + accent2)
  // 图例（分两行，避免超出画布宽度）
  content((0.2, 0.52), anchor: "west", text(size: 8.2pt, fill: soft)[粗体音名标出各调式的首音、中界音（正格为第五音，副格为第四音）与末音，即五度与四度音程种类的边界。])
  content((0.2, 0.12), anchor: "west", text(size: 8.2pt, fill: soft)[第 9—12 调式为十六世纪新增，系八调式体系向十二调式体系的扩展。])
})
