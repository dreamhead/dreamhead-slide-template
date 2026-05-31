MODULES_DIR := modules
OUTPUT_DIR  := output

# Resolves MOD number to directory: MOD=01 → modules/01-example
resolve-mod = $$(ls -d $(MODULES_DIR)/$(MOD)-* | head -1)

# Build all formats for all modules
build: html pdf pptx

# Build slides to HTML: make html MOD=01 (all modules if MOD omitted)
html:
ifdef MOD
	@mod=$(resolve-mod); \
	module=$$(basename $$mod); \
	echo "Building $$module (HTML)..."; \
	mkdir -p $(OUTPUT_DIR)/$$module; \
	for slide in $$(ls $$mod/slides/*.md 2>/dev/null); do \
		name=$$(basename $$slide .md); \
		marp $$slide -o $(OUTPUT_DIR)/$$module/$$name.html; \
	done; \
	if [ -d $$mod/slides/images ]; then \
		cp -r $$mod/slides/images $(OUTPUT_DIR)/$$module/; \
	fi
else
	@for mod in $$(ls -d $(MODULES_DIR)/*/); do \
		module=$$(basename $$mod); \
		echo "Building $$module (HTML)..."; \
		mkdir -p $(OUTPUT_DIR)/$$module; \
		for slide in $$(ls $$mod/slides/*.md 2>/dev/null); do \
			name=$$(basename $$slide .md); \
			marp $$slide -o $(OUTPUT_DIR)/$$module/$$name.html; \
		done; \
		if [ -d $$mod/slides/images ]; then \
			cp -r $$mod/slides/images $(OUTPUT_DIR)/$$module/; \
		fi; \
	done
endif

# Build slides to PDF: make pdf MOD=01 (all modules if MOD omitted)
pdf:
ifdef MOD
	@mod=$(resolve-mod); \
	module=$$(basename $$mod); \
	echo "Building $$module (PDF)..."; \
	mkdir -p $(OUTPUT_DIR)/$$module; \
	for slide in $$(ls $$mod/slides/*.md 2>/dev/null); do \
		name=$$(basename $$slide .md); \
		marp $$slide -o $(OUTPUT_DIR)/$$module/$$name.pdf; \
	done
else
	@for mod in $$(ls -d $(MODULES_DIR)/*/); do \
		module=$$(basename $$mod); \
		echo "Building $$module (PDF)..."; \
		mkdir -p $(OUTPUT_DIR)/$$module; \
		for slide in $$(ls $$mod/slides/*.md 2>/dev/null); do \
			name=$$(basename $$slide .md); \
			marp $$slide -o $(OUTPUT_DIR)/$$module/$$name.pdf; \
		done; \
	done
endif

# Build slides to PPTX: make pptx MOD=01 (all modules if MOD omitted)
pptx:
ifdef MOD
	@mod=$(resolve-mod); \
	module=$$(basename $$mod); \
	echo "Building $$module (PPTX)..."; \
	mkdir -p $(OUTPUT_DIR)/$$module; \
	for slide in $$(ls $$mod/slides/*.md 2>/dev/null); do \
		name=$$(basename $$slide .md); \
		marp $$slide --pptx -o $(OUTPUT_DIR)/$$module/$$name.pptx; \
	done
else
	@for mod in $$(ls -d $(MODULES_DIR)/*/); do \
		module=$$(basename $$mod); \
		echo "Building $$module (PPTX)..."; \
		mkdir -p $(OUTPUT_DIR)/$$module; \
		for slide in $$(ls $$mod/slides/*.md 2>/dev/null); do \
			name=$$(basename $$slide .md); \
			marp $$slide --pptx -o $(OUTPUT_DIR)/$$module/$$name.pptx; \
		done; \
	done
endif

# Build slides to editable PPTX: make pptx-editable MOD=01
pptx-editable:
ifdef MOD
	@mod=$(resolve-mod); \
	module=$$(basename $$mod); \
	echo "Building $$module (editable PPTX)..."; \
	mkdir -p $(OUTPUT_DIR)/$$module; \
	for slide in $$(ls $$mod/slides/*.md 2>/dev/null); do \
		name=$$(basename $$slide .md); \
		marp $$slide --pptx --pptx-editable -o $(OUTPUT_DIR)/$$module/$$name.pptx; \
	done
else
	@for mod in $$(ls -d $(MODULES_DIR)/*/); do \
		module=$$(basename $$mod); \
		echo "Building $$module (editable PPTX)..."; \
		mkdir -p $(OUTPUT_DIR)/$$module; \
		for slide in $$(ls $$mod/slides/*.md 2>/dev/null); do \
			name=$$(basename $$slide .md); \
			marp $$slide --pptx --pptx-editable -o $(OUTPUT_DIR)/$$module/$$name.pptx; \
		done; \
	done
endif

# Watch a single module for live preview: make watch MOD=01
watch:
	@mod=$(resolve-mod); \
	echo "Watching $$mod..."; \
	marp $$mod/slides/ --watch --server

clean:
	rm -rf $(OUTPUT_DIR)

.PHONY: build html pdf pptx pptx-editable watch clean
