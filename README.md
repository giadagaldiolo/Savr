# Game Title: Reduce Food Waste 🍴💡

## Game Description
**"Reduce Food Waste"** is an educational game that raises awareness about food management at home. The goal of the game is to help the player avoid food waste by using ingredients that are about to expire to make delicious recipes before it's too late. Each level features a set of ingredients in the fridge with expiration dates and extra ingredients on the shelf that don't expire. The player must correctly combine the ingredients to complete the recipes while keeping track of expiration times.

## Key Features
1.   **Drag and Drop:** The player must drag the ingredients into the pot and click "Cook" to complete the recipe.
2.   **Levels with increasing challenges:** Each level introduces new ingredients and recipes, with increasing difficulty and expiration times.
3.   **Recipe Memory:** In some levels, the player must remember previous recipes and apply them to complete new challenges.
4.   **Time Management:** Ingredients in the fridge have expiration times and need to be used before they expire.
5.   **Point System Based on Waste Reduction:**  
   - To pass a level, players need **12 points**, in line with the **Sustainable Development Goals 12**.  
   - Points are **evenly distributed** across the number of recipes required in the level.  
   - Players lose **1 point** for each **wrong recipe** and **1 point** for every **extra ingredient** used unnecessarily.
6. **Extra Ingredients:** Unnecessary ingredients are added to increase difficulty.
7. **Authentication:** Tracks player progress, scores, and unlocked levels across sessions.
8. **Recipe Collection:** Discovered recipes are saved, allowing players to reuse them in later levels or try them at home.
9. **Educational Purpose:** The game promotes awareness of food waste and encourages creativity in ingredient usage.


---

