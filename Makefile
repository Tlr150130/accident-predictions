KAGGLE_COMPETITION := playground-series-s5e10
DATA_DIR := data
KAGGLE_CLI := kaggle
VENV := .venv/Scripts/activate

.PHONY: download clean help

help:
	@echo "Makefile targets:"
	@echo "  make download KAGGLE_DATASET=owner/dataset-name    # download & unzip dataset using kaggle CLI"
	@echo "  make clean                                        # remove downloaded data"

download:
	@sudo mkdir -p $(DATA_DIR)
# 	@if ! command -v $(KAGGLE_CLI) >/dev/null 2>&1; then \
# 		echo "kaggle CLI not found. Install with 'pip install kaggle' and place credentials in ~/.kaggle/kaggle.json"; exit 1; \
# 	fi
	@echo "Downloading dataset $(KAGGLE_COMPETITION) to $(DATA_DIR)..."
	$(VENV) $(KAGGLE_CLI) sudo competitions download -c $(KAGGLE_COMPETITION) -p $(DATA_DIR) --unzip

clean:
	@rm -rf $(DATA_DIR)
	@echo "Removed $(DATA_DIR)"
