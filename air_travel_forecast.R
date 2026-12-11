# FRED RPM snapshot, January 2000 to August 2026, in thousands.
rpm_thousands <- c(
  48263245, 48580127, 59632014, 57636732, 59749900, 64046964, 66435577,
  65252958, 55470176, 57979416, 55302968, 54460418, 52049391, 48845243,
  60769073, 58479185, 59190930, 63729974, 67144380, 67664023, 38207236,
  43609263, 44598156, 47422033, 45699949, 43964813, 56037382, 51993221,
  54695480, 59031826, 61965515, 62332762, 48731119, 53268604, 49186629,
  55458015, 49830903, 45514803, 54994261, 50304173, 53070727, 58958204,
  64470622, 63540849, 51022359, 55549640, 52785625, 57280778, 52332277,
  51347537, 61923381, 60744714, 61384009, 67430529, 71593504, 69244299,
  56494925, 61743819, 58329543, 61424449, 57936503, 54233804, 68725711,
  63817097, 67072652, 71621917, 76041550, 72415556, 60791372, 62624694,
  60533679, 63220661, 59828980, 55491266, 69483900, 67122793, 68435521,
  73147256, 76711219, 73076758, 61249897, 65091487, 62637778, 65157505,
  61896193, 56914815, 71497177, 68813909, 70947617, 75914661, 79865223,
  78314560, 64781658, 68397379, 65333114, 66764862, 63504217, 60578995,
  73427185, 67956166, 71791924, 75301714, 78772769, 76359814, 60292068,
  64011438, 57684017, 62697156, 57424037, 52712775, 65147741, 64352894,
  65015083, 70562995, 76201891, 73607921, 60512481, 63325757, 58170882,
  62377082, 58655574, 52438942, 67304853, 64062751, 67970934, 73591283,
  78192819, 75714090, 64494149, 68199554, 62471217, 64946702, 60720980,
  54492725, 69104312, 66733086, 70797151, 75121815, 80361588, 76193082,
  65499304, 67300832, 62528875, 65500668, 61076689, 57448037, 70799480,
  67807033, 71155609, 76014162, 79640786, 77738861, 65230938, 66974008,
  63372211, 65923928, 62433674, 57526656, 72164048, 67827983, 72981718,
  77865105, 81268540, 79332043, 66575979, 69054445, 63029552, 70372528,
  64075229, 57888205, 73637965, 70715384, 75191291, 79468784, 83675271,
  81231837, 68392098, 71270226, 65178503, 71781111, 65975447, 59784666,
  75751609, 73090871, 78002935, 82695216, 88263768, 85234949, 72483190,
  76094668, 70030247, 74827186, 69265865, 64559135, 78684812, 75127770,
  80784690, 86518457, 90628483, 86136355, 75323792, 77274227, 72215277,
  76957615, 71433297, 64261254, 80838984, 79494360, 83542041, 89667877,
  94106754, 90444528, 74645832, 80629312, 75655182, 79629124, 73352756,
  68213441, 85599897, 82536712, 88019738, 94375329, 98883723, 94835592,
  79102243, 84374600, 79461417, 82764474, 76935981, 70762598, 90028517,
  86209795, 92550535, 97811522, 101794185, 98025331, 83345979, 87646447,
  80521747, 89959899, 81045830, 73892439, 42770844, 2908236, 8597006, 14904888,
  22062675, 23818082, 23073723, 27870756, 27957384, 30832402, 27800391,
  26323206, 42683735, 47644846, 57822304, 68542276, 78048249, 71745477,
  60555482, 66925246, 67951401, 71880335, 56461934, 58039691, 77898310,
  78810921, 83505662, 87633371, 92091492, 87932991, 80340630, 84128759,
  78902163, 82339322, 76670407, 71601173, 89581512, 88145675, 93560839,
  98688403, 103663185, 97888687, 87867782, 93097143, 86496249, 90668486,
  81030970, 78689870, 96770546, 92096423, 99370931, 105399318, 108410637,
  101891697, 89211873, 93747088, 86241811, 96535007, 83020018, 76340684,
  96511478, 93562863, 98997224, 105259313, 109835239, 103422634, 89319937,
  96268591, 86170252, 96161676, 83220828, 78642748, 99003685, 93986389,
  99440769, 104756296, 108583772, 99870075
)

# DATA
dates <- seq(as.Date("2000-01-01"), as.Date("2026-08-01"), by = "month")
stopifnot(length(rpm_thousands) == 320L, length(dates) == 320L,
          all(is.finite(rpm_thousands)), all(rpm_thousands > 0),
          rpm_thousands[1] == 48263245, tail(rpm_thousands, 1) == 99870075)
rpm <- data.frame(month = dates, billions = rpm_thousands / 1e6)
y <- ts(rpm$billions, start = c(2000, 1), frequency = 12)

