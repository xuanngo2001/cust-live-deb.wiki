pandoc_yaml_file="pandoc.yaml"

# User manual
    INPUT_MD=001-User-manual
    OUTPUT_NAME=user-manual

    pandoc -f markdown -t html -o ${OUTPUT_NAME}.html ${INPUT_MD}.md --metadata-file metadata.yaml --toc --number-sections -H buttondown.css --section-divs
    echo "Manual saved to ${OUTPUT_NAME}.html."

# DEV manual
    INPUT_MD=100-Developer-manual
    OUTPUT_NAME=dev-manual

    pandoc -f markdown -t html -o ${OUTPUT_NAME}.html ${INPUT_MD}.md --metadata-file metadata.yaml --toc --number-sections -H buttondown.css --section-divs

    echo "Manual saved to ${OUTPUT_NAME}.html."
