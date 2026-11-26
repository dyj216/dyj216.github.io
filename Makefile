SRC   := Zsolt_Endreffy_en_cv.md
OUT   := dist
TITLE := Zsolt Endreffy – CV

.PHONY: all clean serve

all: $(OUT)/index.html $(OUT)/cv.css $(OUT)/contact.js

$(OUT):
	mkdir -p $(OUT)

$(OUT)/index.html: $(SRC) template.html | $(OUT)
	pandoc $(SRC) -f markdown -t html5 -s \
		--template template.html --section-divs \
		--metadata pagetitle="$(TITLE)" \
		-o $@

$(OUT)/%: % | $(OUT)
	cp $< $@

serve: all
	python3 -m http.server -d $(OUT) 8000

clean:
	rm -rf $(OUT)
