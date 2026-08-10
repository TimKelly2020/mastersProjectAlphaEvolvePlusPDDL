#!/usr/bin/env python3
"""
Script to generate Out-Of-Distribution (OOD) PDDL domains by replacing terms
according to domain-specific replacement dictionaries.

Usage:
    python generate_ood_domains.py [--domains <domain1> <domain2> ...] [--output-dir <path>]
    
Examples:
    # Process all domains with replacement_dictionary.json
    python generate_ood_domains.py
    
    # Process specific domains
    python generate_ood_domains.py --domains barman blocks
    
    # Specify custom output directory
    python generate_ood_domains.py --output-dir ./ood_domains
"""

import argparse
import json
import logging
import re
import shutil
from pathlib import Path
from typing import Dict, List, Optional


logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)


class OODDomainGenerator:
    """Generator for creating OOD PDDL domains with term replacements."""
    
    def __init__(self, domains_dir: Path, output_dir: Optional[Path] = None):
        """
        Initialize the OOD domain generator.
        
        Args:
            domains_dir: Path to the domains directory
            output_dir: Path to output directory (default: domains_dir/ood_domains)
        """
        self.domains_dir = Path(domains_dir)
        self.output_dir = Path(output_dir) if output_dir else self.domains_dir / "ood_domains"
        
    def load_replacement_dictionary(self, domain_path: Path) -> Optional[Dict[str, str]]:
        """
        Load replacement dictionary from JSON file in domain folder.
        
        Args:
            domain_path: Path to domain folder
            
        Returns:
            Dictionary mapping original terms to replacements, or None if not found
        """
        dict_path = domain_path / "replacement_dictionary.json"
        
        if not dict_path.exists():
            return None
            
        try:
            with open(dict_path, 'r', encoding='utf-8') as f:
                data = json.load(f)
            
            # Convert list of single-key dicts to flat dictionary
            replacement_dict = {}
            for item in data:
                if isinstance(item, dict) and len(item) == 1:
                    key, value = next(iter(item.items()))
                    replacement_dict[key] = value
                else:
                    logger.warning(f"Unexpected format in {dict_path}: {item}")
            
            return replacement_dict if replacement_dict else None
            
        except Exception as e:
            logger.error(f"Error loading {dict_path}: {e}")
            return None
    
    def apply_replacements(self, content: str, replacements: Dict[str, str]) -> str:
        """
        Apply term replacements to PDDL content using word boundary matching.
        
        Args:
            content: Original PDDL content
            replacements: Dictionary of term replacements
            
        Returns:
            Modified content with replacements applied
        """
        modified_content = content
        
        for original, replacement in replacements.items():
            # Use word boundaries to match whole words only
            # This prevents partial matches (e.g., "bar" matching in "barman")
            pattern = r'\b' + re.escape(original) + r'\b'
            modified_content = re.sub(pattern, replacement, modified_content)
        
        return modified_content
    
    def process_domain(self, domain_name: str, include_problems: bool = True) -> bool:
        """
        Process a single domain: load replacement dict and apply to PDDL files.
        
        Args:
            domain_name: Name of the domain to process
            include_problems: Whether to process problem files in addition to domain
            
        Returns:
            True if processing succeeded, False otherwise
        """
        domain_path = self.domains_dir / domain_name
        
        if not domain_path.exists():
            logger.error(f"Domain path does not exist: {domain_path}")
            return False
        
        # Load replacement dictionary
        replacements = self.load_replacement_dictionary(domain_path)
        
        if replacements is None:
            logger.info(f"Skipping {domain_name}: no replacement_dictionary.json found")
            return False
        
        if not replacements:
            logger.warning(f"Skipping {domain_name}: replacement dictionary is empty")
            return False
        
        logger.info(f"Processing domain: {domain_name}")
        logger.info(f"  Replacements: {replacements}")
        
        # Create output directory
        output_path = self.output_dir / domain_name
        output_path.mkdir(parents=True, exist_ok=True)
        
        # Process domain.pddl
        domain_file = domain_path / "domain.pddl"
        if domain_file.exists():
            self._process_file(domain_file, output_path / "domain.pddl", replacements)
        else:
            logger.warning(f"  domain.pddl not found in {domain_name}")
        
        # Process problem files if requested
        if include_problems:
            problem_files = list(domain_path.glob("p*.pddl"))
            problem_files = [f for f in problem_files if not f.name.endswith("_template.pddl")]
            
            logger.info(f"  Processing {len(problem_files)} problem files")
            for problem_file in problem_files:
                output_file = output_path / problem_file.name
                self._process_file(problem_file, output_file, replacements)
        
        # Copy other relevant files
        for file_pattern in ["*.nl", "predicate_descriptor.py"]:
            for file_path in domain_path.glob(file_pattern):
                shutil.copy2(file_path, output_path / file_path.name)
        
        logger.info(f"  Completed: {domain_name} -> {output_path}")
        return True
    
    def _process_file(self, input_path: Path, output_path: Path, replacements: Dict[str, str]):
        """Process a single PDDL file with replacements."""
        try:
            with open(input_path, 'r', encoding='utf-8') as f:
                content = f.read()
            
            modified_content = self.apply_replacements(content, replacements)
            
            with open(output_path, 'w', encoding='utf-8') as f:
                f.write(modified_content)
            
            logger.debug(f"    Processed: {input_path.name}")
            
        except Exception as e:
            logger.error(f"    Error processing {input_path}: {e}")
    
    def process_all_domains(self, domain_list: Optional[List[str]] = None, 
                           include_problems: bool = True) -> Dict[str, bool]:
        """
        Process all domains or a specific list of domains.
        
        Args:
            domain_list: List of domain names to process, or None for all
            include_problems: Whether to process problem files
            
        Returns:
            Dictionary mapping domain names to success status
        """
        if domain_list:
            domains = domain_list
        else:
            # Auto-discover all domain directories
            domains = [d.name for d in self.domains_dir.iterdir() 
                      if d.is_dir() and not d.name.startswith('.')]
        
        logger.info(f"Found {len(domains)} domains to process")
        
        results = {}
        success_count = 0
        
        for domain_name in sorted(domains):
            success = self.process_domain(domain_name, include_problems=include_problems)
            results[domain_name] = success
            if success:
                success_count += 1
        
        logger.info(f"\nProcessing complete: {success_count}/{len(domains)} domains processed successfully")
        return results


