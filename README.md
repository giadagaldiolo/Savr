# Savr. Save food. Make Meals 🍴💡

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

## Screenshots

Below are a few screenshots that showcase the main features of the game:

### 📋 Discovered Recipes
The "Discovered Recipes" screen shows which recipes the player has unlocked. These can be reused in later levels or even tried at home.

![Discovered Recipes](assetsREADME/discoveredRecipes.png)

---

### 🧪 Level Example
A sample gameplay level where the player must correctly combine ingredients before they expire in order to score points and reduce waste.

![Level](assetsREADME/level.png)

---

### 🔐 Login Interface
The login screen allows players to sign in and keep track of their progress, scores, and unlocked levels across sessions.

![Login](assetsREADME/login.png)

---

## Required software and tools
- **Git**: [Git](https://git-scm.com/) - Version control system for source code management.
- **Godot Engine 4.4.1**: [Godot Engine 4.4.1](https://godotengine.org/) - Game engine used for development.
- **Appwrite**: [Appwrite](https://appwrite.io/) – Backend server for authentication, database, and cloud storage.
- **Visual Studio Code**: [Visual Studio Code](https://code.visualstudio.com/) – Code editor for editing .json files, scripts, and other text-based files.
- **Node.js**: [Node.js](https://nodejs.org/) - For dependency management and running local servers.
- **npm**: [npm](https://www.npmjs.com/) - Package manager for JavaScript libraries.
- **Postman**: [Postman](https://www.postman.com/) - Optional, tool for testing and debugging Appwrite APIs.

---

## Third-Party Code and Resources
- **Sprites and Graphics**: Stylized sprites of ingredients, pots, and kitchen environments created by the authors using open-source tools.
- **Fonts**:
   - **Mint Dayz** [DaFont](https://www.dafont.com/) - This font license is FREE for PERSONAL USE
   - **Segoe UI Emoji** [FontYukle](https://www.fontyukle.net/) - This font license is FREE for PERSONAL USE
   - **UD Digi Kyokasho N-B Font** [Free Font Download](https://www.freefontdownload.org/en) - The typeface can only be downloaded for personal use at no cost, and commercial use is prohibited.
- **Audio**:
   - **Happy Day by Aylex** [Free to Use](https://freetouse.com/music](https://freetouse.com/music/aylex/happy-day) - Copyright Free Music for Video
   - **Player losing or failing, Completion of a level** [Mixkit](https://mixkit.co/free-sound-effects/game/) - Items under the Mixkit Sound Effects Free License can be used in commercial and non-commercial projects for free.
   - **Different tones** [Interface SFX Pack](https://obsydianx.itch.io/interface-sfx-pack-1) - CC0 licensed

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

## How to add new levels
### 1. **Create a New Level JSON File**:
- Navigate to the `res://data/levels_data_json` folder and create a new file named `level_<level_number>.json`, where `<level_number>` is the number of the level you're adding (e.g., `level_1.json`).
- The structure of the new level JSON file should be as follows:

```json
{
  "initial_foods": [
    "res://resources/foods/eggs.tres",
    "res://resources/foods/flour.tres",
    "res://resources/foods/milk.tres"
  ],
  "required_recipes": [
    "res://resources/recipes/pasta.tres",
    "res://resources/recipes/omelette.tres"
  ]
}
```
- The initial_foods array defines the foods available in the fridge or shelf at the start of the level.
- The required_recipes array lists the recipes the player needs to make to complete the level.

  
### 2. **Add New Foods (if applicable)**:
- If you're using new foods in the level, add them to the res://data/foods file.
- The structure for a new food item is:

```json
{
  "food_name": "YOGURT",
  "texture": "res://assets/foods/yogurt.png",
  "spawn_location": "FRIDGE",
  "output": "res://resources/foods/yogurt.tres",
  "expiration_time": 25.0
}
```
- Make sure to update the food_name, texture, spawn_location (either FRIDGE or PANTRY), output, and expiration_time (float number) accordingly.
- Add the Corresponding Food Image:
   - Add the image used in the texture field (e.g., yogurt.png) to the folder res://assets/foods/.
   - The image should have a transparent background and a resolution consistent with other food icons


### 3. **Add New Recipes (if applicable)**:
- If you're using new recipes in the level, add them to the res://data/recipes file.
- The structure for a new recipe is:
 ```json
{
  "recipe_name": "PEAR_STRAWBERRY_JAM",
  "ingredients": [
    "res://resources/foods/pear.tres",
    "res://resources/foods/strawberry.tres",
    "res://resources/foods/sugar.tres"
  ],
  "output": "res://resources/recipes/pearAndStrawberryJam.tres"
}
```
- Make sure to update the recipe_name, ingredients, and output accordingly.


### 4. **Ensure File Name Consistency**: 
Ensure that the output of the food and recipe items (e.g., yoghurt.tres or pearAndStrawberryJam.tres) match the filenames used in the level JSON.

   
### 5. **Add Translations for Foods and Recipes**:
- To add translations for the foods and recipes, open the res://localization/Cartel1.CSV file.
- Add the translations for both foods and recipes in the following format:

```cvs
,en,it
YOGURT,Yogurt,Yogurt
PEAR_STRAWBERRY_JAM,Pear and Strawberry Jam,Marmellata di Pera e Fragola
```
- Ensure the first column matches the food_name and recipe_name in the game files.


### 6. **Testing and Validation**:
- Once all changes have been made, test the new level to ensure all food, recipes, and translations load correctly.
- Make sure the player can interact with the ingredients, cook the recipes, and complete the level successfully.

---

## Brief user manual
### First steps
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
