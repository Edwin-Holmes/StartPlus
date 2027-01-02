function StartPlus() {
	var wp: W3PlayerWitcher;
	var pam: W3PlayerAbilityManager;
	var usedPoints, freePoints, mutationPoints, skillPoints: int;
	var exp, prevLvl, currLvl : int;
	var pointsFromLvl, pointsFromOther, pointsToAdd: int;

	var recipes: array<name>;
	var addedCount, skippedCount, invalidCount : int;

	var manager: CWitcherJournalManager;
	var bestiary: array<string>;
	var bestiaryAdded, bestiaryMissing: int;

	var decoctions: array<name>;

	var items: array<name>;

	// Capture
	pam = ( W3PlayerAbilityManager ) GetWitcherPlayer().abilityManager;
	wp = GetWitcherPlayer();
	currLvl = wp.GetLevel();
	usedPoints = wp.levelManager.GetPointsUsed(ESkillPoint);
	freePoints = wp.levelManager.GetPointsFree(ESkillPoint);	
	mutationPoints = pam.GetMutationsUsedSkillPoints();

	skillPoints = freePoints + usedPoints + mutationPoints;

	// Skill Points: 30 Places of Power + Magic Acorn (2) + Golden Egg (1)
	pointsFromLvl = Max(0, currLvl - 1);
	pointsFromOther = skillPoints - pointsFromLvl;
	pointsToAdd = 33;

	if (FactsQuerySum("NewGamePlus") <= 0) {
		pointsToAdd -= pointsFromOther;
	} else {
		if (pointsFromOther < 33) {
			pointsToAdd -= pointsFromOther;
		} else {
			pointsToAdd = 0;
		}
	}



	if (pointsToAdd > 0) {
		LogChannel( 'StartPlus', "SP: ngp=" + FactsQuerySum("NewGamePlus")
	+ " lvl=" + currLvl
	+ " lvlSP=" + pointsFromLvl
	+ " used=" + usedPoints
	+ " free=" + freePoints
	+ " mut=" + mutationPoints
	+ " total=" + skillPoints
	+ " other=" + pointsFromOther
	+ " add=" + pointsToAdd );
		wp.AddPoints(ESkillPoint, pointsToAdd, false);
	}

	// Level 100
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

	// Mutations Enabled
	if( !wp.IsMutationSystemEnabled() ) {
		wp.MutationSystemEnable(true);
	} else {
		LogChannel('StartPlus', "Mutation System Already Enabled");
	}

    // 5000 Gold
    wp.AddMoney(5000);

    // Recipes 
    // Decoctions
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

	recipes.PushBack('Recipe for Draconide Oil 1');  
	recipes.PushBack('Recipe for Draconide Oil 2');
	recipes.PushBack('Recipe for Draconide Oil 3');

    // Bombs
	recipes.PushBack('Recipe for Dancing Star 1');
	recipes.PushBack('Recipe for Dancing Star 2');
	recipes.PushBack('Recipe for Dancing Star 3');
	recipes.PushBack('Recipe for Devils Puffball 1');
	recipes.PushBack('Recipe for Devils Puffball 2');
	recipes.PushBack('Recipe for Devils Puffball 3');
	recipes.PushBack('Recipe for Dwimeritium Bomb 1');
	recipes.PushBack('Recipe for Dwimeritium Bomb 2');
	recipes.PushBack('Recipe for Dwimeritium Bomb 3');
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

	recipes.PushBack('Recipe for White Gull 1');
	recipes.PushBack('Recipe for White Honey 1');
	recipes.PushBack('Recipe for White Honey 2');
	recipes.PushBack('Recipe for White Honey 3');
	recipes.PushBack('Recipe for White Raffards Decoction 1'); 
	recipes.PushBack('Recipe for White Raffards Decoction 2');
	recipes.PushBack('Recipe for White Raffards Decoction 3');
	recipes.PushBack('Recipe for Dwarven spirit 1');
	recipes.PushBack('Recipe for Alcohest 1');

	GiveRecipes(wp, recipes, true, addedCount, skippedCount, invalidCount);
	LogChannel('StartPlus', "StartPlus recipes -> added=" + addedCount + " skipped=" + skippedCount + " invalid=" + invalidCount);

	//Beastiary
	manager = theGame.GetJournalManager();

	bestiary.PushBack("BestiaryElemental");
	bestiary.PushBack("BestiaryGolem");
	bestiary.PushBack("BestiaryIceGolem");
	bestiary.PushBack("BestiaryFireElemental");
	bestiary.PushBack("BestiaryWhMinion");
	bestiary.PushBack("BestiaryDzinn");
	bestiary.PushBack("BestiaryGargoyle");

	bestiary.PushBack("BestiaryWerebear");
	bestiary.PushBack("BestiaryMiscreant");
	bestiary.PushBack("BestiaryWerewolf");
	bestiary.PushBack("BestiaryLycanthrope");

	bestiary.PushBack("BestiaryEndriaga");
	bestiary.PushBack("BestiaryCrabSpider");
	bestiary.PushBack("BestiaryArmoredArachas");
	bestiary.PushBack("BestiaryPoisonousArachas");
	bestiary.PushBack("BestiaryEndriagaTruten");
	bestiary.PushBack("BestiaryEndriagaWorker");

	bestiary.PushBack("BestiaryAlghoul");
	bestiary.PushBack("BestiaryGhoul");
	bestiary.PushBack("BestiaryGreaterRotFiend");
	bestiary.PushBack("BestiaryDrowner");
	bestiary.PushBack("BestiaryFogling");
	bestiary.PushBack("BestiaryGraveHag");
	bestiary.PushBack("BestiaryWaterHag");

	bestiary.PushBack("BestiaryBasilisk");
	bestiary.PushBack("BestiaryCockatrice");
	bestiary.PushBack("BestiaryForktail");
	bestiary.PushBack("BestiaryWyvern");

	bestiary.PushBack("BestiaryNoonwright");
	bestiary.PushBack("BestiaryMoonwright");
	bestiary.PushBack("BestiaryPesta");
	bestiary.PushBack("BestiaryHim");
	bestiary.PushBack("BestiaryWraith");

	bestiary.PushBack("BestiaryWolf");
	bestiary.PushBack("BestiaryBear");
	bestiary.PushBack("BestiaryDog");

	bestiary.PushBack("BestiaryKatakan");
	bestiary.PushBack("BestiaryEkkima");
	bestiary.PushBack("BestiaryHigherVampire");

	bestiary.PushBack("BestiaryCyclop");
	bestiary.PushBack("BestiaryIceGiant");
	bestiary.PushBack("BestiaryNekker");
	bestiary.PushBack("BestiaryIceTroll");
	bestiary.PushBack("BestiaryCaveTroll");

	bestiary.PushBack("BestiaryErynia");
	bestiary.PushBack("BestiaryGriffin");
	bestiary.PushBack("BestiaryHarpy");
	bestiary.PushBack("BestiarySiren");
	bestiary.PushBack("BestiarySuccubus");

	bestiary.PushBack("BestiaryLeshy");
	bestiary.PushBack("BestiaryBies");
	bestiary.PushBack("BestiaryCzart");
	bestiary.PushBack("BestiarySilvan");
	bestiary.PushBack("BestiaryWitches");
	bestiary.PushBack("BestiaryGolding");

	// Blood and Wine (confirmed via AddBestiaryFromBook)
	bestiary.PushBack("BestiarySharley");
	bestiary.PushBack("BestiaryBarghest");
	bestiary.PushBack("BestiaryGarkain");
	bestiary.PushBack("BestiaryAlp");
	bestiary.PushBack("BestiaryBruxa");
	bestiary.PushBack("BestiarySpriggan");
	bestiary.PushBack("BestiaryFleder");
	bestiary.PushBack("BestiaryWicht");
	bestiary.PushBack("BestiaryDracolizard");
	bestiary.PushBack("BestiaryPanther");
	bestiary.PushBack("BestiaryKikimoraWarrior");
	bestiary.PushBack("BestiaryKikimoraWorker");
	bestiary.PushBack("BestiaryScolopendromorph");
	bestiary.PushBack("BestiaryArchespore");
	bestiary.PushBack("BestiaryProtofleder");
	bestiary.PushBack("BestiaryBoar");

	GiveBestiary(manager, bestiary, true, bestiaryAdded, bestiaryMissing);
	LogChannel('StartPlus', "StartPlus bestiary -> added=" + bestiaryAdded + " missing=" + bestiaryMissing);

	// Items
	// Decoctions
	decoctions.PushBack('Mutagen 1');
	decoctions.PushBack('Mutagen 2');
	decoctions.PushBack('Mutagen 3');
	decoctions.PushBack('Mutagen 4');
	decoctions.PushBack('Mutagen 5');
	decoctions.PushBack('Mutagen 6');
	decoctions.PushBack('Mutagen 7');
	decoctions.PushBack('Mutagen 8');
	decoctions.PushBack('Mutagen 9');
	decoctions.PushBack('Mutagen 10');
	decoctions.PushBack('Mutagen 11');
	decoctions.PushBack('Mutagen 12');
	decoctions.PushBack('Mutagen 13');
	decoctions.PushBack('Mutagen 14');
	decoctions.PushBack('Mutagen 15');
	decoctions.PushBack('Mutagen 16');
	decoctions.PushBack('Mutagen 17');
	decoctions.PushBack('Mutagen 18');
	decoctions.PushBack('Mutagen 19');
	decoctions.PushBack('Mutagen 20');
	decoctions.PushBack('Mutagen 21');
	decoctions.PushBack('Mutagen 22');
	decoctions.PushBack('Mutagen 23');
	decoctions.PushBack('Mutagen 24');
	decoctions.PushBack('Mutagen 25');
	decoctions.PushBack('Mutagen 26');
	decoctions.PushBack('Mutagen 27');
	decoctions.PushBack('Mutagen 28');

	AddIfMissing(wp.inv, true, decoctions, 1);

	// Oils
	AddSuperiorEquipment(wp.inv, true, 'Beast Oil 1', 'Beast Oil 2', 'Beast Oil 3');
	AddSuperiorEquipment(wp.inv, true, 'Cursed Oil 1', 'Cursed Oil 2', 'Cursed Oil 3');
	AddSuperiorEquipment(wp.inv, true, 'Hanged Man Venom 1',  'Hanged Man Venom 2',  'Hanged Man Venom 3');
	AddSuperiorEquipment(wp.inv, true, 'Hybrid Oil 1', 'Hybrid Oil 2', 'Hybrid Oil 3');
	AddSuperiorEquipment(wp.inv, true, 'Insectoid Oil 1', 'Insectoid Oil 2', 'Insectoid Oil 3');
	AddSuperiorEquipment(wp.inv, true, 'Magicals Oil 1', 'Magicals Oil 2', 'Magicals Oil 3');
	AddSuperiorEquipment(wp.inv, true, 'Necrophage Oil 1', 'Necrophage Oil 2', 'Necrophage Oil 3');
	AddSuperiorEquipment(wp.inv, true, 'Specter Oil 1', 'Specter Oil 2', 'Specter Oil 3');
	AddSuperiorEquipment(wp.inv, true, 'Vampire Oil 1', 'Vampire Oil 2', 'Vampire Oil 3');
	AddSuperiorEquipment(wp.inv, true, 'Ogre Oil 1', 'Ogre Oil 2', 'Ogre Oil 3');
	AddSuperiorEquipment(wp.inv, true, 'Relic Oil 1', 'Relic Oil 2', 'Relic Oil 3');

	AddSuperiorEquipment(wp.inv, true, 'Draconide Oil 1', 'Draconide Oil 2', 'Draconide Oil 3');

	// Bombs
	AddSuperiorEquipment(wp.inv, true, 'Dancing Star 1', 'Dancing Star 2', 'Dancing Star 3');
	AddSuperiorEquipment(wp.inv, true, 'Devils Puffball 1', 'Devils Puffball 2', 'Devils Puffball 3');
	AddSuperiorEquipment(wp.inv, true, 'Dwimeritium Bomb 1', 'Dwimeritium Bomb 2', 'Dwimeritium Bomb 3');
	AddSuperiorEquipment(wp.inv, true, 'Dragons Dream 1', 'Dragons Dream 2', 'Dragons Dream 3');
	AddSuperiorEquipment(wp.inv, true, 'Grapeshot 1', 'Grapeshot 2', 'Grapeshot 3');
	AddSuperiorEquipment(wp.inv, true, 'Samum 1', 'Samum 2', 'Samum 3');
	AddSuperiorEquipment(wp.inv, true, 'Silver Dust Bomb 1', 'Silver Dust Bomb 2', 'Silver Dust Bomb 3');
	AddSuperiorEquipment(wp.inv, true, 'White Frost 1', 'White Frost 2', 'White Frost 3');

	// Potions
	AddSuperiorEquipment(wp.inv, true, 'Black Blood 1', 'Black Blood 2', 'Black Blood 3');
	AddSuperiorEquipment(wp.inv, true, 'Blizzard 1', 'Blizzard 2', 'Blizzard 3');
	AddSuperiorEquipment(wp.inv, true, 'Cat 1', 'Cat 2', 'Cat 3');
	AddSuperiorEquipment(wp.inv, true, 'Full Moon 1', 'Full Moon 2', 'Full Moon 3');
	AddSuperiorEquipment(wp.inv, true, 'Golden Oriole 1', 'Golden Oriole 2', 'Golden Oriole 3');
	// Killer Whale 1 added below as only 1 tier
	AddSuperiorEquipment(wp.inv, true, 'Maribor Forest 1', 'Maribor Forest 2', 'Maribor Forest 3');
	AddSuperiorEquipment(wp.inv, true, 'Petri Philtre 1', 'Petri Philtre 2', 'Petri Philtre 3');
	AddSuperiorEquipment(wp.inv, true, 'Swallow 1', 'Swallow 2', 'Swallow 3');
	AddSuperiorEquipment(wp.inv, true, 'Tawny Owl 1', 'Tawny Owl 2', 'Tawny Owl 3');
	AddSuperiorEquipment(wp.inv, true, 'Thunderbolt 1', 'Thunderbolt 2', 'Thunderbolt 3');

	AddSuperiorEquipment(wp.inv, true, 'White Honey 1', 'White Honey 2', 'White Honey 3');
	AddSuperiorEquipment(wp.inv, true, 'White Raffards Decoction 1', 'White Raffards Decoction 2', 'White Raffards Decoction 3');

	items.PushBack('Killer Whale 1');
	items.PushBack('Aerondight EP2');
	items.PushBack('Toussaint steel sword 3');
	items.PushBack('q705_tissue_extractor');

	AddIfMissing(wp.inv, true, items, 1);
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
				LogChannel('StartPlus', "Invalid XML: " + NameToString(nam));
			}
			continue;
		}

		if (witcher.AddAlchemyRecipe(nam, true, true)) {
			addedCount += 1;
		}
		else {
			skippedCount += 1;
			if (debugLog) {
				LogChannel('StartPlus', "Skipped, already has: " + NameToString(nam));
			}
		}
	}
}

