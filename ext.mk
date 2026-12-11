HAS_SUBMODULES = 0

export ADN_COMMON=$(CURDIR)
export REPO_NAME_EXP=ADN_COMMON

.PHONY: compile_all_submodules
compile_all_submodules:

# @make -s __PRE_SIMULATE__ TOP=$(TOP) TN=$(TN) TC=$(TC)
.PHONY: __PRE_SIMULATE__
__PRE_SIMULATE__:
	@true

# @make -s __POST_SIMULATE__ TOP=$(TOP) TN=$(TN) TC=$(TC)
.PHONY: __POST_SIMULATE__
__POST_SIMULATE__:
	@true
