# SUBIBAJA - Team Score Board Game

Python port of the VB6 SUBIBAJA application using tkinter.

## Description

SUBIBAJA is an interactive scoreboard game for 4 teams. Each team can move up or down on a vertical scale ranging from -100 to +100 points. The game features:

- Visual scoreboard with 4 team columns
- Real-time score tracking with visual indicators (blue bars for positive scores, red bars for negative scores)
- Audio feedback for moves (positive and negative sounds)
- Keyboard-based navigation
- Session logging

## Requirements

- Python 3.6 or higher
- pygame (for audio playback)

## Installation

1. Install Python dependencies:
```bash
pip install -r requirements.txt
```

2. Ensure audio files are in the `assets` folder:
   - `afirmativo.wav` (positive move sound)
   - `negativo.wav` (negative move sound)

## Running the Application

### From Source
```bash
python main.py
```

Or on Windows, double-click `run.bat`

### Building Executable

To create a standalone Windows executable:

```bash
python build.py
```

This will:
1. Install PyInstaller if needed
2. Build SUBIBAJA.exe in the `dist` folder
3. Optionally create a portable package

The executable includes all dependencies and can run without Python installed.

## Controls

- **Number keys 1-4**: Select team (Equipo 1, 2, 3, or 4)
- **Up Arrow**: Move selected team up (+10 points)
- **Down Arrow**: Move selected team down (-10 points)
- **Escape**: Exit the application

## Game Rules

- Each team starts at 0 points
- Teams can move between -100 and +100 points
- Moving up increases score by 10 points (plays "afirmativo" sound)
- Moving down decreases score by 10 points (plays "negativo" sound)
- When a team reaches +100, "You Win" message appears
- When a team reaches -100, "You Lose" message appears
- All moves are logged to `logs/game_log.txt`

## File Structure

```
py_subibaja/
├── main.py              # Main application and UI
├── game_logic.py        # Game state and scoring logic
├── audio_manager.py     # Audio playback handling
├── logger.py            # Session logging
├── requirements.txt     # Python dependencies
├── README.md            # This file
├── run.bat             # Windows launcher script
├── assets/             # Audio and image files
│   ├── afirmativo.wav
│   └── negativo.wav
└── logs/               # Game session logs (auto-created)
    └── game_log.txt
```

## Differences from VB6 Version

The Python version maintains the core functionality of the VB6 original while making some improvements:

1. **Cross-platform**: Runs on Windows, Linux, and macOS (VB6 was Windows-only)
2. **Configurable paths**: Logs are stored in the application directory instead of hardcoded `c:\SUBIBAJA\`
3. **Modern architecture**: Separated concerns (UI, logic, audio, logging)
4. **Simplified graphics**: Uses tkinter canvas instead of embedded images from .frx files
5. **Number key selection**: Added 1-4 keys to quickly switch between teams

## Troubleshooting

**No audio?**
- Ensure pygame is installed: `pip install pygame`
- Check that WAV files exist in the `assets` folder
- Audio will be disabled automatically if pygame is not available

**Application won't start?**
- Verify Python 3.6+ is installed
- Install required dependencies: `pip install -r requirements.txt`

## License

Ported from original VB6 SUBIBAJA application.
