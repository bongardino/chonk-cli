package skills

import "embed"

//go:embed chonk-review/SKILL.md chonk-testing-gaps/SKILL.md chonk-sidecar/SKILL.md debug-ci-failures/SKILL.md

// Content holds the embedded skill definition files.
var Content embed.FS
