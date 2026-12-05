pkgname <- "PlayerPredictorMLB"
source(file.path(R.home("share"), "R", "examples-header.R"))
options(warn = 1)
options(pager = "console")
library('PlayerPredictorMLB')

base::assign(".oldSearch", base::search(), pos = 'CheckExEnv')
base::assign(".old_wd", base::getwd(), pos = 'CheckExEnv')
cleanEx()
nameEx("WAR_dollar_value_calculator")
### * WAR_dollar_value_calculator

flush(stderr()); flush(stdout())

### Name: WAR_dollar_value_calculator
### Title: Calculate WAR Dollar Value
### Aliases: WAR_dollar_value_calculator

### ** Examples

WAR_dollar_value_calculator(war = 7, seasons = 3)
WAR_dollar_value_calculator(war = 3.7, seasons = 1)
WAR_dollar_value_calculator(war = 0.7, seasons = 1)




cleanEx()
nameEx("predict_avg")
### * predict_avg

flush(stderr()); flush(stdout())

### Name: predict_avg
### Title: Predict Batting Average
### Aliases: predict_avg

### ** Examples

predict_avg(
  age = 27,
  xba = 0.261,
  xslg = 0.358,
  xwoba = 0.319,
  bb_pct = 9.7,
  k_pct = 16.1,
  iso = 0.125,
  wrc_plus = 111,
  hr_fb = 11.1,
  barrel_pct = 3.7,
  hardhit_pct = 27.1
)




cleanEx()
nameEx("predict_era")
### * predict_era

flush(stderr()); flush(stdout())

### Name: predict_era
### Title: Predict Earned Run Average
### Aliases: predict_era

### ** Examples

starter_example <-predict_era(
  age = 25,
  babip = 0.251,
  hr_fb = 9.1,
  xera = 2.85,
  xfip = 2.86,
  ip = 193.2,
  lob_pct = 81.7,
  k_pct = 31.4,
  bb_pct = 6.4,
  barrel_pct = 7.3,
  hardhit_pct = 38.1,
  is_starter = 1,
  is_reliever = 0
)
starter_example

reliever_example <-predict_era(
  age = 26,
  babip = 0.279,
  hr_fb = 13,
  xera = 2.52,
  xfip = 2.36,
  ip = 68.2,
  lob_pct = 77,
  k_pct = 37.8,
  bb_pct = 9.8,
  barrel_pct = 6.2,
  hardhit_pct = 42.5,
  is_starter = 0,
  is_reliever = 1
)
reliever_example

swingman_example <-predict_era(
  age = 27,
  babip = 0.272,
  hr_fb = 15.2,
  xera = 3.55,
  xfip = 4.09,
  ip = 132.2,
  lob_pct = 73.3,
  k_pct = 28.7,
  bb_pct = 6.5,
  barrel_pct = 9.9,
  hardhit_pct = 36.9,
  is_starter = 1,
  is_reliever = 1
)
swingman_example



cleanEx()
nameEx("predict_slg")
### * predict_slg

flush(stderr()); flush(stdout())

### Name: predict_slg
### Title: Predict Slugging Percentage
### Aliases: predict_slg

### ** Examples

predict_slg(
  age = 27,
  xba = 0.267,
  xslg = 0.511,
  xwoba = 0.378,
  bb_pct = 12.7,
  k_pct = 24.3,
  iso = 0.271,
  wrc_plus = 149,
  hr_fb = 24.4,
  barrel_pct = 14.3,
  hardhit_pct = 48.6
)




cleanEx()
nameEx("predict_woba")
### * predict_woba

flush(stderr()); flush(stdout())

### Name: predict_woba
### Title: Predict Weighted On-Base Average
### Aliases: predict_woba

### ** Examples

predict_woba(
  age = 27,
  xba = 0.280,
  xslg = 0.400,
  xwoba = 0.331,
  bb_pct = 9.2,
  k_pct = 13.3,
  iso = 0.096,
  wrc_plus = 95,
  hr_fb = 5.7,
  barrel_pct = 6.9,
  hardhit_pct = 44.3
)




cleanEx()
nameEx("similar_batters")
### * similar_batters

flush(stderr()); flush(stdout())

### Name: similar_batters
### Title: Find Similar Batter Seasons
### Aliases: similar_batters

### ** Examples

batting_results <- similar_batters(
  bb_pct = 11,
  k_pct = 27,
  hr_fb = 24,
  barrel_pct = 14,
  hardhit_pct = 50,
  xba = 0.265,
  xslg = 0.500,
  xwoba = 0.378,
  n = 10
)




cleanEx()
nameEx("similar_pitchers")
### * similar_pitchers

flush(stderr()); flush(stdout())

### Name: similar_pitchers
### Title: Find Similar Pitcher Seasons
### Aliases: similar_pitchers

### ** Examples


## Traditional Starter Example
starter_results <- similar_pitchers(
  lob_pct = 81,
  gb_pct = 43,
  hr_fb = 9,
  k_pct = 30,
  bb_pct = 6,
  barrel_pct = 7,
  hardhit_pct = 38,
  is_starter = 1,
  is_reliever = 0,
  n = 10
)

## Traditional Reliever Example
reliever_results <- similar_pitchers(
  lob_pct = 77,
  gb_pct = 52,
  hr_fb = 13,
  k_pct = 38,
  bb_pct = 9,
  barrel_pct = 6,
  hardhit_pct = 42,
  is_starter = 0,
  is_reliever = 1,
  n = 10
)

## Swingman Example
swingman_results <- similar_pitchers(
  lob_pct = 72,
  gb_pct = 35,
  hr_fb = 7,
  k_pct = 20,
  bb_pct = 3,
  barrel_pct = 5,
  hardhit_pct = 30,
  is_starter = 1,
  is_reliever = 1,
  n = 10
)




### * <FOOTER>
###
cleanEx()
options(digits = 7L)
base::cat("Time elapsed: ", proc.time() - base::get("ptime", pos = 'CheckExEnv'),"\n")
grDevices::dev.off()
###
### Local variables: ***
### mode: outline-minor ***
### outline-regexp: "\\(> \\)?### [*]+" ***
### End: ***
quit('no')
