
# ⚔ Jac RPG Game

A *text adventure RPG* built using the *Jac programming language*.  
You explore rooms, fight enemies, heal with potions, and try to survive long enough to claim the *Treasure*.  

---

## 🚀 Installation

1. *Install Jac* in a virtual environment (recommended):

```bash
sudo apt install python3-venv -y
python3 -m venv jacenv
source jacenv/bin/activate
pip install jac

2. Clone this project (or download files):



git clone https://github.com/<your-username>/jac-rpg.git
cd jac-rpg


---

▶ Run the Game

Inside the project folder, run:

source jacenv/bin/activate   # activate your venv
jac run rpg_game.jac -walk Player


---

🎮 Commands in Game

help → show available commands

look → describe the current room

move("north") / move("east") → move around the map

pickup → collect items (Potions or Treasure)

fight → fight enemies (lose HP if hit)

heal → use Potion (+30 HP)

status → check inventory and health

quit → exit the game



---

🏆 Goal of the Game

Defeat enemies guarding the rooms

Survive by using Potions to heal

Collect the Treasure from the final room

Win the game 🎉



---

📂 Project Structure

jac-rpg/
│
├── rpg_game.jac     # Main Jac game file
├── README.md        # Project description & instructions
└── .gitignore       # Ignore unnecessary files


---

💡 This project is beginner-friendly and shows how Jac can be used to build interactive AI-driven text games.
