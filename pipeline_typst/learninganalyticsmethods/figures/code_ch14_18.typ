// 原图：code/ch14_18.png（731×66px）；补全 group_by(AchievingGroup) 一行并重排为两行。
#set page(width: 263.16pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8pt)
#show raw: set text(size: 8pt, font: "DejaVu Sans Mono")
#raw(block: true, lang: "r", "event_log_trimmed |> group_by(AchievingGroup) |>
  process_map(frequency(\"relative\"))")
