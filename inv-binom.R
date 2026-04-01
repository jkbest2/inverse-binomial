## This function evaluates the PMF at a single point
.dinvbinom <- function(n, k, prob, log = FALSE) {
  prob > 0 && prob <= 1 || stop("Must have 0 < prob <= 1")
  if (prob == 1) {
    ## Special-case where prob = 1 means that n == k must be true
    if (n == k) {
      mass <- 0
    } else {
      mass <- -Inf
    }
  } else if (n < k) {
    ## Must have at least as many trials (N) as successes (k)
    mass <- -Inf
  } else {
    mass <- lchoose(n, k) + (k + 1) * log(prob) + (n - k) * log(1 - prob)
  }

  if (!log)
    mass <- exp(mass)
  mass
}

## This function vectorizes the PMF over multiple values of n
dinvbinom <- function(n, k, prob, log = FALSE) {
  vapply(n, .dinvbinom, 1, k = k, prob = prob, log = log)
}

## Calculate the CDF at potentially multiple locations
pinvbinom <- function(n, k, prob, log = FALSE, lower.tail = TRUE) {
  dom <- k:max(n)
  p <- cumsum(dinvbinom(dom, k = k, prob = prob, log = FALSE))
  p <- p[match(n, dom)]
  if (!lower.tail)
    p <- 1 - p
  if (log)
    p <- log(p)
  p
}

## Use naive search to find the quantile
qinvbinom <- function(p, k, prob) {
  n <- k
  q <- dinvbinom(n, k, prob)
  while (q < p) {
    n <- n + 1
    q <- q + dinvbinom(n, k, prob)
  }
  n
}

## Generate random draws using quantiles
rinvbinom <- function(k, prob) {
  u <- runif(1)
  qinvbinom(u, k, prob)
}

mean_invbinom <- function(k, p) k / p + (1 - p) / p
var_invbinom <- function(k, p) (k + 1) * (1 - p) / p^2
sd_invbinom <- function(k, p) sqrt(var_invbinom(k, p))

### Example with *zero* successes and varying detection probability
library(tidyverse)

df <- tibble(
  pdet = seq(0.01, 1.0, 0.001),
  q025 = map_dbl(pdet, \(p) qinvbinom(0.025, 0, p)),
  q50 = map_dbl(pdet, \(p) qinvbinom(0.50, 0, p)),
  q975 = map_dbl(pdet, \(p) qinvbinom(0.975, 0, p)))

ggplot(df, aes(x = pdet, ymin = q025, y = q50, ymax = q975)) +
  geom_ribbon(alpha = 0.5) +
  geom_line() +
  scale_x_continuous(breaks = seq(0, 1, 0.05)) +
  labs(x = "Probabilitiy of success", y = "Number of trials",
       title = "95% interval for inverse binomial given 0 successes")
ggsave("~/inv-binom.png", height = 6, width = 8)

df |>
  filter(pdet >= 0.25) |>
ggplot(aes(x = pdet, ymin = q025, y = q50, ymax = q975)) +
  geom_ribbon(alpha = 0.5) +
  geom_line() +
  scale_x_continuous(breaks = seq(0, 1, 0.05)) +
  scale_y_continuous(breaks = seq(0, 500, 2), minor_breaks = seq(0, 500, 1)) +
  labs(x = "Probabilitiy of success", y = "Number of trials",
       title = "95% interval for inverse binomial given 0 successes")
ggsave("~/inv-binom-upper.png", height = 6, width = 8)
