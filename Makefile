.PHONY: report

report:
	Rscript -e "rmarkdown::render('Final Project Report.Rmd', output_file='final_report.html', output_dir='output')"
	
.PHONY: install

install:
	Rscript -e "renv::restore(prompt = FALSE)"

.PHONY: docker-report

docker-report:
	mkdir -p report
	docker run --rm -v "$$(pwd)/report:/project/report" kashvisarup/provider-relief-report:latest