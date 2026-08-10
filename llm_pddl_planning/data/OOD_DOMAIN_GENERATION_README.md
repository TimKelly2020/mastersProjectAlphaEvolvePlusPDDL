# OOD Domain Generation

This directory contains tools for generating Out-Of-Distribution (OOD) PDDL domains by systematically replacing domain-specific terms according to replacement dictionaries.

## Overview

The OOD domain generator allows you to create variants of existing PDDL domains by replacing specific terms (predicates, actions, types, etc.) with alternative names. This is useful for:

- Testing domain generalization
- Creating domain variants for evaluation
- Generating synthetic training data
- Conducting ablation studies

## Usage

### Basic Usage

Process all domains with replacement dictionaries:
```bash
python generate_ood_domains.py
```

### Process Specific Domains

```bash
python generate_ood_domains.py --domains barman blocks depot
```

### Custom Output Directory

```bash
python generate_ood_domains.py --output-dir /path/to/output
```

### Domain Files Only (Skip Problems)

```bash
python generate_ood_domains.py --no-problems
```

### Verbose Mode

```bash
python generate_ood_domains.py --verbose
```

## Replacement Dictionary Format

Each domain folder should contain a `replacement_dictionary.json` file with the following format:

```json
[
  { "original_term1": "replacement1" },
  { "original_term2": "replacement2" },
  { "action_name": "new_action_name" }
]
```

### Example

For the barman domain:
```json
[
  { "grasp": "grab" },
  { "leave": "release" },
  { "shot": "glass" },
  { "shaker": "mixer" },
  { "cocktail": "drink" },
  { "dispenser": "tap" }
]
```

## How It Works

1. **Scans** all domain folders in the `domains/` directory
2. **Loads** the `replacement_dictionary.json` if present
3. **Applies** word-boundary replacements to preserve PDDL structure
4. **Processes** both `domain.pddl` and problem files (`p*.pddl`)
5. **Outputs** modified files to `ood_domains/<domain_name>/`
6. **Copies** supplementary files (`.nl`, `predicate_descriptor.py`)

## Word Boundary Matching

The script uses regex word boundaries (`\b`) to ensure only complete words are replaced:
- `shot` → `glass` ✓
- `shotgun` → `shotgun` (not modified) ✓

This prevents partial matches that could break PDDL syntax.

## Output Structure

```
ood_domains/
├── barman/
│   ├── domain.pddl        # Modified domain
│   ├── p01.pddl           # Modified problem 1
│   ├── p02.pddl           # Modified problem 2
│   ├── ...
│   ├── domain.nl          # Copied unchanged
│   └── predicate_descriptor.py  # Copied unchanged
├── blocks/
│   └── ...
└── ...
```

## Requirements

- Python 3.7+
- No external dependencies (uses only standard library)

## Error Handling

- **Missing dictionary**: Domains without `replacement_dictionary.json` are skipped
- **Empty dictionary**: Warns and skips
- **Invalid JSON**: Logs error and skips domain
- **File errors**: Logs specific file errors but continues processing

## Tips

1. **Test first**: Run on a single domain to verify replacements
2. **Check output**: Review generated PDDL for correctness
3. **Validate**: Use a PDDL validator on output files
4. **Version control**: Commit replacement dictionaries separately

## Example Workflow

```bash
# 1. Create replacement dictionary for a domain
cat > domains/barman/replacement_dictionary.json << 'EOF'
[
  { "grasp": "pickup" },
  { "leave": "putdown" },
  { "shot": "cup" }
]
EOF

# 2. Generate OOD domain
python generate_ood_domains.py --domains barman

# 3. Verify output
cat ood_domains/barman/domain.pddl | grep "pickup\|putdown\|cup"

# 4. Validate with PDDL tools
validate ood_domains/barman/domain.pddl ood_domains/barman/p01.pddl
```

## Troubleshooting

### No domains processed
- Ensure `replacement_dictionary.json` exists in domain folders
- Check JSON syntax is valid
- Use `--verbose` flag for detailed logging

### Replacements not working
- Verify term spelling matches exactly
- Check for case sensitivity
- Use word boundary matching (ensures whole words only)

### Output directory issues
- Ensure write permissions on output directory
- Check disk space
- Verify path exists or can be created

## Advanced Usage

### Programmatic API

```python
from pathlib import Path
from generate_ood_domains import OODDomainGenerator

# Initialize
generator = OODDomainGenerator(
    domains_dir=Path("./domains"),
    output_dir=Path("./custom_output")
)

# Process specific domain
success = generator.process_domain("barman", include_problems=True)

# Process all domains
results = generator.process_all_domains()
```

### Custom Replacement Logic

Subclass `OODDomainGenerator` and override `apply_replacements()` for custom logic:

```python
class CustomGenerator(OODDomainGenerator):
    def apply_replacements(self, content, replacements):
        # Add custom preprocessing
        content = super().apply_replacements(content, replacements)
        # Add custom postprocessing
        return content
```

## License

See LICENSE file in the root directory.