## Required software and tools
- **Git**: [Git](https://git-scm.com/) - Version control system for source code management.
- **Godot Engine 4.4.1**: [Godot Engine 4.4.1](https://godotengine.org/) - Game engine used for development.
- **Appwrite**: [Appwrite](https://appwrite.io/) – Backend server for authentication, database, and cloud storage.
- **Visual Studio Code**: [Visual Studio Code](https://code.visualstudio.com/) - Code editor for editing .json files, scripts, and other text-based files.
- **Node.js**: [Node.js](https://nodejs.org/) - For dependency management and running local servers.
- **npm**: [npm](https://www.npmjs.com/) - Package manager for JavaScript libraries.
- **Postman**: [Postman](https://www.postman.com/) - Ptional, tool for testing and debugging Appwrite APIs.

---

## Third-Party Code and Resources
- **Sprites and Graphics**: Stylized sprites of ingredients, pots, and kitchen environments created by the authors using open-source tools.
- **Font: Mint Dayz** Source: [DaFont](https://www.dafont.com/) This font license is FREE for PERSONAL USE
- **Font: Segoe UI Emoji** Source: [FontYukle](https://www.fontyukle.net/) This font license is FREE for PERSONAL USE
- **Font: UD Digi Kyokasho N-B Font** Source: [Free Font Download](https://www.freefontdownload.org/en) The typeface can only be downloaded for personal use at no cost, and commercial use is prohibited.
- **Audio: Happy Day by Aylex** Source: [Free to Use](https://freetouse.com/music](https://freetouse.com/music/aylex/happy-day) Copyright Free Music for Video
- **Audio: Player losing or failing, Completion of a level** Source: [Mixkit](https://mixkit.co/free-sound-effects/game/) Items under the Mixkit Sound Effects Free License can be used in commercial and non-commercial projects for free.
- **Audio: different tones** Source: [Interface SFX Pack](https://obsydianx.itch.io/interface-sfx-pack-1) CC0 licensed

---

## Folder and File Structure
```
├───assets                     # Contains game media resources
│   ├───font                   # Fonts used in the game's UI
│   ├───foods                  # Sprites for ingredients (e.g., tomato, pasta, etc.)
│   ├───otherAssets            # Other images or visual elements (e.g., background, buttons)
│   └───sounds                 # Sound effects used in the game (e.g., confirmation sounds, error sounds)
├───data                       # Game data files
│   ├───levels_data_json       # JSON files containing level configurations (available ingredients, recipes)
│   ├───foods.json             # JSON files containing ingredient details (spawn location, timer, etc.)
│   └───recipes.json           # JSON files containing recipes information (recipe composition)
├───export
│   └───web                    # Exported build of the game for the web
├───localization               # Translation files to support multiple languages
│   ├───Cartel1.CSV            # CSV file that holds the key-value pairs for text strings. Each row maps a unique key to its translations in different languages.
│   ├───Cartel1.en.translation # English translation file.
│   └───Cartel1.it.translation # Italian translation file
├───resources                  # Resources generated at runtime or precompiled
│   ├───foods                  # .tres files for ingredients 
│   └───recipes                # .tres files for recipes
├───scenes                     # Godot scenes (e.g., levels, menus, popups, etc.)
└───scripts                    # GDScript files handling the game's logic
```

Dependencies:
- **Godot Engine**: Used for game development and scripting with GDScript.
- **JavaScript**: Used for the web export of the game and for interacting with web APIs.
- **HTML**: For the structure and layout of the web-based user interface (UI) and documentation.

---

## Setting up Cloud or Online Services
### Appwrite Configuration

1. **Create an Appwrite account**: visit [Appwrite](https://appwrite.io/)'s website and sign up for an account if you don't already have one.
2. **Create a new project**: after logging into your Appwrite dashboard, click on the "Create New Project" button. Give your project a name and note down the Project ID for later use.
3. **Set up the Appwrite Database**:
   - In the Appwrite dashboard, go to the "Database" section and create a new database.
   - Create a collection in the database for storing your game data.
   - Note down the Database ID and Collection ID.
4. **Create an API Key**:
   - In the project, navigate to the Settings section.
   - Under API Keys, click Create API Key.
   - Set permissions (Database Read/Write, File Read/Write)
   - Copy the API key once it's created.
4. **Configure your Godot project**: Set the Appwrite configuration (URL, Project ID, Database ID, Collection ID, API Key) in the `AppwriteConst.gd` file within the Godot project.

---

## Database Setup Guide
### Appwrite Database Setup

1. **Create Collections**:
   - **Player Data**: Fields:
     - `id` (String)
     - `score` (Array of floats)
     - `level_locked` (Array of booleans)
     - `discovered_recipes` (Array of Strings)

2. **Set Permissions**:
   - Configure **read**, **write**, **create** and **update** permissions to ensure only authorized users can access or modify data.
  
---

## Build, deploy, and run commands
1. **Clone the repository**:
   ```bash
   git clone https://github.com/supsi-cs-student-projects/C4110Z.1-2025-Team-6.git
   cd your-project
2. **Build and Run**: You can run the project directly from the Godot Editor or export it as a standalone application for web or desktop.
   - ### Running from the Godot Editor
      1. Open the project in **Godot 4.4.1** and set up the Appwrite configuration in the AppwriteConst.gd script.
      2. Click the **Play** button to run the game.
      3. **Important**: Run the game once from the editor before exporting. This is necessary because the game generates `.tres` files (resource files) at runtime, and these cannot be created directly in the `res://` folder during an export. Running it once ensures all required resources are generated and stored correctly.

   - ### Exporting for Web
      1. Go to **Project > Export**.
      2. Add a new preset for **HTML5**.
      3. In the export options make sure to **enable "experimental keyboard"** support to allow input from mobile devices.
      4. Export the project to the `export/web` directory.
      5. Upload the contents of the `export/web` folder to your chosen hosting platform (e.g., GitHub Pages).
      6. After exporting, open the `index.html` file in your browser or navigate to the hosted URL to play the game online.

---

## Brief user manual
1. **Launch the Game**: Open the game via Godot or the exported version for web/desktop/mobile.
2. **Log in**: Log in using your credentials or sign up for a new account.
3. **Gameplay**:
   - Drag ingredients into the pot and press Cook to complete the recipe.
   - Use the correct ingredients to avoid penalties. The game will track your score and progress.
   - Complete recipes before ingredients expire to gain points.
4. **Track Progress**: The game saves your score, unlocked levels, and recipe progress automatically.
   
---

## Development
- Game Engine: Godot Engine
- Programming Language: GDScript 
- Graphics: 2D
- Platforms: Windows, macOS, Linux

--- 

## Authors
- Maddie Reardon
- Max Lancaster
- Colin Rooney
- Tanush Sanjay
- Giada Galdiolo
- Alessandro Mastroianni
