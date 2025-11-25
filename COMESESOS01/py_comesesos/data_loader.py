#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Data loader for ComeSesos application
Handles Excel file reading and JSON caching
"""

import json
import os
from pathlib import Path
from typing import Dict, List, Optional
import pandas as pd
import openpyxl

from config import (
    EXCEL_FILE_NAME, QUESTIONS_CACHE, WORKSHEETS,
    PARENT_DIR, DATA_DIR, APP_DIR
)


class DataLoader:
    """Manages question data loading from Excel and JSON cache"""
    
    def __init__(self):
        self.questions_data = {}
        self.excel_path = None
        self._locate_excel_file()
    
    def _locate_excel_file(self) -> Optional[Path]:
        """Find the Excel file in various possible locations"""
        possible_paths = [
            PARENT_DIR / EXCEL_FILE_NAME,  # Parent directory (original location)
            DATA_DIR / EXCEL_FILE_NAME,    # data subdirectory
            APP_DIR / EXCEL_FILE_NAME,     # Current directory
        ]
        
        for path in possible_paths:
            if path.exists():
                self.excel_path = path
                print(f"Excel file found: {path}")
                return path
        
        print(f"Warning: Excel file '{EXCEL_FILE_NAME}' not found in any expected location")
        print("Locations searched:")
        for path in possible_paths:
            print(f"  - {path}")
        return None
    
    def load_data(self, force_reload: bool = False) -> Dict:
        """
        Load question data from cache or Excel file
        
        Args:
            force_reload: If True, reload from Excel even if cache exists
            
        Returns:
            Dictionary with worksheet names as keys and question lists as values
        """
        # Try to load from cache first
        if not force_reload and QUESTIONS_CACHE.exists():
            try:
                print(f"Loading questions from cache: {QUESTIONS_CACHE}")
                with open(QUESTIONS_CACHE, 'r', encoding='utf-8') as f:
                    self.questions_data = json.load(f)
                print(f"Loaded {len(self.questions_data)} worksheets from cache")
                return self.questions_data
            except Exception as e:
                print(f"Error loading cache: {e}")
                print("Will attempt to load from Excel file")
        
        # Load from Excel
        if self.excel_path and self.excel_path.exists():
            try:
                self.questions_data = self._load_from_excel()
                self._save_to_cache()
                return self.questions_data
            except Exception as e:
                print(f"Error loading from Excel: {e}")
                return self._get_sample_data()
        else:
            print("No Excel file available, using sample data")
            return self._get_sample_data()
    
    def _load_from_excel(self) -> Dict:
        """Load all worksheets from Excel file"""
        print(f"Loading questions from Excel: {self.excel_path}")
        data = {}
        
        try:
            # Try using openpyxl first for better .xls support via pandas
            excel_file = pd.ExcelFile(self.excel_path, engine='openpyxl')
        except:
            # Fallback to default engine
            try:
                excel_file = pd.ExcelFile(self.excel_path)
            except Exception as e:
                print(f"Error opening Excel file: {e}")
                print("Note: For .xls files, you may need to install xlrd: pip install xlrd")
                raise
        
        # Load each worksheet
        for group_name, sheet_name in WORKSHEETS.items():
            # Remove $ from sheet name for pandas
            clean_sheet_name = sheet_name.rstrip('$')
            
            try:
                # Try with $ first
                if sheet_name in excel_file.sheet_names:
                    df = pd.read_excel(excel_file, sheet_name=sheet_name)
                elif clean_sheet_name in excel_file.sheet_names:
                    df = pd.read_excel(excel_file, sheet_name=clean_sheet_name)
                else:
                    print(f"Warning: Sheet '{sheet_name}' not found in Excel file")
                    continue
                
                # Convert to list of dictionaries
                questions = []
                for _, row in df.iterrows():
                    # Handle various column name possibilities
                    clave = self._get_value(row, ['CLAVE', 'Clave', 'clave'])
                    pregunta = self._get_value(row, ['pregunta', 'Pregunta', 'PREGUNTA'])
                    respuesta = self._get_value(row, ['respuesta', 'Respuesta', 'RESPUESTA'])
                    
                    if clave and pregunta:  # Must have at least key and question
                        questions.append({
                            'clave': str(clave).strip(),
                            'pregunta': str(pregunta).strip(),
                            'respuesta': str(respuesta).strip() if respuesta else ''
                        })
                
                data[group_name] = questions
                print(f"Loaded {len(questions)} questions from {group_name} ({sheet_name})")
                
            except Exception as e:
                print(f"Error loading sheet '{sheet_name}': {e}")
                data[group_name] = []
        
        return data
    
    def _get_value(self, row, possible_keys: List[str]) -> Optional[str]:
        """Get value from row trying multiple possible column names"""
        for key in possible_keys:
            if key in row and pd.notna(row[key]):
                return row[key]
        return None
    
    def _save_to_cache(self):
        """Save questions data to JSON cache"""
        try:
            with open(QUESTIONS_CACHE, 'w', encoding='utf-8') as f:
                json.dump(self.questions_data, f, ensure_ascii=False, indent=2)
            print(f"Questions cached to: {QUESTIONS_CACHE}")
        except Exception as e:
            print(f"Error saving cache: {e}")
    
    def _get_sample_data(self) -> Dict:
        """Return sample question data for testing"""
        sample = {}
        for group_name in WORKSHEETS.keys():
            questions = []
            for key in ["A1", "C1", "L1", "Q1", "Z1", "A2", "C2", "L2", "Q2", "Z2",
                       "A3", "C3", "L3", "Q3", "Z3", "A4", "C4", "L4", "Q4", "Z4"]:
                questions.append({
                    'clave': key,
                    'pregunta': f'Pregunta de ejemplo para {key} en {group_name}',
                    'respuesta': f'Respuesta de ejemplo para {key}'
                })
            sample[group_name] = questions
        
        self.questions_data = sample
        return sample
    
    def get_question(self, group: str, clave: str) -> Optional[Dict]:
        """
        Get a specific question by group and key
        
        Args:
            group: Group name (e.g., "Grupo 1")
            clave: Question key (e.g., "A1")
            
        Returns:
            Dictionary with 'clave', 'pregunta', 'respuesta' or None if not found
        """
        if group not in self.questions_data:
            return None
        
        # Search for matching clave (using Like behavior from VB6)
        for question in self.questions_data[group]:
            if clave in question['clave'] or question['clave'] in clave:
                return question
        
        return None
    
    def get_all_questions(self, group: str) -> List[Dict]:
        """Get all questions for a specific group"""
        return self.questions_data.get(group, [])
    
    def reload_from_excel(self):
        """Force reload from Excel file"""
        return self.load_data(force_reload=True)


# Convenience function for easy import
def load_questions(force_reload: bool = False) -> DataLoader:
    """Load and return a DataLoader instance"""
    loader = DataLoader()
    loader.load_data(force_reload=force_reload)
    return loader


if __name__ == "__main__":
    # Test the data loader
    print("Testing DataLoader...")
    loader = load_questions()
    
    for group in WORKSHEETS.keys():
        questions = loader.get_all_questions(group)
        print(f"\n{group}: {len(questions)} questions")
        if questions:
            print(f"  First question: {questions[0]['clave']} - {questions[0]['pregunta'][:50]}...")
