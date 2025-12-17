#Title: Day 1 of Class: Set-Up of Environment#
#Author: Tim Fegel#
#Descriptor: Just the basics of uploading packages and putting them into your library#

#variables cannto start with numbers, cannot have spaces
packageLoad <-
  function(x) {
    for (i in 1:length(x)) {
      if (!x[i] %in% installed.packages()) {
        install.packages(x[i])
      }
      library(x[i], character.only = TRUE)
    }
  }
packageLoad('tidyverse')

packages <- c('tidyverse',
              'palmerpenguins',
              'rmarkdown',
              'ggthemes',
              'RColorBrewer',
              'viridis',
              'ggdark',
              'plotly',
              'hydrogeo',
              'lterdatasampler',
              'rstatix',
              'ggpmisc',
              'scales',
              'lubridate',
              'kableExtra')

# use the packageLoad function we created on those packages
packageLoad(packages)
