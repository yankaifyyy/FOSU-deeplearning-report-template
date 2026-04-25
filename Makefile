# =============================================================================
#  Makefile — 《深度学习》课程实践报告编译脚本
#  用法:
#    make            编译生成 PDF（完整流程）
#    make clean      清理编译产物
#    make view       编译后打开 PDF
#    make allclean   清理所有生成文件（含 PDF）
# =============================================================================

# ---------- 变量 ----------
TEX      = xelatex
BIB      = bibtex
MAIN     = main
PDF      = $(MAIN).pdf

# ---------- 默认目标 ----------
.PHONY: all clean allclean view

all: $(PDF)

# ---------- 编译规则 ----------
# 完整流程: xelatex → bibtex → xelatex × 2
$(PDF): $(MAIN).tex refs.bib
	$(TEX) -interaction=nonstopmode $(MAIN)
	$(BIB) $(MAIN)
	$(TEX) -interaction=nonstopmode $(MAIN)
	$(TEX) -interaction=nonstopmode $(MAIN)

# ---------- 查看 PDF ----------
view: $(PDF)
	@echo "打开 $(PDF) ..."
	@start $(PDF) 2>/dev/null || open $(PDF) 2>/dev/null || xdg-open $(PDF) 2>/dev/null || echo "请手动打开 $(PDF)"

# ---------- 清理编译产物（保留 PDF） ----------
clean:
	@echo "清理编译产物..."
	rm -f *.aux *.bbl *.blg *.log *.out *.toc *.lof *.lot
	rm -f *.synctex.gz *.fdb_latexmk *.fls *.xdv
	rm -f *.nav *.snm *.vrb *.brf *.idx *.ilg *.ind
	rm -f *.bcf *.run.xml *.csv
	@echo "完成。"

# ---------- 清理所有生成文件 ----------
allclean: clean
	rm -f $(PDF)
	@echo "已删除 $(PDF)。"