function GiveBestiary(journalManager: CWitcherJournalManager, entries: array<string>, debugLog: bool, out addedCount: int, out missingCount: int) {
	var i: int;
	var entryKey: string;
	var resource: CJournalResource;

	addedCount = 0;
	missingCount = 0;

	if (!journalManager) {
		if (debugLog) {
			LogChannel('StartPlus', "Skipped Bestiary: journalManager is null");
		}
		return;
	}

	for (i = 0; i < entries.Size(); i += 1) {
		entryKey = entries[i];
		resource = (CJournalResource)LoadResource(entryKey);

		if (!resource) {
			missingCount += 1;
			if (debugLog) {
				LogChannel('StartPlus', "Missing Bestiary Resource: " + entryKey);
			}
			continue;
		}

		activateJournalBestiaryEntryWithAlias(entryKey, journalManager);
		addedCount += 1;
	}
}

function AddSuperiorEquipment(inv: CInventoryComponent, optional debugLog: bool, t1: name, t2: name, t3: name) {
	var removedLower: bool;

	if (!inv) {
		if (debugLog) {
			LogChannel('StartPlus', "Skipped Superior Equipment: inv is null");
		}
		return;
	}

	if (inv.HasItem(t1)) {
		inv.RemoveItemByName(t1, -1);
		removedLower = true;
	}

	if (inv.HasItem(t2)) {
		inv.RemoveItemByName(t2, -1);
		removedLower = true;
	}

	if (removedLower && debugLog) {
		LogChannel('StartPlus', "Cleaned lower tiers: " + NameToString(t3));
	}

	if (!inv.HasItem(t3)) {
		inv.AddAnItem(t3, 1, true, true);

		if (debugLog) {
			if (inv.HasItem(t3)) {
				LogChannel('StartPlus', "Added Tier 3: " + NameToString(t3));
			} else {
				LogChannel('StartPlus', "Failed or missing XML: " + NameToString(t3));
			}
		}
	}
	else if (debugLog) {
		LogChannel('StartPlus', "Skipped Tier 3: " + NameToString(t3));
	}
}

