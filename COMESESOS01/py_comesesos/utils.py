#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Utility functions for ComeSesos application
"""

import os
import sys
from pathlib import Path
from typing import Optional


def get_resource_path(relative_path: str) -> Path:
    """
    Get absolute path to resource, works for dev and for PyInstaller
    
    Args:
        relative_path: Relative path to resource
        
    Returns:
        Absolute path to resource
    """
    try:
        # PyInstaller creates a temp folder and stores path in _MEIPASS
        base_path = Path(sys._MEIPASS)
    except AttributeError:
        base_path = Path(__file__).parent
    
    return base_path / relative_path


def find_file_in_paths(filename: str, search_paths: list) -> Optional[Path]:
    """
    Search for a file in multiple locations
    
    Args:
        filename: Name of file to find
        search_paths: List of paths to search
        
    Returns:
        Path to file if found, None otherwise
    """
    for path in search_paths:
        full_path = Path(path) / filename
        if full_path.exists():
            return full_path
    return None


def ensure_directory_exists(directory: Path) -> Path:
    """
    Ensure a directory exists, create if it doesn't
    
    Args:
        directory: Path to directory
        
    Returns:
        Path to directory
    """
    directory = Path(directory)
    directory.mkdir(parents=True, exist_ok=True)
    return directory


def format_time(seconds: int) -> str:
    """
    Format seconds as MM:SS
    
    Args:
        seconds: Number of seconds
        
    Returns:
        Formatted time string
    """
    mins = seconds // 60
    secs = seconds % 60
    return f"{mins:02d}:{secs:02d}"


def truncate_text(text: str, max_length: int = 100, suffix: str = "...") -> str:
    """
    Truncate text to maximum length
    
    Args:
        text: Text to truncate
        max_length: Maximum length
        suffix: Suffix to add if truncated
        
    Returns:
        Truncated text
    """
    if len(text) <= max_length:
        return text
    return text[:max_length - len(suffix)] + suffix


if __name__ == "__main__":
    # Test utilities
    print("Testing utilities...")
    
    print(f"\nResource path: {get_resource_path('config.py')}")
    print(f"Time format: {format_time(125)}")
    print(f"Truncate: {truncate_text('This is a very long text that needs to be truncated', 30)}")
