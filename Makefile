TYPST ?= typst

PKG_NAME = csuft-acm-exam
PKG_VERSION = 0.1.0

# 本地包根目录：把仓库自身当作 @preview/csuft-acm-exam:$(PKG_VERSION) 提供，
# 这样未发布到 Typst Universe 时也能编译 template/。
PKG_ROOT = build/pkgroot
PKG_LINK = $(PKG_ROOT)/preview/$(PKG_NAME)/$(PKG_VERSION)

# 本机包目录，typst init 与 typst compile 默认从这里读取 @preview 包。
# TYPST_DATA 对应 typst info 里的 Package path。
TYPST_DATA ?= $(HOME)/.local/share/typst
INSTALL_LINK = $(TYPST_DATA)/packages/preview/$(PKG_NAME)/$(PKG_VERSION)

STATEMENT = build/statement.pdf
SOLUTIONS = build/solutions.pdf

STATEMENT_SRC = $(wildcard template/main.typ) $(wildcard src/*.typ) $(wildcard template/problems/*.typ) $(wildcard template/images/*)
SOLUTIONS_SRC = $(wildcard template/solutions.typ) $(wildcard src/*.typ) $(wildcard template/solutions/*.typ) $(wildcard template/solves/code/*.cpp)

.PHONY: all statement solutions check install uninstall clean

all: statement solutions

statement: $(STATEMENT)

solutions: $(SOLUTIONS)

$(PKG_LINK):
	mkdir -p $(dir $(PKG_LINK))
	ln -sfn $(CURDIR) $(PKG_LINK)

$(STATEMENT): $(STATEMENT_SRC) $(PKG_LINK)
	$(TYPST) compile --package-path $(PKG_ROOT) template/main.typ $@

$(SOLUTIONS): $(SOLUTIONS_SRC) $(PKG_LINK)
	$(TYPST) compile --package-path $(PKG_ROOT) template/solutions.typ $@

# 校验模板可分发：用 typst init 生成独立项目并编译，不依赖仓库内路径
check: $(PKG_LINK)
	rm -rf build/check
	$(TYPST) init --package-path $(PKG_ROOT) @preview/$(PKG_NAME):$(PKG_VERSION) build/check
	cd build/check && $(TYPST) compile --package-path $(abspath $(PKG_ROOT)) main.typ statement.pdf
	cd build/check && $(TYPST) compile --package-path $(abspath $(PKG_ROOT)) solutions.typ solutions.pdf
	@echo "模板校验通过：typst init 生成的项目可独立编译"
	rm -rf build/check

# 把仓库软链到本机包目录，之后 typst init 与 typst compile 都能按包名解析模板。
install:
	mkdir -p $(dir $(INSTALL_LINK))
	ln -sfn $(CURDIR) $(INSTALL_LINK)
	@echo "已安装 $(INSTALL_LINK) -> $(CURDIR)"

uninstall:
	rm -f $(INSTALL_LINK)
	@echo "已移除 $(INSTALL_LINK)"

clean:
	rm -rf build
