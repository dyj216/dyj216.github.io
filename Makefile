CV    := Zsolt_Endreffy_en_cv.md
HOME  := index.md
OUT   := dist

PANDOC := pandoc -f markdown -t html5 -s --template template.html --section-divs

.PHONY: all clean serve

all: $(OUT)/index.html $(OUT)/cv/index.html $(OUT)/style.css $(OUT)/contact.js

$(OUT) $(OUT)/cv:
	mkdir -p $@

$(OUT)/index.html: $(HOME) template.html Makefile | $(OUT)
	$(PANDOC) $< -o $@ \
		-V root=. -V pageclass=home \
		--metadata pagetitle="Zsolt Endreffy" \
		--metadata description="Zsolt Endreffy – Platform Operations Engineer. Projects and CV."

$(OUT)/cv/index.html: $(CV) template.html Makefile | $(OUT)/cv
	$(PANDOC) $< -o $@ \
		-V root=.. -V pageclass=cv -V printhint=true \
		--metadata pagetitle="Zsolt Endreffy – CV" \
		--metadata description="CV of Zsolt Endreffy – Platform Operations Engineer"

$(OUT)/%: % | $(OUT)
	cp $< $@

serve: all
	python3 -m http.server -d $(OUT) 8000

clean:
	rm -rf $(OUT)
