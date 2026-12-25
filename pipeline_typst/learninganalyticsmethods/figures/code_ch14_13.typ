// 原图：code/ch14_13.png（749×66px）；重排为两行等宽代码。
#set page(width: 269.64pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8pt)
#show raw: set text(size: 8pt, font: "DejaVu Sans Mono")
#raw(block: true, lang: "r", "event_log |> filter_activity_frequency(percentage =
  0.8) -> event_log_trimmed")
