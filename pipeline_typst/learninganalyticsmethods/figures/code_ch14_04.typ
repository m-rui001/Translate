// 原图：code/ch14_04.png（777×278px，底行被裁）；补全 session_id 计算与 ungroup()。
#set page(width: 330pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8pt)
#show raw: set text(size: 8pt, font: "DejaVu Sans Mono")
#raw(block: true, lang: "r", "sessioned_data <- df |>
  group_by(user) |>
  arrange(user, timecreated) |>
  mutate(Time_gap = timecreated - (lag(timecreated))) |>
  mutate(new_session = is.na(Time_gap) | Time_gap > 900) |>
  mutate(session_nr = cumsum(new_session)) |>
  group_by(session_nr) |>
  mutate(session_id = paste0(user, \"_\", \"Session_\", session_nr)) |>
  ungroup()")
