// 原图：code/ch14_08.png（774×100px）；重排为三行等宽代码。
#set page(width: 278.64pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8pt)
#show raw: set text(size: 8pt, font: "DejaVu Sans Mono")
#raw(block: true, lang: "r", "event_log |> activity_frequency(\"activity\") |> plot()
event_log |> group_by(AchievingGroup) |>
  activity_frequency(\"activity\") |> plot()")