function AddIfMissing(inv: CInventoryComponent, debugLog: bool, items: array<name>, quantity: int) {
	var i: int;
	var itemName: name;

	if (!inv) {
		if (debugLog) {
			LogChannel('StartPlus', "Skipped AddIfMissing: inv is null");
		}
		return;
	}

	for (i = 0; i < items.Size(); i += 1) {
		itemName = items[i];

		if (inv.HasItem(itemName)) {
			if (debugLog) {
				LogChannel('StartPlus', "Skipped, already has: " + NameToString(itemName));
			}
			continue;
		}

		inv.AddAnItem(itemName, quantity, true, true);

		if (debugLog) {
			if (inv.HasItem(itemName)) {
				LogChannel('StartPlus', "Added: " + NameToString(itemName));
			} else {
				LogChannel('StartPlus', "Failed or missing XML: " + NameToString(itemName));
			}
		}
	}
}

function TryStartPlus(): bool {
	var wp: W3PlayerWitcher;
	var manager: CWitcherJournalManager;

	if (FactsQuerySum("GotTheShit") > 0) {
		return true;
	}

	if (FactsQuerySum("q001_ghouls_dead") <= 0) { 						//or q001_ghouls_start_running ?
		LogChannel('StartPlus', "DEFER: ghoul attack fact not set yet");
		return false;
	}

	wp = GetWitcherPlayer();
	manager = theGame.GetJournalManager();

	if (!wp || !wp.inv || !manager) {
		LogChannel('StartPlus', "DEFER: player, inv, or journalManager not ready");
		return false;
	}

	StartPlus();

	FactsAdd("GotTheShit");
	LogChannel('StartPlus', "COMPLETE: Player got all the shit");
	return true;
}


@addMethod(W3PlayerWitcher) timer function DelayedStartPlus(td: float, id: int) {
	TryStartPlus();
    RemoveTimer('DelayedStartPlus');
}


@wrapMethod(W3PlayerWitcher) function OnSpawned(spawnData : SEntitySpawnData) {
	var retVal: bool;

	retVal = wrappedMethod(spawnData);
	
    if (FactsQuerySum("GotTheShit") <= 0) {      
		AddTimer('DelayedStartPlus', 0.1f);
	}

	return retVal;
}

@wrapMethod(CR4CommonMenu) function OnClosingMenu() {
	var retVal: bool;
	retVal = wrappedMethod();

	if (FactsQuerySum("GotTheShit") <= 0) {
		TryStartPlus();
	}

	return retVal;
}
