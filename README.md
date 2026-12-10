## Provider Relief Fund Analysis - Kashvi Sarup DATA 550 Final Project

## Project Overview
This project aims to analyze Provider Relief Fund High-Impact Payments that were distributed to hospitals and health systems during COVID-19. 
The project looks at the distribution of funding across recipients (organizations) and states using publicly available data from the Health Resources and Services Administration (HRSA), 

The report focuses on:
1. Summarizing payments to healthcare organizations.
2. Looking at payment distribution across states.
3. Identifying the top ten entities that received the largest High-Impact Payments. 

## Repository Structure

- data/provider_relief_funds.csv: Original dataset used for the analysis
- code/make_table.R: code for generating the table of the top 10 recipients
- code/make_figure.R: Code for generating the figure showing the top 10 states by total payments
- Final Project Report.Rmd: Main R Markdown report containing all elements
- Makefile: Instructions for generating the HTML report
- output/final_report.html: Final HTML report

## Generating Report

To generate the report:

1. Download or clone this repository.
2. Open the project directory in RStudio.
3. Ensure the required R packages are installed: 'dplyr', 'ggplot2', 'gtsummary', 'knitr', and 'rmarkdown'. 
4. Open the Terminal and run:
    make report
The report will be generated as 'output/final_report.html'.

## Tables and Figures

**Required Table:** 'code/make_table.R' contains the code needed to generate the table showing the top 10 recipients
**Required Figure:** 'code/make_figure.R' containts the code needed to generate the figure showing the top 10 states

## Data Source
Provider Relief Fund COVID-19 High Impact Payments dataset, published by HRSA and available through data.cdc.gov.

## Package Management with renv

The project uses 'renv' to keep a track of the R packages and versions needed to produce the report and analysis across different environments. 
After cloning the repository, run the following command in the Terminal: make install
This restores the package versions recorded in `renv.lock`. Once the packages are installed, generate the final report using make report

## Running the Project with Docker

The Docker image is available on Docker Hub:
https://hub.docker.com/r/kashvisarup/provider-relief-report

To build the image locally, run: docker build -t provider-relief-report .
To generate the report using the Docker image, run: make docker-report
This will run the container using the published Docker image and saves it to report/final_report.html.