# EXPLORATION
description <- c(n = length(y), min = min(y), q1 = quantile(y, .25, names = FALSE),
                 median = median(y), mean = mean(y),
                 q3 = quantile(y, .75, names = FALSE), max = max(y), sd = sd(y))
training_n <- which(dates == as.Date("2024-08-01"))
train <- ts(y[seq_len(training_n)], start = start(y), frequency = 12)
a <- decompose(train, type = "additive")
m <- decompose(train, type = "multiplicative")
add_error <- a$random
mult_error <- (m$random - 1) * m$trend * m$seasonal
stl_fit <- stl(train, s.window = "periodic", robust = TRUE)
components <- stl_fit$time.series
seasonal_strength <- 1 - var(components[, "remainder"]) /
                        var(components[, "remainder"] + components[, "seasonal"])
acf12 <- acf(diff(train), lag.max = 12, plot = FALSE)$acf[13]
decomp_rmse <- c(additive = sqrt(mean(add_error^2, na.rm = TRUE)),
                 multiplicative = sqrt(mean(mult_error^2, na.rm = TRUE)))
annual_spread <- t(vapply(split(as.numeric(train), floor(time(train) + 1e-8)),
                          function(x) c(level = mean(x), swing = diff(range(x)),
                                        months = length(x)), numeric(3)))
regular <- rownames(annual_spread) < "2020" & annual_spread[, "months"] == 12
scale_correlation <- cor(annual_spread[regular, "level"],
                         annual_spread[regular, "swing"])
print(round(description, 3))
print(rpm[c(which.min(y), which.max(y)), ])
print(round(c(acf12 = acf12, seasonal_strength = seasonal_strength,
              scale_correlation = scale_correlation, decomp_rmse), 3))
print(data.frame(month = month.abb, additive = round(a$figure, 3),
                 multiplicative = round(m$figure, 3)), row.names = FALSE)

# MODELS
as_monthly <- function(x) ts(as.numeric(x), start = c(2000, 1), frequency = 12)
rmse <- function(actual, prediction) sqrt(mean((actual - prediction)^2))
seasonal_naive <- function(x, h) rep(tail(as.numeric(x), 12), length.out = h)
drift <- function(x, h) {
  x <- as.numeric(x)
  tail(x, 1) + seq_len(h) * (tail(x, 1) - x[1]) / (length(x) - 1)
}
airline <- function(x, regressors = NULL) {
  fit <- arima(x, order = c(0, 1, 1),
               seasonal = list(order = c(0, 1, 1), period = 12),
               xreg = regressors, method = "ML")
  # predict.Arima evaluates the saved regressor argument in its caller.
  fit$call[["xreg"]] <- regressors
  fit
}
interventions <- function(month) {
  cbind(
    After_September_2001 = as.integer(month >= "2001-09-01" &
                                      month <= "2001-12-01"),
    COVID_disruption = as.integer(month >= "2020-03-01" & month <= "2022-02-01"),
    April_2020 = as.integer(month == "2020-04-01")
  )
}
month_at <- function(index) seq(dates[1], by = "month", length.out = max(index))[index]

predict_adjusted <- function(x, h) {
  n <- length(x)
  fitted <- airline(x, interventions(dates[seq_len(n)]))
  upcoming <- interventions(month_at(n + seq_len(h)))
  as.numeric(predict(fitted, n.ahead = h, newxreg = upcoming)$pred)
}

# Calibrate the blend using forecasts made before the holdout begins.
calibration_origins <- which(dates >= "2022-08-01" & dates <= "2023-08-01")
calibration <- do.call(rbind, lapply(calibration_origins, function(n) {
  x <- as_monthly(y[seq_len(n)])
  data.frame(actual = y[n + seq_len(12)],
             naive = seasonal_naive(x, 12), adjusted = predict_adjusted(x, 12))
}))
stopifnot(max(calibration_origins) + 12 == training_n)
difference <- with(calibration, adjusted - naive)
weight <- max(0, min(1, sum(difference * (calibration$actual - calibration$naive)) /
                           sum(difference^2)))
blend <- function(naive, adjusted) (1 - weight) * naive + weight * adjusted

forecast_methods <- function(x, h) {
  decomposition <- stl(x, s.window = "periodic", robust = TRUE)
  season <- decomposition$time.series[, "seasonal"]
  smooth <- HoltWinters(x, seasonal = "additive")
  naive <- seasonal_naive(x, h)
  adjusted <- predict_adjusted(x, h)
  data.frame(
    "Seasonal naive" = naive,
    "Random walk with drift" = drift(x, h),
    "STL plus drift" = drift(x - season, h) + seasonal_naive(season, h),
    "Holt-Winters" = as.numeric(predict(smooth, n.ahead = h)),
    "Seasonal ARIMA" = as.numeric(predict(airline(x), n.ahead = h)$pred),
    "Intervention SARIMA" = adjusted,
    "Proposed blend" = blend(naive, adjusted),
    check.names = FALSE
  )
}