def main():
    """Main entry point for the script."""
    parser = argparse.ArgumentParser(
        description="Generate OOD PDDL domains by replacing terms according to replacement dictionaries",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=__doc__
    )
    
    parser.add_argument(
        '--domains-dir',
        type=Path,
        default=Path(__file__).parent / 'domains',
        help='Path to the domains directory (default: ./domains)'
    )
    
    parser.add_argument(
        '--output-dir',
        type=Path,
        help='Path to output directory (default: <domains-dir>/ood_domains)'
    )
    
    parser.add_argument(
        '--domains',
        nargs='+',
        help='Specific domains to process (default: all domains with replacement_dictionary.json)'
    )
    
    parser.add_argument(
        '--no-problems',
        action='store_true',
        help='Skip processing problem files (only process domain.pddl)'
    )
    
    parser.add_argument(
        '--verbose',
        action='store_true',
        help='Enable verbose logging'
    )
    
    args = parser.parse_args()
    
    if args.verbose:
        logger.setLevel(logging.DEBUG)
    
    # Initialize generator
    generator = OODDomainGenerator(
        domains_dir=args.domains_dir,
        output_dir=args.output_dir
    )
    
    # Process domains
    results = generator.process_all_domains(
        domain_list=args.domains,
        include_problems=not args.no_problems
    )
    
    # Print summary
    print("\n" + "="*60)
    print("Summary:")
    print("="*60)
    for domain, success in sorted(results.items()):
        status = "✓ Success" if success else "✗ Skipped/Failed"
        print(f"  {domain:30s} {status}")
    print("="*60)


if __name__ == "__main__":
    main()
