# Graph Report - markitdown  (2027-01-01)

## Corpus Check
- 123 files · ~88,912 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 26 file(s) not represented in the graph (top: (none) 7, .pptx 7, .typed 3)

## Summary
- 1240 nodes · 2739 edges · 84 communities (42 shown, 42 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 308 edges (avg confidence: 0.9)
- Token cost: 853,895 input · 0 output

## Community Hubs (Navigation)
- CLI ve Modül Test Vektörleri
- Azure Doc Intelligence ve CU Dönüştürücüleri
- DocumentConverter Çekirdeği
- CU Yönlendirme Testleri
- PDF Bellek Optimizasyon Testleri
- Dönüştürme Sonucu ve Web Dönüştürücüleri
- MCP Sunucusu
- DOCX OCR Dönüştürücü ve Testleri
- OCR Test PDF'leri
- XLSX OCR Dönüştürücü ve Testleri
- CU Dosya Türü Kısıtlama Testleri
- Yerleşik Office ve HTML Dönüştürücüleri
- MarkItDown Ana Sınıfı
- PPTX SVG Görsel Testleri
- Katkı, Güvenlik ve Davranış Kuralları
- İstisnalar ve ZIP Dönüştürücü
- OMML-LaTeX Çevirici
- Eklenti Sistemi
- OCR Eklentisi Modülleri
- Çeşitli Modül Testleri
- Örnek Eklenti (RTF)
- StreamInfo ve Görsel/Metin Dönüştürücüleri
- markitdown-ocr Belgeleri
- PDF OCR Dönüştürücü
- PDF Tablo Yapı Tutarlılığı Testleri
- PDF Tablo Çıkarma Testleri
- CU Dönüştürücü Çekirdeği
- LLM Vision OCR Servisi
- PDF OCR Testleri
- Test PDF'leri: Rapor ve Fiş
- Ana README ve Kurulum
- CU Dosya Türü Algılama
- CU Analizör Modalite Çözümleme
- AutoGen Test Belgeleri
- DOCX Matematik Ön İşleme
- Ses Dönüştürücü ve Eksik Bağımlılık
- PDF Tam Çıktı Karşılaştırma Testleri
- PPTX OCR Dönüştürücü
- PPTX OCR Testleri
- PDF Dönüştürücü
- YouTube Dönüştürücü
- Komut Satırı Girişi (CLI)
- Pre-commit CI İş Akışı
- Test CI İş Akışı
- MasterFormat Numaralandırma Testleri
- Doc Intelligence HTML Testleri
- OMML Modülü ve Üçüncü Taraf Bildirimleri
- OMML Etiket İşleyicileri
- Test PDF'leri: Form ve Tahmin
- Dependabot Yapılandırması
- Ortak Test İçe Aktarmaları
- CU Dönüştürme ve Uyumluluk
- CU Modalite Belirleme
- Jupyter Notebook Dönüştürücü
- Outlook MSG Dönüştürücü
- CU Sahte Dönüştürme Testleri
- PDF Tablo Markdown Biçim Testleri
- CSV Dönüştürücü
- URI Yardımcıları
- OMML Karakter ve Kaçış İşleme
- OMML Özellik Yardımcıları
- Başarısız Dönüştürme Kaydı
- test.jpg: AutoGen Diyagramı
- test_llm.jpg: LLM Altyazı Testi
- PDF Tablo Doğrulama Yardımcıları
- Python API ve text_content
- CU Eksik Bağımlılık Testi
- Markdown Tablo Biçimlendirici
- RSS Dönüştürücü Sınıfı
- MasterFormat Test PDF'i

## God Nodes (most connected - your core abstractions)
1. `StreamInfo` - 144 edges
2. `DocumentConverterResult` - 81 edges
3. `DocumentConverter` - 52 edges
4. `MissingDependencyException` - 40 edges
5. `MarkItDown` - 38 edges
6. `oMath2Latex` - 29 edges
7. `LLMVisionOCRService` - 28 edges
8. `HtmlConverter` - 27 edges
9. `PptxConverter` - 23 edges
10. `ContentUnderstandingFileType` - 22 edges

## Surprising Connections (you probably didn't know these)
- `Command-line usage` --references--> `main()`  [INFERRED]
  README.md → packages/markitdown/src/markitdown/__main__.py
- `[docx] extra` --references--> `DocxConverter`  [INFERRED]
  README.md → packages/markitdown/src/markitdown/converters/_docx_converter.py
- `[outlook] extra` --references--> `OutlookMsgConverter`  [INFERRED]
  README.md → packages/markitdown/src/markitdown/converters/_outlook_msg_converter.py
- `[pdf] extra` --references--> `PdfConverter`  [INFERRED]
  README.md → packages/markitdown/src/markitdown/converters/_pdf_converter.py
- `[pptx] extra` --references--> `PptxConverter`  [INFERRED]
  README.md → packages/markitdown/src/markitdown/converters/_pptx_converter.py

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **MarkItDown plugin authoring contract** — packages_markitdown_sample_plugin_readme_plugin_interface, packages_markitdown_sample_plugin_readme_markitdown_plugin_entry_point_group, packages_markitdown_sample_plugin_src_markitdown_sample_plugin_plugin_rtfconverter, packages_markitdown_sample_plugin_src_markitdown_sample_plugin_plugin_register_converters, packages_markitdown_src_markitdown_base_converter_documentconverter, packages_markitdown_src_markitdown_markitdown_markitdown_register_converter, packages_markitdown_src_markitdown_markitdown_load_plugins [EXTRACTED 1.00]
- **OCR plugin registration and conversion flow** — packages_markitdown_sample_plugin_readme_markitdown_plugin_entry_point_group, packages_markitdown_ocr_src_markitdown_ocr_plugin_register_converters, packages_markitdown_ocr_src_markitdown_ocr_ocr_service_llmvisionocrservice, packages_markitdown_ocr_readme_priority_based_converter_replacement, packages_markitdown_ocr_src_markitdown_ocr_pdf_converter_with_ocr_pdfconverterwithocr, packages_markitdown_ocr_src_markitdown_ocr_docx_converter_with_ocr_docxconverterwithocr, packages_markitdown_ocr_src_markitdown_ocr_pptx_converter_with_ocr_pptxconverterwithocr, packages_markitdown_ocr_src_markitdown_ocr_xlsx_converter_with_ocr_xlsxconverterwithocr, packages_markitdown_ocr_readme_llm_vision_ocr, packages_markitdown_ocr_readme_image_ocr_block_format [EXTRACTED 1.00]
- **Process-privilege security guidance** — readme_security_considerations, readme_sanitize_your_inputs, readme_narrowest_conversion_api, packages_markitdown_mcp_readme_security_considerations, packages_markitdown_mcp_readme_localhost_binding_by_default [INFERRED 0.85]
- **PDF fixtures paired with golden expected-Markdown outputs** — packages_markitdown_tests_test_files_receipt_2024_txn_98765_retail_purchase_retail_receipt_pdf, packages_markitdown_tests_test_files_expected_outputs_receipt_2024_txn_98765_retail_purchase_expected_markdown, packages_markitdown_tests_test_files_repair_2022_inv_001_multipage_auto_repair_estimate_pdf, packages_markitdown_tests_test_files_expected_outputs_repair_2022_inv_001_multipage_expected_markdown, packages_markitdown_tests_test_files_sparse_2024_inv_1234_borderless_table_inventory_reconciliation_report_pdf, packages_markitdown_tests_test_files_expected_outputs_sparse_2024_inv_1234_borderless_table_expected_markdown, packages_markitdown_tests_test_files_movie_theater_booking_2024_booking_order_pdf, packages_markitdown_tests_test_files_expected_outputs_movie_theater_booking_2024_expected_markdown, packages_markitdown_tests_test_files_test_pdf_autogen_paper_introduction_page, packages_markitdown_tests_test_files_expected_outputs_test_expected_markdown [INFERRED 0.85]
- **Content present only as raster pixels (missing from the PDF text layer, recoverable only by OCR)** — packages_markitdown_tests_test_files_receipt_2024_txn_98765_retail_purchase_member_exclusive_promo_stamp_image, packages_markitdown_tests_test_files_sparse_2024_inv_1234_borderless_table_approved_for_processing_stamp_image, packages_markitdown_tests_test_files_sparse_2024_inv_1234_borderless_table_product_variance_bar_chart_image, packages_markitdown_tests_test_files_medrpt_2024_pat_3847_medical_report_scan_scanned_pdf_no_text_layer [INFERRED 0.85]
- **PDF layout variants covered by the table-extraction fixtures (borderless, bordered, form-style, multi-page, non-tabular)** — packages_markitdown_tests_test_files_sparse_2024_inv_1234_borderless_table_borderless_sparse_table, packages_markitdown_tests_test_files_sparse_2024_inv_1234_borderless_table_bordered_extended_inventory_review_table, packages_markitdown_tests_test_files_repair_2022_inv_001_multipage_multipage_repeated_form_layout, packages_markitdown_tests_test_files_movie_theater_booking_2024_form_style_key_value_layout, packages_markitdown_tests_test_files_movie_theater_booking_2024_small_borderless_tables, packages_markitdown_tests_test_files_receipt_2024_txn_98765_retail_purchase_monospaced_single_column_layout [INFERRED 0.75]
- **Image-only scanned PDF fixtures (full-page raster, no text layer)** — packages_markitdown_ocr_tests_ocr_test_data_pdf_scanned_invoice, packages_markitdown_ocr_tests_ocr_test_data_pdf_scanned_meeting_minutes, packages_markitdown_ocr_tests_ocr_test_data_pdf_scanned_minimal, packages_markitdown_ocr_tests_ocr_test_data_pdf_scanned_report, packages_markitdown_ocr_tests_ocr_test_data_pdf_scanned_sales_report [EXTRACTED 1.00]
- **Image position coverage: image at start, middle and end of a page, and all three across a multi-page PDF** — packages_markitdown_ocr_tests_ocr_test_data_pdf_image_start, packages_markitdown_ocr_tests_ocr_test_data_pdf_image_middle, packages_markitdown_ocr_tests_ocr_test_data_pdf_image_end, packages_markitdown_ocr_tests_ocr_test_data_pdf_multipage [INFERRED 0.85]
- **Text-layer PDFs with embedded text-bearing images (hybrid selectable text plus image-only text)** — packages_markitdown_ocr_tests_ocr_test_data_pdf_complex_layout, packages_markitdown_ocr_tests_ocr_test_data_pdf_image_start, packages_markitdown_ocr_tests_ocr_test_data_pdf_image_middle, packages_markitdown_ocr_tests_ocr_test_data_pdf_image_end, packages_markitdown_ocr_tests_ocr_test_data_pdf_multipage, packages_markitdown_ocr_tests_ocr_test_data_pdf_multiple_images [INFERRED 0.95]
- **Components a correct LLM description of test_llm.jpg must contain** — packages_markitdown_tests_test_files_test_llm_marker_string_5bda1dd6, packages_markitdown_tests_test_files_test_llm_red_circle, packages_markitdown_tests_test_files_test_llm_blue_square, packages_markitdown_tests_test_files_test_llm_embedded_captioning_prompt [INFERRED 0.85]

## Communities (84 total, 42 thin omitted)

### Community 0 - "CLI ve Modül Test Vektörleri"
Cohesion: 0.06
Nodes (20): exiftool_metadata(), _parse_version(), test_invalid_flag(), test_version(), shared_tmp_dir(), test_convert_url(), test_input_from_stdin_without_hints(), test_output_to_file() (+12 more)

### Community 1 - "Azure Doc Intelligence ve CU Dönüştürücüleri"
Cohesion: 0.07
Nodes (20): ContentUnderstandingConverter, AnalyzeDocumentRequest, AnalyzeResult, AzureKeyCredential, DefaultAzureCredential, DocumentAnalysisFeature, DocumentIntelligenceClient, DocumentIntelligenceConverter (+12 more)

### Community 2 - "DocumentConverter Çekirdeği"
Cohesion: 0.15
Nodes (3): DocumentConverter, llm_caption(), _CustomMarkdownify

### Community 3 - "CU Yönlendirme Testleri"
Cohesion: 0.08
Nodes (4): _make_converter(), TestAcceptsExtension, TestAcceptsMime, TestSmartRouting

### Community 4 - "PDF Bellek Optimizasyon Testleri"
Cohesion: 0.08
Nodes (6): _generate_table_pdf(), _make_form_page(), _make_plain_page(), _mock_pdfplumber_open(), TestPdfMemoryBenchmark, TestPdfMemoryOptimization

### Community 5 - "Dönüştürme Sonucu ve Web Dönüştürücüleri"
Cohesion: 0.09
Nodes (3): DocumentConverterResult, BingSerpConverter, WikipediaConverter

### Community 6 - "MCP Sunucusu"
Cohesion: 0.09
Nodes (15): Claude Desktop integration, MCP Inspector, Model Context Protocol (MCP), Running in Docker, SSE transport, STDIO transport, Streamable HTTP transport, Supported URI schemes (http, https, file, data) (+7 more)

### Community 7 - "DOCX OCR Dönüştürücü ve Testleri"
Cohesion: 0.12
Nodes (15): DocxConverterWithOCR, _convert(), MockOCRService, svc(), test_docx_complex_layout(), test_docx_image_end(), test_docx_image_middle(), test_docx_image_start() (+7 more)

### Community 8 - "OCR Test PDF'leri"
Cohesion: 0.09
Nodes (31): pdf_complex_layout.pdf: Complex Layout Document (text table overlapped by image), Text-layer table Item / Quantity (row 'Widget A 5' hidden under the image), ReportLab PDF Library (Creator/Producer of the text-layer PDF fixtures), Embedded image: yellow banner 'WARNING: Handle with care', pdf_image_end.pdf: body text followed by image at end of page, Embedded image at end: 'END: Contact: support@example.com', Image-at-end layout (image follows all body text), pdf_image_middle.pdf: image between Section 1 and Section 2 (+23 more)

### Community 9 - "XLSX OCR Dönüştürücü ve Testleri"
Cohesion: 0.13
Nodes (10): XlsxConverterWithOCR, _convert(), MockOCRService, svc(), test_xlsx_complex_layout(), test_xlsx_image_end(), test_xlsx_image_middle(), test_xlsx_image_start() (+2 more)

### Community 10 - "CU Dosya Türü Kısıtlama Testleri"
Cohesion: 0.09
Nodes (5): ContentUnderstandingFileType, _detect_file_type_from_mime(), TestAcceptsFileTypeRestriction, TestCLIArgs, cu_file_types restriction

### Community 11 - "Yerleşik Office ve HTML Dönüştürücüleri"
Cohesion: 0.13
Nodes (7): DocxConverter, EpubConverter, HtmlConverter, PptxConverter, XlsConverter, XlsxConverter, Built-in converters (supported formats)

### Community 13 - "PPTX SVG Görsel Testleri"
Cohesion: 0.10
Nodes (6): get_shape_content(), _FakePart, _FakeSvgPlaceholderShape, _first_picture_shape(), test_get_image_info_resolves_svg_blip_without_fallback(), test_is_picture_true_for_svg_placeholder()

### Community 14 - "Katkı, Güvenlik ve Davranış Kuralları"
Cohesion: 0.11
Nodes (18): Microsoft Code of Conduct FAQ, Microsoft Open Source Code of Conduct, id, repos, hooks, repo, rev, Contributing (+10 more)

### Community 15 - "İstisnalar ve ZIP Dönüştürücü"
Cohesion: 0.15
Nodes (5): ZipConverter, FileConversionException, MarkItDownException, UnsupportedFormatException, ConverterRegistration

### Community 17 - "Eklenti Sistemi"
Cohesion: 0.15
Nodes (9): How It Works, PRIORITY_SPECIFIC_FILE_FORMAT, _load_plugins(), markitdown-sample-plugin, AutoGen Team, #markitdown-plugin hashtag, Plugins, Trademarks (+1 more)

### Community 19 - "Çeşitli Modül Testleri"
Cohesion: 0.13
Nodes (11): test_deeply_nested_html_fallback(), test_docx_comments(), test_docx_equations(), test_input_as_strings(), test_markitdown_exiftool(), test_markitdown_llm(), test_markitdown_llm_parameters(), test_markitdown_remote() (+3 more)

### Community 20 - "Örnek Eklenti (RTF)"
Cohesion: 0.13
Nodes (4): register_converters(), RtfConverter, test_converter(), test_markitdown()

### Community 21 - "StreamInfo ve Görsel/Metin Dönüştürücüleri"
Cohesion: 0.18
Nodes (3): ImageConverter, PlainTextConverter, StreamInfo

### Community 22 - "markitdown-ocr Belgeleri"
Cohesion: 0.22
Nodes (12): 0.1.0 (Initial Release), Custom Prompt (llm_prompt), DOCX OCR handling, Image OCR block format, MIT License, PDF OCR handling, PPTX OCR handling, Troubleshooting (+4 more)

### Community 23 - "PDF OCR Dönüştürücü"
Cohesion: 0.17
Nodes (4): _extract_images_from_page(), PdfConverterWithOCR, test_pdf_no_ocr_service_no_tags(), test_pdf_scanned_fallback_format()

### Community 26 - "CU Dönüştürücü Çekirdeği"
Cohesion: 0.15
Nodes (8): AzureKeyCredential, _canonical_mime_type(), _clean_mime_type(), ContentUnderstandingClient, DefaultAzureCredential, TokenCredential, UserAgentPolicy, TestGetAnalyzerError

### Community 28 - "PDF OCR Testleri"
Cohesion: 0.29
Nodes (14): _convert(), MockOCRService, svc(), test_pdf_complex_layout(), test_pdf_image_end(), test_pdf_image_middle(), test_pdf_image_start(), test_pdf_multipage() (+6 more)

### Community 29 - "Test PDF'leri: Rapor ve Fiş"
Cohesion: 0.13
Nodes (5): Expected Markdown: TechMart retail receipt (RECEIPT-2024-TXN-98765), Expected Markdown: Inventory Reconciliation Report (SPARSE-2024-INV-1234), Seattle General Hospital Comprehensive Medical Report PDF (MEDRPT-2024-PAT-3847, scanned, 3 pages, synthetic), TechMart Electronics retail receipt PDF (RECEIPT-2024-TXN-98765, 1 page, synthetic), Inventory Reconciliation Report PDF (SPARSE-2024-INV-1234, 2 pages, synthetic)

### Community 30 - "Ana README ve Kurulum"
Cohesion: 0.17
Nodes (14): markitdown, [all] extra, Command-line usage, [docx] extra, Installation, Optional Dependencies, [outlook] extra, [pdf] extra (+6 more)

### Community 32 - "CU Dosya Türü Algılama"
Cohesion: 0.17
Nodes (3): _content_type_for(), _detect_file_type(), TestDetectFileType

### Community 34 - "AutoGen Test Belgeleri"
Cohesion: 0.19
Nodes (8): Expected Markdown: test.pdf (AutoGen paper, Introduction page), Research paper about the tuning technique (arXiv:2303.04673), AutoGen blog post: Does Model and Inference Parameter Matter in LLM Applications? - A Case Study for MATH (2023-04-21), Chi Wang (blog post author, Principal Researcher at Microsoft Research), FLAML (AutoGen was originally a FLAML subpackage; flaml.tune), MATH benchmark (12K competition math problems from AMC-10, AMC-12, AIME), AutoGen (generalized multi-agent conversation framework), test.pdf: AutoGen paper excerpt - Section 1 Introduction (single LaTeX page, numbered 2)

### Community 35 - "DOCX Matematik Ön İşleme"
Cohesion: 0.20
Nodes (5): _convert_omath_to_latex(), _get_omath_tag_replacement(), pre_process_docx(), _pre_process_math(), _replace_equations()

### Community 36 - "Ses Dönüştürücü ve Eksik Bağımlılık"
Cohesion: 0.21
Nodes (4): AudioConverter, transcribe_audio(), MissingDependencyException, [audio-transcription] extra

### Community 39 - "PPTX OCR Testleri"
Cohesion: 0.31
Nodes (8): _convert(), MockOCRService, svc(), test_pptx_complex_layout(), test_pptx_image_end(), test_pptx_image_middle(), test_pptx_image_start(), test_pptx_multiple_images()

### Community 40 - "PDF Dönüştürücü"
Cohesion: 0.19
Nodes (4): _extract_form_content_from_words(), _extract_tables_from_words(), _merge_partial_numbering_lines(), PdfConverter

### Community 42 - "Komut Satırı Girişi (CLI)"
Cohesion: 0.26
Nodes (4): _exit_with_error(), _handle_output(), main(), Docker usage

### Community 43 - "Pre-commit CI İş Akışı"
Cohesion: 0.17
Nodes (11): jobs, pre-commit, name, on, runs-on, steps, name, run (+3 more)

### Community 44 - "Test CI İş Akışı"
Cohesion: 0.17
Nodes (11): jobs, tests, name, on, name, run, uses, with (+3 more)

### Community 46 - "Doc Intelligence HTML Testleri"
Cohesion: 0.25
Nodes (3): _make_converter(), test_docintel_accepts_html_extension(), test_docintel_accepts_html_mimetype()

### Community 47 - "OMML Modülü ve Üçüncü Taraf Bildirimleri"
Cohesion: 0.24
Nodes (5): load(), load_string(), Apache License, Version 2.0, dwml, PR #1160

### Community 49 - "Test PDF'leri: Form ve Tahmin"
Cohesion: 0.27
Nodes (5): Expected Markdown: Starlight Cinemas booking order (movie-theater-booking-2024), Expected Markdown: Zava Auto Repair multipage estimate (REPAIR-2022-INV-001), Starlight Cinemas Booking Order PDF (movie-theater-booking-2024, 1 page, synthetic), Zava Auto Repair preliminary estimate PDF (REPAIR-2022-INV-001, 3 pages, two estimates, Excel export), Zava Auto Repair (fictional certified collision repair shop; logo image on pages 1-2)

### Community 51 - "Dependabot Yapılandırması"
Cohesion: 0.22
Nodes (8): default-days, interval, updates, cooldown, directory, package-ecosystem, schedule, version

### Community 52 - "Ortak Test İçe Aktarmaları"
Cohesion: 0.25
Nodes (4): test_pptx_no_ocr_service_no_tags(), test_doc_rlink(), test_exceptions(), test_pptx_chart_multi_series_conversion()

### Community 61 - "URI Yardımcıları"
Cohesion: 0.29
Nodes (4): file_uri_to_path(), parse_data_uri(), test_data_uris(), test_file_uris()

### Community 67 - "test.jpg: AutoGen Diyagramı"
Cohesion: 0.60
Nodes (6): AutoGen (open-source framework for multi-agent LLM applications), AutoGen: Enabling Next-Gen LLM Applications via Multi-Agent Conversation (arXiv:2308.08155v2, 3 Oct 2023), Conversable Agent (customizable; backed by LLMs, tools, humans or a mix), Figure 1: AutoGen overview diagram (agent customization, conversation patterns, example agent chat), Multi-Agent Conversation Patterns (joint chat, hierarchical chat, human in the loop), test.jpg (image fixture: first page of the AutoGen paper)

### Community 68 - "test_llm.jpg: LLM Altyazı Testi"
Cohesion: 0.53
Nodes (5): test_llm.jpg (LLM image-captioning test fixture), Blue square (overlapping the circle's right edge), Embedded captioning prompt text (in-image request to mention a marker string and the shape colors), Marker string 5bda1dd6 (canary token expected in the LLM description), Red circle (lower left, partly covered by the square)

## Ambiguous Edges - Review These
- `Context Preservation` → `XLSX OCR handling`  [AMBIGUOUS]
  packages/markitdown-ocr/README.md · relation: conceptually_related_to

## Knowledge Gaps
- **7 isolated node(s):** `#markitdown-plugin hashtag`, `Contributor License Agreement (CLA)`, `MIT License`, `Chi Wang (blog post author, Principal Researcher at Microsoft Research)`, `Section 00 00 45 - Description of Project (cross-referenced section)` (+2 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 402 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **42 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `StreamInfo` connect `StreamInfo ve Görsel/Metin Dönüştürücüleri` to `Azure Doc Intelligence ve CU Dönüştürücüleri`, `DocumentConverter Çekirdeği`, `CU Yönlendirme Testleri`, `PDF Bellek Optimizasyon Testleri`, `Dönüştürme Sonucu ve Web Dönüştürücüleri`, `CU Dosya Türü Kısıtlama Testleri`, `Yerleşik Office ve HTML Dönüştürücüleri`, `MarkItDown Ana Sınıfı`, `PPTX SVG Görsel Testleri`, `İstisnalar ve ZIP Dönüştürücü`, `Eklenti Sistemi`, `CU Dönüştürücü Çekirdeği`, `RSS/Atom Ayrıştırma`, `CU Dosya Türü Algılama`, `Ses Dönüştürücü ve Eksik Bağımlılık`, `PDF Dönüştürücü`, `YouTube Dönüştürücü`, `Doc Intelligence HTML Testleri`, `CU Dönüştürme ve Uyumluluk`, `Jupyter Notebook Dönüştürücü`, `Outlook MSG Dönüştürücü`, `CU Sahte Dönüştürme Testleri`, `CSV Dönüştürücü`, `Dönüştürücü Arayüz Metotları`, `RSS Dönüştürücü Sınıfı`?**
  _High betweenness centrality (0.203) - this node is a cross-community bridge._
- **Are the 39 inferred relationships involving `StreamInfo` (e.g. with `DocumentConverter` and `AudioConverter`) actually correct?**
  _`StreamInfo` has 39 INFERRED edges - model-reasoned connections that need verification._
- **What connects `#markitdown-plugin hashtag`, `Contributor License Agreement (CLA)`, `MIT License` to the rest of the system?**
  _7 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CLI ve Modül Test Vektörleri` be split into smaller, more focused modules?**
  _Cohesion score 0.058001397624039136 - nodes in this community are weakly interconnected._
- **Why does `DocumentConverter` connect `DocumentConverter Çekirdeği` to `Azure Doc Intelligence ve CU Dönüştürücüleri`, `Dönüştürme Sonucu ve Web Dönüştürücüleri`, `XLSX OCR Dönüştürücü ve Testleri`, `Yerleşik Office ve HTML Dönüştürücüleri`, `MarkItDown Ana Sınıfı`, `İstisnalar ve ZIP Dönüştürücü`, `Eklenti Sistemi`, `Örnek Eklenti (RTF)`, `StreamInfo ve Görsel/Metin Dönüştürücüleri`, `PDF OCR Dönüştürücü`, `CU Dönüştürücü Çekirdeği`, `Ses Dönüştürücü ve Eksik Bağımlılık`, `PPTX OCR Dönüştürücü`, `PDF Dönüştürücü`, `YouTube Dönüştürücü`, `Jupyter Notebook Dönüştürücü`, `Outlook MSG Dönüştürücü`, `CSV Dönüştürücü`, `Dönüştürücü Arayüz Metotları`, `RSS Dönüştürücü Sınıfı`?**
  _High betweenness centrality (0.059) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `DocumentConverterResult` (e.g. with `AudioConverter` and `BingSerpConverter`) actually correct?**
  _`DocumentConverterResult` has 21 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Context Preservation` and `XLSX OCR handling`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._