# HOLDOUT AND FORECAST HORIZON
holdout <- seq.int(training_n + 1L, length(y))
test_predictions <- forecast_methods(train, length(holdout))
scores <- sort(vapply(test_predictions, function(f) rmse(y[holdout], f), numeric(1)))
stopifnot(all(is.finite(as.matrix(test_predictions))))
cat("Adjusted SARIMA weight:", round(weight, 4), "\n")
print(round(coef(airline(train, interventions(dates[seq_len(training_n)]))), 3))
print(round(scores, 3))

origins <- training_n + 0:12
horizon_errors <- vapply(origins, function(n) {
  x <- as_monthly(y[seq_len(n)])
  y[n + seq_len(12)] - blend(seasonal_naive(x, 12), predict_adjusted(x, 12))
}, numeric(12))
horizon_rmse <- sqrt(rowMeans(horizon_errors^2))
print(data.frame(horizon = 1:12, rmse = round(horizon_rmse, 3),
                 origins = length(origins)), row.names = FALSE)

# REFIT AND FORECAST THREE ANNUAL CYCLES
winner <- names(scores)[1]
future_predictions <- forecast_methods(y, 36)
future <- data.frame(month = month_at(length(y) + seq_len(36)),
                     selected = future_predictions[[winner]],
                     proposed = future_predictions[["Proposed blend"]])
stopifnot(nrow(future) == 36L, all(is.finite(as.matrix(future_predictions))))
cat("Selected model:", winner, "\n")
print(transform(future, selected = round(selected, 2), proposed = round(proposed, 2)),
      row.names = FALSE)

blue <- "#245377"
red <- "#A33D32"
par(mar = c(4, 4.3, 2.4, 0.8), las = 1)
plot(dates, y, type = "l", col = blue, lwd = 1.5, xlab = "Year",
     ylab = "Billion passenger miles", main = "Monthly demand, 2000 to 2026")
grid(col = "gray85")
lines(dates, y, col = blue, lwd = 1.5)

par(mar = c(4, 4.3, 2.4, 0.8), las = 1)
boxplot(split(a$x - a$trend, cycle(train)), names = month.abb, col = "gray90",
        main = "Monthly demand after removing the trend",
        xlab = "Calendar month", ylab = "Billion passenger miles")
abline(h = 0, col = red, lty = 2)

plot(stl_fit, main = "Robust STL decomposition of the training series")

par(mar = c(4, 4.3, 2.4, 0.8), las = 1)
plot(dates[holdout], y[holdout], type = "l", lwd = 2,
     ylim = range(y[holdout], test_predictions[[winner]],
                  test_predictions[["Proposed blend"]]),
     xlab = "Month", ylab = "Billion passenger miles", main = "Holdout forecasts")
lines(dates[holdout], test_predictions[[winner]], col = blue, lty = 2, lwd = 2)
if (winner != "Proposed blend") {
  lines(dates[holdout], test_predictions[["Proposed blend"]], col = red,
        lty = 3, lwd = 2)
}
legend("bottomright", legend = unique(c("Actual", winner, "Proposed blend")),
       col = c("black", blue, red), lty = 1:3, lwd = 2, bty = "n")

par(mar = c(4, 4.3, 2.4, 0.8), las = 1)
plot(seq_len(12), horizon_rmse, type = "b", pch = 19, col = blue,
     xaxt = "n", xlab = "Months ahead", ylab = "RMSE (billion passenger miles)",
     main = "Proposed blend accuracy by forecast horizon")
axis(1, at = 1:12)
grid(col = "gray85")

par(mar = c(4, 4.3, 2.4, 0.8), las = 1)
recent <- dates >= "2023-01-01"
plot(dates[recent], y[recent], type = "l", lwd = 2,
     xlim = range(dates[recent], future$month),
     ylim = range(y[recent], future$selected, future$proposed),
     xlab = "Year", ylab = "Billion passenger miles", main = "36-month forecast")
abline(v = tail(dates, 1), lty = 3, col = "gray45")
lines(c(tail(dates, 1), future$month), c(tail(y, 1), future$selected),
      col = blue, lty = 2, lwd = 2)
if (winner != "Proposed blend") {
  lines(c(tail(dates, 1), future$month), c(tail(y, 1), future$proposed),
        col = red, lty = 3, lwd = 2)
}
legend("bottomright", legend = unique(c("Actual", winner, "Proposed blend")),
       col = c("black", blue, red), lty = 1:3, lwd = 2, bty = "n")
