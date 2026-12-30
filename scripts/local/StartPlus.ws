exec function StartPlus() {
	var wp : W3PlayerWitcher;
	var exp, prevLvl, currLvl : int;

	var recipes: array<name>;
	var addedCount, skippedCount, invalidCount : int;
	
    // Gatekeeper   
    //if (FactsQuerySum("GotTheShit") > 0) {
    //    return;
    //}

	// Level 100
    wp = GetWitcherPlayer();
	prevLvl = wp.GetLevel();
	currLvl = wp.GetLevel();
		
	while(currLvl < 100)
	{
		exp = wp.GetTotalExpForNextLevel() - wp.GetPointsTotal(EExperiencePoint);
		wp.AddPoints(EExperiencePoint, exp, false);
		currLvl = wp.GetLevel();
		
		if(prevLvl == currLvl)
			break;				
		
		prevLvl = currLvl;
	}	

    // 5000 Gold
    wp.AddMoney(5000);

    // Recipes 
    // Mutagens (decoctions?)
	recipes.PushBack('Recipe for Mutagen 1');
	recipes.PushBack('Recipe for Mutagen 2');
	recipes.PushBack('Recipe for Mutagen 3');
	recipes.PushBack('Recipe for Mutagen 4');
	recipes.PushBack('Recipe for Mutagen 5');
	recipes.PushBack('Recipe for Mutagen 6');
	recipes.PushBack('Recipe for Mutagen 7');
	recipes.PushBack('Recipe for Mutagen 8');
	recipes.PushBack('Recipe for Mutagen 9');
	recipes.PushBack('Recipe for Mutagen 10');
	recipes.PushBack('Recipe for Mutagen 11');
	recipes.PushBack('Recipe for Mutagen 12');
	recipes.PushBack('Recipe for Mutagen 13');
	recipes.PushBack('Recipe for Mutagen 14');
	recipes.PushBack('Recipe for Mutagen 15');
	recipes.PushBack('Recipe for Mutagen 16');
	recipes.PushBack('Recipe for Mutagen 17');
	recipes.PushBack('Recipe for Mutagen 18');
	recipes.PushBack('Recipe for Mutagen 19');
	recipes.PushBack('Recipe for Mutagen 20');
	recipes.PushBack('Recipe for Mutagen 21');
	recipes.PushBack('Recipe for Mutagen 22');
	recipes.PushBack('Recipe for Mutagen 23');
	recipes.PushBack('Recipe for Mutagen 24');
	recipes.PushBack('Recipe for Mutagen 25');
	recipes.PushBack('Recipe for Mutagen 26');
	recipes.PushBack('Recipe for Mutagen 27');
	recipes.PushBack('Recipe for Mutagen 28');

	recipes.PushBack('Recipe Lesser Mutagen Red to Blue');
	recipes.PushBack('Recipe Lesser Mutagen Red to Green');
	recipes.PushBack('Recipe Lesser Mutagen Blue to Red');
	recipes.PushBack('Recipe Lesser Mutagen Blue to Green');
	recipes.PushBack('Recipe Lesser Mutagen Green to Red');
	recipes.PushBack('Recipe Lesser Mutagen Green to Blue');
	recipes.PushBack('Recipe Mutagen Red to Blue');
	recipes.PushBack('Recipe Mutagen Red to Green');
	recipes.PushBack('Recipe Mutagen Blue to Red');
	recipes.PushBack('Recipe Mutagen Blue to Green');
	recipes.PushBack('Recipe Mutagen Green to Red');
	recipes.PushBack('Recipe Mutagen Green to Blue');
	recipes.PushBack('Recipe Greater Mutagen Red to Blue');
	recipes.PushBack('Recipe Greater Mutagen Red to Green');
	recipes.PushBack('Recipe Greater Mutagen Blue to Red');
	recipes.PushBack('Recipe Greater Mutagen Blue to Green');
	recipes.PushBack('Recipe Greater Mutagen Green to Red');
	recipes.PushBack('Recipe Greater Mutagen Green to Blue');

    // Oils
	recipes.PushBack('Recipe for Beast Oil 1');
	recipes.PushBack('Recipe for Beast Oil 2');
	recipes.PushBack('Recipe for Beast Oil 3');
	recipes.PushBack('Recipe for Cursed Oil 1');
	recipes.PushBack('Recipe for Cursed Oil 2');
	recipes.PushBack('Recipe for Cursed Oil 3');
	recipes.PushBack('Recipe for Hanged Man Venom 1');
	recipes.PushBack('Recipe for Hanged Man Venom 2');
	recipes.PushBack('Recipe for Hanged Man Venom 3');
	recipes.PushBack('Recipe for Hybrid Oil 1');
	recipes.PushBack('Recipe for Hybrid Oil 2');
	recipes.PushBack('Recipe for Hybrid Oil 3');
	recipes.PushBack('Recipe for Insectoid Oil 1');
	recipes.PushBack('Recipe for Insectoid Oil 2');
	recipes.PushBack('Recipe for Insectoid Oil 3');
	recipes.PushBack('Recipe for Magicals Oil 1');
	recipes.PushBack('Recipe for Magicals Oil 2');
	recipes.PushBack('Recipe for Magicals Oil 3');
	recipes.PushBack('Recipe for Necrophage Oil 1');
	recipes.PushBack('Recipe for Necrophage Oil 2');
	recipes.PushBack('Recipe for Necrophage Oil 3');
	recipes.PushBack('Recipe for Specter Oil 1');
	recipes.PushBack('Recipe for Specter Oil 2');
	recipes.PushBack('Recipe for Specter Oil 3');
	recipes.PushBack('Recipe for Vampire Oil 1');
	recipes.PushBack('Recipe for Vampire Oil 2');
	recipes.PushBack('Recipe for Vampire Oil 3');
	recipes.PushBack('Recipe for Ogre Oil 1');
	recipes.PushBack('Recipe for Ogre Oil 2');
	recipes.PushBack('Recipe for Ogre Oil 3');
	recipes.PushBack('Recipe for Relic Oil 1');
	recipes.PushBack('Recipe for Relic Oil 2');
	recipes.PushBack('Recipe for Relic Oil 3');

	recipes.PushBack('Recipe for Draconide Oil 1');  // test
	recipes.PushBack('Recipe for Draconide Oil 2');
	recipes.PushBack('Recipe for Draconide Oil 3');
	recipes.PushBack('Recipe for Anthropomorph Oil 1');
	recipes.PushBack('Recipe for Anthropomorph Oil 2');
	recipes.PushBack('Recipe for Anthropomorph Oil 3');

    // Bombs
	recipes.PushBack('Recipe for Dancing Star 1');
	recipes.PushBack('Recipe for Dancing Star 2');
	recipes.PushBack('Recipe for Dancing Star 3');
	recipes.PushBack('Recipe for Devils Puffball 1');
	recipes.PushBack('Recipe for Devils Puffball 2');
	recipes.PushBack('Recipe for Devils Puffball 3');
	recipes.PushBack('Recipe for Dwimeritum Bomb 1'); // Changed from Dimeritum - check success
	recipes.PushBack('Recipe for Dwimeritum Bomb 2');
	recipes.PushBack('Recipe for Dwimeritum Bomb 3');
	recipes.PushBack('Recipe for Dragons Dream 1');
	recipes.PushBack('Recipe for Dragons Dream 2');
	recipes.PushBack('Recipe for Dragons Dream 3');
	recipes.PushBack('Recipe for Grapeshot 1');
	recipes.PushBack('Recipe for Grapeshot 2');
	recipes.PushBack('Recipe for Grapeshot 3');
	recipes.PushBack('Recipe for Samum 1');
	recipes.PushBack('Recipe for Samum 2');
	recipes.PushBack('Recipe for Samum 3');
	recipes.PushBack('Recipe for Silver Dust Bomb 1');
	recipes.PushBack('Recipe for Silver Dust Bomb 2');
	recipes.PushBack('Recipe for Silver Dust Bomb 3');
	recipes.PushBack('Recipe for White Frost 1');
	recipes.PushBack('Recipe for White Frost 2');
	recipes.PushBack('Recipe for White Frost 3');

    // Potions
	recipes.PushBack('Recipe for Black Blood 1');
	recipes.PushBack('Recipe for Black Blood 2');
	recipes.PushBack('Recipe for Black Blood 3');
	recipes.PushBack('Recipe for Blizzard 1');
	recipes.PushBack('Recipe for Blizzard 2');
	recipes.PushBack('Recipe for Blizzard 3');
	recipes.PushBack('Recipe for Cat 1');
	recipes.PushBack('Recipe for Cat 2');
	recipes.PushBack('Recipe for Cat 3');
	recipes.PushBack('Recipe for Czart Lure');
	recipes.PushBack('Recipe for Bear Pheromone Potion 1');
	recipes.PushBack('Recipe for Drowner Pheromone Potion 1');
	recipes.PushBack('Recipe for Nekker Pheromone Potion 1');
	recipes.PushBack('Recipe for Full Moon 1');
	recipes.PushBack('Recipe for Full Moon 2');
	recipes.PushBack('Recipe for Full Moon 3');
	recipes.PushBack('Recipe for Golden Oriole 1');
	recipes.PushBack('Recipe for Golden Oriole 2');
	recipes.PushBack('Recipe for Golden Oriole 3');
	recipes.PushBack('Recipe for Killer Whale 1');
	recipes.PushBack('Recipe for Maribor Forest 1');
	recipes.PushBack('Recipe for Maribor Forest 2');
	recipes.PushBack('Recipe for Maribor Forest 3');
	recipes.PushBack('Recipe for Petris Philtre 1');
	recipes.PushBack('Recipe for Petris Philtre 2');
	recipes.PushBack('Recipe for Petris Philtre 3');
	recipes.PushBack('Recipe for Pops Antidote');
	recipes.PushBack('Recipe for Swallow 1');
	recipes.PushBack('Recipe for Swallow 2');
	recipes.PushBack('Recipe for Swallow 3');
	recipes.PushBack('Recipe for Tawny Owl 1');
	recipes.PushBack('Recipe for Tawny Owl 2');
	recipes.PushBack('Recipe for Tawny Owl 3');
	recipes.PushBack('Recipe for Thunderbolt 1');
	recipes.PushBack('Recipe for Thunderbolt 2');
	recipes.PushBack('Recipe for Thunderbolt 3');

	recipes.PushBack('Recipe for Trial Potion 1');
	recipes.PushBack('Recipe for Trial Potion 2');
	recipes.PushBack('Recipe for Trial Potion 3');
	recipes.PushBack('Recipe for White Gull 1');
	recipes.PushBack('Recipe for White Honey 1');
	recipes.PushBack('Recipe for White Honey 2');
	recipes.PushBack('Recipe for White Honey 3');
	recipes.PushBack('Recipe for White Raffards Decoction 1'); // Changed from White Raffard - check success
	recipes.PushBack('Recipe for White Raffards Decoction 2');
	recipes.PushBack('Recipe for White Raffards Decoction 3');
	recipes.PushBack('Recipe for Dwarven spirit 1');
	recipes.PushBack('Recipe for Alcohest 1');

	recipes.PushBack('q305_antidote_for_venom_formula'); //?

	GiveRecipes(wp, recipes, true,addedCount, skippedCount, invalidCount);
	LogChannel('StartPlus', "StartPlus recipes -> added=" + addedCount + " skipped=" + skippedCount + " invalid=" + invalidCount);

	//Beastiary

	//Items

    //FactsAdd("GotTheShit");
}

function GiveRecipes (witcher: W3PlayerWitcher, recipes: array<name>, debugLog: bool, out addedCount: int, out skippedCount: int, out invalidCount: int) {
	var i: int;
	var nam: name;

	addedCount = 0;
	skippedCount = 0;
	invalidCount = 0;

	for (i = 0; i < recipes.Size(); i += 1) {
		nam = recipes[i];

		if (!witcher.CanLearnAlchemyRecipe(nam)) {
			invalidCount += 1;
			if (debugLog) {
				LogChannel('StartPlus', "INVALID_XML: " + NameToString(nam));
			}
			continue;
		}

		if (witcher.AddAlchemyRecipe(nam, true, true)) {
			addedCount += 1;
		}
		else {
			skippedCount += 1;
			if (debugLog) {
				LogChannel('StartPlus', "SKIPPED_OR_KNOWN: " + NameToString(nam));
			}
		}
	}
}