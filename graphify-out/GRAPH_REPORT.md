# Graph Report - markitdown  (2026-12-31)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1051 nodes · 2329 edges · 75 communities (34 shown, 41 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 188 edges (avg confidence: 0.91)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `9dc0d657`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Community 0
- Community 1
- Community 2
- Community 3
- Community 4
- Community 5
- Community 6
- Community 7
- Community 8
- Community 9
- Community 10
- Community 11
- Community 12
- Community 13
- Community 14
- Community 15
- Community 16
- Community 17
- Community 18
- Community 19
- Community 20
- Community 21
- Community 22
- Community 23
- Community 24
- Community 25
- Community 26
- Community 27
- Community 28
- Community 29
- Community 30
- Community 31
- Community 32
- Community 33
- Community 34
- Community 35
- Community 36
- Community 37
- Community 38
- Community 39
- Community 40
- Community 41
- Community 42
- Community 43
- Community 45
- Community 47
- Community 48
- Community 50
- Community 51
- Community 52
- Community 53
- Community 55
- Community 56
- Community 59
- Community 60
- Community 63
- Community 64
- Community 65
- Community 66

## God Nodes (most connected - your core abstractions)
1. `StreamInfo` - 143 edges
2. `DocumentConverterResult` - 80 edges
3. `DocumentConverter` - 50 edges
4. `MissingDependencyException` - 40 edges
5. `oMath2Latex` - 29 edges
6. `MarkItDown` - 26 edges
7. `HtmlConverter` - 26 edges
8. `LLMVisionOCRService` - 23 edges
9. `_make_converter()` - 22 edges
10. `ContentUnderstandingFileType` - 21 edges

## Surprising Connections (you probably didn't know these)
- `ConverterRegistration` --uses--> `DocumentConverter`  [INFERRED]
  packages/markitdown/src/markitdown/_markitdown.py → packages/markitdown/src/markitdown/_base_converter.py
- `MarkItDown` --uses--> `DocumentConverter`  [INFERRED]
  packages/markitdown/src/markitdown/_markitdown.py → packages/markitdown/src/markitdown/_base_converter.py
- `MarkItDown` --uses--> `DocumentConverterResult`  [INFERRED]
  packages/markitdown/src/markitdown/_markitdown.py → packages/markitdown/src/markitdown/_base_converter.py
- `MarkItDown` --uses--> `FailedConversionAttempt`  [INFERRED]
  packages/markitdown/src/markitdown/_markitdown.py → packages/markitdown/src/markitdown/_exceptions.py
- `MarkItDown` --uses--> `FileConversionException`  [INFERRED]
  packages/markitdown/src/markitdown/_markitdown.py → packages/markitdown/src/markitdown/_exceptions.py

## Import Cycles
- None detected.

## Communities (75 total, 41 thin omitted)

### Community 0 - "Community 0"
Cohesion: 0.06
Nodes (20): exiftool_metadata(), _parse_version(), test_invalid_flag(), test_version(), shared_tmp_dir(), test_convert_url(), test_input_from_stdin_without_hints(), test_output_to_file() (+12 more)

### Community 1 - "Community 1"
Cohesion: 0.08
Nodes (7): _exit_with_error(), _handle_output(), main(), ConverterRegistration, _load_plugins(), MarkItDown, TestRegistrationPriority

### Community 3 - "Community 3"
Cohesion: 0.08
Nodes (6): _generate_table_pdf(), _make_form_page(), _make_plain_page(), _mock_pdfplumber_open(), TestPdfMemoryBenchmark, TestPdfMemoryOptimization

### Community 4 - "Community 4"
Cohesion: 0.12
Nodes (15): DocxConverterWithOCR, _convert(), MockOCRService, svc(), test_docx_complex_layout(), test_docx_image_end(), test_docx_image_middle(), test_docx_image_start() (+7 more)

