class_name CardDatabase

const FIGHTER = "fighter"
const SHIP = "ship"
const ELITE = "elite"

# CARDS prototype
# "": {"cost": , "attack": , "health": , "type": , description": ""}

const CARDS = {
	"The Milano": {"cost": 1, "attack": 2, "health": 4, "type": SHIP,
		"description": "Infamous spaceship of the Guardians of the Galaxy."},
	"Thanos": {"cost": 5, "attack": 10, "health": 6, "type": ELITE,
		"description": "The Mad Titan, wielder of the infinity gauntlet."},
	"Darth Vader": {"cost": 3, "attack": 5, "health": 7, "type": FIGHTER,
		"description": "One of the strongest Sith Lord duelists ever."},
}
