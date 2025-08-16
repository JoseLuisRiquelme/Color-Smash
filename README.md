# 🎨💥 Color Smash

A fast-paced, color-matching game built with **Godot 4**.  
Click the right colors, rack up points, and race against the clock! 🕹️

---

## 📸 Screenshots

| Gameplay | Target Color | Scoreboard |
|----------|--------------|------------|
| ![Gameplay Screenshot](docs/screenshot1.png) | ![Target UI](docs/screenshot2.png) | ![Scoreboard](docs/screenshot3.png) |

---

## 🧩 How to Play
1. A **target color** will be displayed at the top of the screen.
2. Blocks of different colors will fall from above.  
3. **Click** only the blocks that match the target color! 🎯
4. Earn **+1 point** for each correct click.
5. The timer is ticking… beat your high score before time runs out! ⏳

---

## 🛠️ Features

- 🖱️ Simple click-to-smash gameplay
- 🎨 Random color generation
- 🎯 Dynamic target color
- ⏱️ Real-time game timer
- 💥 Fun visual effects for correct clicks
- 🔄 Random rotation for falling blocks

---

## 🗂️ Project Structure

```plaintext
ColorSmash/
├── scenes/
│   ├── Main.tscn         # Main game scene
│   ├── UI.tscn           # HUD and interface
│   ├── ColorSpawner.tscn # Spawner logic
│   └── ColorBlock.tscn   # Falling block scene
├── scripts/
│   ├── Main.gd
│   ├── UI.gd
│   ├── ColorSpawner.gd
│   └── ColorBlock.gd
├── assets/
│   ├── sprites/
│   └── sounds/
└── README.md
