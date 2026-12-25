// 图 4.3  带重复读取、处理、输出循环的伪代码示例
// 原图 886×392
#import "_kit.typ": *
#fig(886, 392, wcm: 13, h => {
  let (P, rect, txt, ln) = (h.P, h.rect, h.txt, h.ln)
  // 上下粗边框线
  rect(0, 0, 886, 8, fill: ink, stroke: none)
  rect(0, 96, 886, 100, fill: ink, stroke: none)
  rect(0, 382, 886, 392, fill: ink, stroke: none)
  // 标题行
  txt(24, 50, [*程序* input_process_output], size: 19pt, anchor: "west")
  // 循环体
  txt(24, 145, [重复], size: 19pt, anchor: "west", weight: "bold")
  txt(60, 195, [读取输入数据], size: 19pt, anchor: "west")
  txt(60, 245, [处理输入数据], size: 19pt, anchor: "west")
  txt(60, 295, [输出处理后的数据], size: 19pt, anchor: "west")
  txt(24, 348, [直到用户退出], size: 19pt, anchor: "west", weight: "bold")
})
