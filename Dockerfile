FROM rocker/r-ubuntu

RUN apt-get update && apt-get install -y \
    pandoc \
    make \
    cmake \
    curl \
    libcurl4-openssl-dev \
    libnode-dev \
    libssl-dev \
    libuv1-dev \
    libxml2-dev

RUN mkdir /project
WORKDIR /project

COPY code code
COPY data data
COPY Makefile .
COPY ["Final Project Report.Rmd", "./"]

COPY .Rprofile .
COPY renv.lock .
RUN mkdir renv
COPY renv/activate.R renv/
COPY renv/settings.json renv/

RUN Rscript -e "renv::restore(prompt = FALSE)"

RUN mkdir -p output report

CMD make report && cp output/final_report.html report/