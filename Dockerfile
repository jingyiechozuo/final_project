FROM rstudio/plumber

RUN apt-get update -qq && apt-get install -y libssl-dev libcurl4-gnutls-dev libpng-dev libpng-dev pandoc

RUN R -e "install.packages(c('tidymodels', 'readr', 'plumber'))"

COPY API.R API.R
COPY skill_means.rds skill_means.rds
COPY final_model.rds final_model.rds

EXPOSE 8000

ENTRYPOINT ["R", "-e", \
"pr <- plumber::plumb('API.R'); pr$run(host='0.0.0.0', port=8000)"]