### Community 5 - "Community 5"
Cohesion: 0.10
Nodes (7): PptxConverter, get_shape_content(), _FakePart, _FakeSvgPlaceholderShape, _first_picture_shape(), test_get_image_info_resolves_svg_blip_without_fallback(), test_is_picture_true_for_svg_placeholder()

### Community 6 - "Community 6"
Cohesion: 0.10
Nodes (10): AnalyzeDocumentRequest, AnalyzeResult, AzureKeyCredential, DefaultAzureCredential, DocumentAnalysisFeature, DocumentIntelligenceClient, DocumentIntelligenceFileType, _get_file_extensions() (+2 more)

### Community 7 - "Community 7"
Cohesion: 0.10
Nodes (3): LLMVisionOCRService, PdfConverterWithOCR, register_converters()

### Community 8 - "Community 8"
Cohesion: 0.21
Nodes (3): DocumentConverter, PlainTextConverter, YouTubeConverter

### Community 9 - "Community 9"
Cohesion: 0.14
Nodes (5): ZipConverter, FailedConversionAttempt, FileConversionException, MarkItDownException, UnsupportedFormatException

### Community 10 - "Community 10"
Cohesion: 0.10
Nodes (4): check_plugins_enabled(), convert_to_markdown(), create_starlette_app(), main()

### Community 13 - "Community 13"
Cohesion: 0.14
Nodes (6): _extract_form_content_from_words(), _extract_tables_from_words(), _merge_partial_numbering_lines(), PdfConverter, transcribe_audio(), MissingDependencyException

### Community 14 - "Community 14"
Cohesion: 0.13
Nodes (4): register_converters(), RtfConverter, test_converter(), test_markitdown()

### Community 17 - "Community 17"
Cohesion: 0.16
Nodes (5): CsvConverter, DocxConverter, HtmlConverter, OutlookMsgConverter, XlsxConverter

### Community 20 - "Community 20"
Cohesion: 0.16
Nodes (8): AzureKeyCredential, _canonical_mime_type(), _clean_mime_type(), _content_type_for(), ContentUnderstandingClient, DefaultAzureCredential, TokenCredential, UserAgentPolicy

### Community 21 - "Community 21"
Cohesion: 0.16
Nodes (9): test_docx_comments(), test_docx_equations(), test_markitdown_exiftool(), test_markitdown_llm(), test_markitdown_llm_parameters(), test_markitdown_remote(), test_speech_transcription(), test_stream_info_operations() (+1 more)

### Community 22 - "Community 22"
Cohesion: 0.29
Nodes (14): _convert(), MockOCRService, svc(), test_pdf_complex_layout(), test_pdf_image_end(), test_pdf_image_middle(), test_pdf_image_start(), test_pdf_multipage() (+6 more)

### Community 23 - "Community 23"
Cohesion: 0.19
Nodes (3): BingSerpConverter, _CustomMarkdownify, WikipediaConverter

### Community 25 - "Community 25"
Cohesion: 0.17
Nodes (3): DocumentConverterResult, DocumentIntelligenceConverter, IpynbConverter

### Community 27 - "Community 27"
Cohesion: 0.20
Nodes (5): _convert_omath_to_latex(), _get_omath_tag_replacement(), pre_process_docx(), _pre_process_math(), _replace_equations()

### Community 28 - "Community 28"
Cohesion: 0.21
Nodes (3): _make_converter(), TestAcceptsExtension, TestAcceptsMime

### Community 29 - "Community 29"
Cohesion: 0.16
Nodes (5): test_pdf_scanned_fallback_format(), test_doc_rlink(), test_exceptions(), validate_markdown_table(), validate_table_structure()

### Community 30 - "Community 30"
Cohesion: 0.23
Nodes (3): PptxConverterWithOCR, get_shape_content(), test_pptx_no_ocr_service_no_tags()

### Community 31 - "Community 31"
Cohesion: 0.27
Nodes (8): _convert(), MockOCRService, svc(), test_xlsx_complex_layout(), test_xlsx_image_end(), test_xlsx_image_middle(), test_xlsx_image_start(), test_xlsx_multiple_images()

