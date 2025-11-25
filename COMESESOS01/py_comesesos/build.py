# Build script for creating Windows executable
# Run: python build.py

import os
import subprocess
import sys
from pathlib import Path

def build_executable():
    """Build the ComeSesos executable using PyInstaller"""
    
    print("=" * 60)
    print("ComeSesos - Build Script")
    print("=" * 60)
    
    # Check if PyInstaller is installed
    try:
        import PyInstaller
        print("✓ PyInstaller found")
    except ImportError:
        print("✗ PyInstaller not found")
        print("\nInstalling PyInstaller...")
        subprocess.check_call([sys.executable, "-m", "pip", "install", "pyinstaller"])
        print("✓ PyInstaller installed")
    
    # Check if spec file exists
    spec_file = Path("ComeSesos.spec")
    if not spec_file.exists():
        print(f"✗ Spec file not found: {spec_file}")
        return False
    
    print(f"✓ Spec file found: {spec_file}")
    
    # Run PyInstaller
    print("\nBuilding executable...")
    print("-" * 60)
    
    try:
        subprocess.check_call([
            sys.executable,
            "-m", "PyInstaller",
            "--clean",
            str(spec_file)
        ])
        
        print("-" * 60)
        print("\n✓ Build successful!")
        print(f"\nExecutable location: dist\\ComeSesos.exe")
        print("\nYou can now distribute the executable.")
        print("Make sure to include:")
        print("  - comesesos01.xls (in same folder as exe)")
        print("  - tictac.wav (optional)")
        print("  - Musica-Abrir.wav (optional)")
        
        return True
        
    except subprocess.CalledProcessError as e:
        print(f"\n✗ Build failed: {e}")
        return False

if __name__ == "__main__":
    success = build_executable()
    sys.exit(0 if success else 1)
