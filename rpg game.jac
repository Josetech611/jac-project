# rpg_game.jac
node Room {
    has name;
    has desc;
    has item = "";
    has enemy = "";
    has enemy_hp = 0;

    can describe {
        std.out("\n📍 " + name + ": " + desc);
        if (item != "") {
            std.out("You see a " + item + " here.");
        }
        if (enemy != "") {
            std.out("⚔ Enemy spotted: " + enemy + " (HP: " + str(enemy_hp) + ")");
        }
    }
}

edge Path {
    has direction;
}

walker Player {
    has inventory = [];
    has health = 100;
    has attack = 40;

    start {
        std.out("🎮 Jac RPG - AI Player");
        std.out("Commands: help, look, pickup, move(\"north\"), move(\"east\"), fight, heal, status, quit");
        here.describe();
    }

    can help {
        std.out("Commands: help, look, pickup, move(\"north\"), move(\"east\"), fight, heal, status, quit");
    }

    can look {
        here.describe();
    }

    can move(dir: str) {
        # move along a Path with matching direction
        take-->Path where direction == dir;
        here.describe();
    }

    can pickup {
        if (here.item != "") {
            std.out("✅ You picked up " + here.item);
            inventory.append(here.item);
            if (here.item == "Treasure") {
                std.out("\n🏆 You picked up the Treasure — YOU WIN!");
                stop;
            }
            here.item = "";
        } else {
            std.out("❌ Nothing to pick up.");
        }
    }

    can heal {
        if ("Potion" in inventory) {
            health = health + 30;
            inventory.remove("Potion");
            if (health > 100) { health = 100; }
            std.out("💊 You used a Potion. Health = " + str(health));
        } else {
            std.out("❌ No Potion in inventory.");
        }
    }

    can fight {
        if (here.enemy == "") {
            std.out("❌ No enemy here.");
        } else {
            std.out("⚔ You attack " + here.enemy + " for " + str(attack) + " damage.");
            here.enemy_hp = here.enemy_hp - attack;
            if (here.enemy_hp <= 0) {
                std.out("🏆 You defeated " + here.enemy + "!");
                # enemy may drop a potion sometimes (simple rule)
                here.item = "Potion";
                std.out("The enemy dropped a Potion.");
                here.enemy = "";
                here.enemy_hp = 0;
            } else {
                std.out("The enemy has " + str(here.enemy_hp) + " HP left.");
                # enemy counterattacks
                has int enemy_attack = 20;
                health = health - enemy_attack;
                std.out("💥 " + here.enemy + " hits you for " + str(enemy_attack) + " damage. Health = " + str(health));
                if (health <= 0) {
                    std.out("💀 You were defeated... Game Over.");
                    stop;
                }
            }
        }
    }

    can status {
        std.out("🎒 Inventory: " + str(inventory));
        std.out("❤ Health: " + str(health));
    }

    can quit {
        std.out("Goodbye!");
        stop;
    }
}

graph world {
    has entrance: Room(name="Entrance", desc="A cave with flickering torches.", item="Potion", enemy="Goblin", enemy_hp=30);
    has hall: Room(name="Hall", desc="A long corridor filled with traps.", item="", enemy="", enemy_hp=0);
    has treasure: Room(name="Treasure Room", desc="A golden chamber filled with riches!", item="Treasure", enemy="Guardian", enemy_hp=60);

    entrance -[Path(direction="north")]-> hall;
    hall -[Path(direction="east")]-> treasure;
}