### Community 33 - "Community 33"
Cohesion: 0.19
Nodes (3): _detect_file_type(), _detect_file_type_from_mime(), TestDetectFileType

### Community 35 - "Community 35"
Cohesion: 0.31
Nodes (8): _convert(), MockOCRService, svc(), test_pptx_complex_layout(), test_pptx_image_end(), test_pptx_image_middle(), test_pptx_image_start(), test_pptx_multiple_images()

### Community 36 - "Community 36"
Cohesion: 0.18
Nodes (4): escape_latex(), get_char(), load(), load_string()

### Community 37 - "Community 37"
Cohesion: 0.17
Nodes (11): jobs, pre-commit, name, on, runs-on, steps, name, run (+3 more)

### Community 38 - "Community 38"
Cohesion: 0.17
Nodes (11): jobs, tests, name, on, name, run, uses, with (+3 more)

### Community 42 - "Community 42"
Cohesion: 0.22
Nodes (3): ContentUnderstandingConverter, _is_analyzer_compatible(), to_llm_input()

### Community 45 - "Community 45"
Cohesion: 0.29
Nodes (6): _make_converter(), test_docintel_accepts_html_extension(), test_docintel_accepts_html_mimetype(), test_deeply_nested_html_fallback(), test_input_as_strings(), test_pptx_chart_multi_series_conversion()

### Community 47 - "Community 47"
Cohesion: 0.22
Nodes (8): default-days, interval, updates, cooldown, directory, package-ecosystem, schedule, version

### Community 53 - "Community 53"
Cohesion: 0.29
Nodes (4): file_uri_to_path(), parse_data_uri(), test_data_uris(), test_file_uris()

### Community 60 - "Community 60"
Cohesion: 0.33
Nodes (5): id, repos, hooks, repo, rev

### Community 65 - "Community 65"
Cohesion: 0.50
Nodes (4): markitdown, markitdown-mcp, markitdown-ocr, markitdown-sample-plugin

## Knowledge Gaps
- **3 isolated node(s):** `markitdown-mcp`, `markitdown-ocr`, `markitdown-sample-plugin`
  These have ≤1 connection - possible missing edges. (Counts symbols only; 384 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **41 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `StreamInfo` connect `Community 32` to `Community 1`, `Community 2`, `Community 3`, `Community 5`, `Community 6`, `Community 8`, `Community 9`, `Community 12`, `Community 13`, `Community 17`, `Community 20`, `Community 23`, `Community 25`, `Community 28`, `Community 33`, `Community 42`, `Community 43`, `Community 44`, `Community 45`, `Community 48`, `Community 51`, `Community 52`, `Community 54`, `Community 56`, `Community 57`, `Community 61`, `Community 62`?**
  _High betweenness centrality (0.239) - this node is a cross-community bridge._
- **Are the 39 inferred relationships involving `StreamInfo` (e.g. with `DocumentConverter` and `AudioConverter`) actually correct?**
  _`StreamInfo` has 39 INFERRED edges - model-reasoned connections that need verification._
- **What connects `markitdown-mcp`, `markitdown-ocr`, `markitdown-sample-plugin` to the rest of the system?**
  _3 weakly-connected nodes found - possible missing edges._
- **Should `Community 0` be split into smaller, more focused modules?**
  _Cohesion score 0.06184012066365008 - nodes in this community are weakly interconnected._
- **Why does `oMath2Latex` connect `Community 11` to `Community 27`, `Community 36`, `Community 41`, `Community 49`?**
  _High betweenness centrality (0.080) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `DocumentConverterResult` (e.g. with `AudioConverter` and `BingSerpConverter`) actually correct?**
  _`DocumentConverterResult` has 21 INFERRED edges - model-reasoned connections that need verification._
- **Should `Community 1` be split into smaller, more focused modules?**
  _Cohesion score 0.07770582793709528 - nodes in this community are weakly interconnected._