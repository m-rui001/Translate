expectedImprovement <- function(mean, sd, min) {
  EITermOne = (min - mean) * pnorm((min - mean) / sd)
  EITermTwo = sd * (1 / sqrt(2 * pi)) *
    exp(-(1 / 2) * ((min - mean)^2 / (sd^2)))
  -log10(EITermOne + EITermTwo + (.Machine$double.xmin))
}
