// 图 4.2  常见流程图元素
// 原图 1358×856
#import "_kit.typ": *
#fig(1358, 856, wcm: 14, h => {
  let (P, rect, txt, pl, arr, ln, lines) = (h.P, h.rect, h.txt, h.pl, h.arr, h.ln, h.lines)
  let sw = st(ink, 0.9pt)
  let fs = 10.5pt
  let desc = (size: fs, anchor: "west")
  // 1 Start/End (Terminal)
  draw-oval(h, 2, 4, 220, 86)
  txt(360, 46, [Start/End (#emph[终端])], ..desc)
  // 2 Input/Output
  pl(((0, 320), (68, 182), (288, 182), (220, 320)), stroke: sw, close: true, fill: white)
  txt(395, 250, [输入/输出], ..desc)
  // 3 Process
  rect(0, 393, 220, 523, fill: white, stroke: sw)
  txt(395, 458, [处理], ..desc)
  // 4 Decision
  pl(((0, 663), (110, 595), (220, 663), (110, 731)), stroke: sw, close: true, fill: white)
  txt(395, 663, [判断], ..desc)
  // 5 Flowline
  arr((0, 848), (222, 848), col: ink, t: 1.2pt, scale: 0.6)
  txt(395, 843, [流程线], ..desc)
  // 右侧说明文字
  let D = (x, y, lines) => lines(x, y, lines, size: fs, anchor: "west")
  lines(800, 16, ("表示流程的开始与结束。",), size: fs, anchor: "west")
  lines(795, 196, ("表示输入与输出操作。", "例如可以是传感器输入或", "键盘输入，以及显示器输出", "或给电动机的指令。"), size: fs, anchor: "west")
  lines(795, 424, ("在此处理传入的信息。",), size: fs, anchor: "west")
  lines(795, 598, ("表示必须作出逻辑判断的位置；", "包含一个输入和两个输出。"), size: fs, anchor: "west")
  txt(795, 834, [操作顺序。], ..desc)
})
