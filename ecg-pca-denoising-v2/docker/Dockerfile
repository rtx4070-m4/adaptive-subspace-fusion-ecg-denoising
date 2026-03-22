
FROM r-base
RUN R -e "install.packages(c('shiny','ggplot2','plumber'), repos='http://cran.rstudio.com/')"
COPY . /app
WORKDIR /app
CMD ["Rscript","run_pipeline.R"]
