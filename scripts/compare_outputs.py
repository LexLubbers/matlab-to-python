#!/usr/bin/env python3
"""Compare numerical outputs from MATLAB and Python runs."""

import re
import sys


def extract_numbers(text):
    """Extract all floating-point numbers from text."""
    pattern = r'[-+]?\d*\.?\d+(?:[eE][-+]?\d+)?'
    return [float(x) for x in re.findall(pattern, text)]


def compare_outputs(matlab_file, python_file, tol=1e-10):
    """Compare numerical outputs from two files."""
    with open(matlab_file, 'r') as f:
        matlab_text = f.read()
    with open(python_file, 'r') as f:
        python_text = f.read()

    matlab_numbers = extract_numbers(matlab_text)
    python_numbers = extract_numbers(python_text)

    print(f"MATLAB output: {len(matlab_numbers)} numbers extracted")
    print(f"Python output: {len(python_numbers)} numbers extracted")
    print()

    # Compare line by line for context
    matlab_lines = matlab_text.strip().split('\n')
    python_lines = python_text.strip().split('\n')

    max_lines = max(len(matlab_lines), len(python_lines))
    mismatches = 0

    for i in range(max_lines):
        m_line = matlab_lines[i] if i < len(matlab_lines) else "<missing>"
        p_line = python_lines[i] if i < len(python_lines) else "<missing>"

        m_nums = extract_numbers(m_line)
        p_nums = extract_numbers(p_line)

        if len(m_nums) == len(p_nums) and len(m_nums) > 0:
            for m, p in zip(m_nums, p_nums):
                if abs(m) > tol or abs(p) > tol:
                    rel_err = abs(m - p) / max(abs(m), abs(p))
                    if rel_err > tol:
                        print(f"Line {i+1} MISMATCH (rel_err={rel_err:.2e}):")
                        print(f"  MATLAB: {m_line.strip()}")
                        print(f"  Python: {p_line.strip()}")
                        mismatches += 1

    if mismatches == 0:
        print("All numerical outputs match within tolerance.")
        return 0
    else:
        print(f"\n{mismatches} mismatches found.")
        return 1


if __name__ == '__main__':
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} <matlab_output> <python_output>")
        sys.exit(1)
    sys.exit(compare_outputs(sys.argv[1], sys.argv[2]))
