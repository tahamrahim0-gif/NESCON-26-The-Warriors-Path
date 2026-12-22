# The Warrior’s Path · NESCON 26

Built for **NESCON 2026** with **C++17** and **raylib**, The Warrior’s Path is a top-down action RPG. Follow the orange roads through town, uncover the map as you travel, and switch between four swords to fight your way to the Stone Golem.

![Exploring the village in The Warrior’s Path](docs/screenshots/village.png)

## Gameplay

Select **Start** and press **Enter**. Press **Space** to skip the opening movie. Follow the road past the houses and scroll down to see more of the route. The minimap fills in as you explore. Try switching to the fire sword with **3** and pressing **J** to swing.

| Main menu | Fire sword |
| --- | --- |
| ![Main menu](docs/screenshots/menu.png) | ![Fire sword attack](docs/screenshots/fire.png) |

## Build and play

Download and extract the [source ZIP](https://github.com/tahamrahim0-gif/NESCON-26-The-Warriors-Path/archive/refs/heads/main.zip) or clone the repository. The executable is named `PathExplorer`.

```sh
git clone https://github.com/tahamrahim0-gif/NESCON-26-The-Warriors-Path.git
cd NESCON-26-The-Warriors-Path
```

### Windows

1. Install [MSYS2](https://www.msys2.org/) in its default location.
2. Open **MSYS2 UCRT64** and install the build tools and raylib.

   ```sh
   pacman -S --needed git mingw-w64-ucrt-x86_64-gcc mingw-w64-ucrt-x86_64-cmake mingw-w64-ucrt-x86_64-ninja mingw-w64-ucrt-x86_64-raylib
   ```

3. Extract the project and double-click **run.bat**. The first run compiles the game and copies the assets into `build_game`.

### Linux

Install a C++17 compiler, CMake, Git and the [raylib Linux dependencies](https://github.com/raysan5/raylib/wiki/Working-on-GNU-Linux). From the project root run

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
cd build
./PathExplorer
```

CMake fetches raylib 5.5 if it cannot find a compatible installation. Keep the asset folders alongside the executable. If you see missing textures after changing assets, rebuild with `--clean-first`.

## Controls

| Action | Input |
| --- | --- |
| Move and sprint | WASD or arrows, hold Shift to run |
| Change zoom | Mouse wheel |
| Select base, shadow, fire or time sword | 1, 2, 3, 4 |
| Swing | J, O or Space |
| Fire a shadow bolt | Q or right click |
| Stop time | T |
| Interact near a door or portal | E |
| Adjust vision radius | [ or ] |
| Show walkable paths | F1 |
| Cycle fog, toggle minimap, toggle HUD | F2, F3, F4 |
| Mute or change music volume | M, F5, F6 |

## How movement works

The game reads the map image and identifies road pixels by color. It also finds places where roofs hide a stretch of road. The player can pass behind those buildings while the roof stays in front. Press **F1** to inspect the result. Green marks open paths and magenta marks hidden sections.

![Walkable path overlay in the village](docs/screenshots/paths.png)

The game loop, map processing and combat live in [main.cpp](src/main.cpp). [MainMenu.hpp](src/MainMenu.hpp) handles the menu and settings. The opening movie uses [pl_mpeg](src/pl_mpeg.h). Local settings are stored in `settings.cfg`.
