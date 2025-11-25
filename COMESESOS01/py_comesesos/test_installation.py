#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Test script to verify ComeSesos installation
Run this to check if all dependencies are working
"""

import sys
from pathlib import Path

def test_imports():
    """Test that all required modules can be imported"""
    print("Testing module imports...")
    print("-" * 60)
    
    tests = [
        ("tkinter", "Tkinter (GUI)"),
        ("pygame", "Pygame (Audio)"),
        ("pandas", "Pandas (Data)"),
        ("openpyxl", "OpenPyXL (Excel)"),
        ("PIL", "Pillow (Images)"),
        ("json", "JSON (Standard)"),
    ]
    
    all_ok = True
    for module, name in tests:
        try:
            __import__(module)
            print(f"✓ {name:20} - OK")
        except ImportError as e:
            print(f"✗ {name:20} - FAILED: {e}")
            all_ok = False
    
    return all_ok

def test_files():
    """Test that core files exist"""
    print("\n\nTesting core files...")
    print("-" * 60)
    
    required_files = [
        "main.py",
        "game_board.py",
        "question_dialog.py",
        "data_loader.py",
        "audio_manager.py",
        "config.py",
        "requirements.txt",
    ]
    
    all_ok = True
    for filename in required_files:
        path = Path(filename)
        if path.exists():
            print(f"✓ {filename:25} - Found")
        else:
            print(f"✗ {filename:25} - MISSING")
            all_ok = False
    
    return all_ok

def test_directories():
    """Test that directories exist"""
    print("\n\nTesting directories...")
    print("-" * 60)
    
    dirs = ["data", "cache", "audio", "images"]
    
    for dirname in dirs:
        path = Path(dirname)
        if path.exists():
            print(f"✓ {dirname:15} - Exists")
        else:
            print(f"⚠ {dirname:15} - Missing (will be created)")
    
    return True

def test_config():
    """Test configuration loading"""
    print("\n\nTesting configuration...")
    print("-" * 60)
    
    try:
        import config
        print(f"✓ Config loaded")
        print(f"  - Timer: {config.DEFAULT_TIMER_SECONDS} seconds")
        print(f"  - Categories: {', '.join(config.CATEGORIES)}")
        print(f"  - Worksheets: {len(config.WORKSHEETS)} groups")
        return True
    except Exception as e:
        print(f"✗ Config failed: {e}")
        return False

def test_data_loader():
    """Test data loader"""
    print("\n\nTesting data loader...")
    print("-" * 60)
    
    try:
        from data_loader import load_questions
        loader = load_questions()
        
        for group in ["Grupo 1", "Grupo 2", "Grupo 3", "Final"]:
            questions = loader.get_all_questions(group)
            print(f"✓ {group:10} - {len(questions)} questions")
        
        return True
    except Exception as e:
        print(f"✗ Data loader failed: {e}")
        return False

def test_audio():
    """Test audio system"""
    print("\n\nTesting audio system...")
    print("-" * 60)
    
    try:
        from audio_manager import get_audio_manager
        audio = get_audio_manager()
        
        if audio.initialized:
            print(f"✓ Audio system initialized")
            if audio.timer_sound:
                print(f"✓ Timer sound loaded")
            else:
                print(f"⚠ Timer sound not found (optional)")
            
            if audio.answer_sound:
                print(f"✓ Answer sound loaded")
            else:
                print(f"⚠ Answer sound not found (optional)")
        else:
            print(f"⚠ Audio system not initialized (optional)")
        
        return True
    except Exception as e:
        print(f"✗ Audio test failed: {e}")
        return False

def main():
    """Run all tests"""
    print("=" * 60)
    print("ComeSesos - Installation Test")
    print("=" * 60)
    print()
    
    results = []
    
    results.append(("Module Imports", test_imports()))
    results.append(("Core Files", test_files()))
    results.append(("Directories", test_directories()))
    results.append(("Configuration", test_config()))
    results.append(("Data Loader", test_data_loader()))
    results.append(("Audio System", test_audio()))
    
    print("\n\n" + "=" * 60)
    print("TEST SUMMARY")
    print("=" * 60)
    
    for test_name, result in results:
        status = "✓ PASS" if result else "✗ FAIL"
        print(f"{test_name:20} - {status}")
    
    all_passed = all(result for _, result in results)
    
    print("\n" + "=" * 60)
    if all_passed:
        print("✓ ALL TESTS PASSED!")
        print("\nYou can now run the application:")
        print("  python main.py")
    else:
        print("⚠ SOME TESTS FAILED")
        print("\nPlease check the errors above.")
        print("Try installing dependencies:")
        print("  pip install -r requirements.txt")
    print("=" * 60)
    
    return 0 if all_passed else 1

if __name__ == "__main__":
    sys.exit(main())
