# Changelog

## 3.56.7
- Fix Test of Lore quiz steps (#6627 Braug Dimspirit and #6628 Parqual Fintallas) being incorrectly treated as work inside Scarlet Monastery due to inconsistent live gossip objective types.
- Active quiz quests now point to their actual NPCs outside the dungeon; the quest journal shows whom to speak to and the verified correct answer.
- The still-in-progress quiz prerequisite in the longer Scarlet Monastery chain is now classified as an outdoor errand rather than encouraging a trip back to the monastery.
- The step hint instructs the player to answer the NPC's question before turning in the quest.

## 3.56.6
- Verified quest quiz answers are built in: Braug Dimspirit (Test of Lore #6627) -> Neltharion; Parqual Fintallas (#6628) -> Ner'zhul.
- When speaking with the matching NPC during the active quiz quest, a prominent answer panel, sound and chat hint show exactly which answer to choose. No automatic gossip selection.
- Answers appear in the tracker, route card and quest book; the preceding book-fetching quests (#1154 and #1160) preview the upcoming answers and warn about incorrect choices.
- Russian and English supported. Data verified against the WoW Forever NPC dialogue records.

## 3.56.5
- Before leaving on a long quest errand that must be returned to a distant quest giver, a single timely ping reminds the player to check whether binding the Hearthstone at a convenient nearby inn would save the return journey.
- Show the known quest turn-in NPC and current Hearthstone bind location (when available) in the detailed hint, in the quest route card and in the quest book.
- Advise only while the character is still near the turn-in giver, with a known distant outside objective. No warning after setting out, for nearby/unknown objectives or completed quests; reminders are throttled.
- The addon only suggests an innkeeper binding; changing the Hearthstone home requires speaking to an innkeeper. Includes Russian and English text.

## 3.56.4
- Quest book: clicking a chain heading now opens the quest that can actually be done at the current step, including its progress and NPC/location, instead of opening the last quest in the chain.
- Explicit chain progress (completed / total and current step number); the left row reflects the current quest's status, not the locked final quest.
- The selected current step advances automatically after turn-ins while the book stays open. Past steps can still be inspected individually; right-click on a chain to show or hide its full list.
- When inspecting a past or future step, the route button clarifies that it guides toward the current step.
- Fixes confusing repeated-name chains such as Test of Lore ("Испытание знаний") in the Scarlet Monastery preparations.

## 3.56.3
- City of Dalaran: on entering, Horde players are reminded to pick up «Обучение на работе» (Opportunistic Education) from Rexxie just to the right of the sewer entrance.
- Once the quest is active, an on-screen ping and detailed chat hint point to The Founding of Dalaran: Silver Enclave, past the portal room, at the far bookshelf in the Atrium of Fortune.
- When the book is collected, a brief reminder sends the player back to Rexxie before exiting. Notices only play once per quest phase per instance visit; Russian and English included.

## 3.56.2
- City of Dalaran: Heart of Disruption (Horde and Alliance) now points to the sewer entrance before entering and shows the Shade of the Archmage (the final boss) on the dungeon floor plan once inside.
- Discard an outdated world-map quest waypoint inside the instance instead of misleading players into looking for the Arcane Mote beside the entrance.
- Speak to Archmage Modera on the Violet Citadel steps to open the portal to the final boss. Loot the Arcane Mote and turn in the quest outside.

## 3.56.1
- Excavation Site (Horde): correct prerequisites for Open the Maw and Earthen Echo, so players are not sent prematurely to Bashana Runetotem in Thunder Bluff.
- Guide the Dragonmaw Rumors chain from Zaruk in Hammerfall to the Deathstalker Agent in the Wetlands; add the agent's missing coordinates.
- Discard an invalid saved waypoint toward Bashana from earlier addon versions when Elder Knowledge is not complete.

## 3.56.0
- Loot roll window: a time bar as on the game's own frame; what your class cannot wear is red (its icon, name and "Not for you"); each player's choice and number as the game tells them, from the roll history (matched by the item, also when the names are kept secret in an instance) and from the loot chat; a roll leaves the window some 25 seconds after you chose and it ended. The game's own roll frames no longer show alongside it.
- Bosses count as killed when they die out of your target: by their health on the target, focus, boss frames and name bars, and at the end of a fight by the name bars and your group's targets.
- Optional pointer quests are left out (QuestieDB's breadcrumbs): no more trips to Undercity for "Vivian Lagrave" or to Tanaris for "Yuka Screwspigot" before Blackrock Depths; Vivian in Kargath and Yuka by the mountain give their quests anyway.
- A chain that is a part of a longer one at the same step is shown once, by the longer one.
- A quest its giver does not offer when you talk to him goes under "Later" until your next level, and the arrow no longer leads there.
- After a quest is taken or handed in, the arrow moves on to the next thing by itself, also when it is far away.
- A long boss list (more than ten) shows the next boss, four after him and the ones a quest asks for; one line unfolds the rest.
- The Sunken Temple: the arrow goes straight to the portal at the foot of the stairs, not to the top of the ruin.
- The green "go in" card no longer has a button of its own (the Entrance button in the header does it); the "by the way" line names each quest once.

## 3.55.0
- A loot roll window in place of the game's roll frames: every item rolled for, the seconds left, whether it is better than what you wear (or not for you), Need / Greed / Pass, and the five of the group: whether their class wears it, what each chose or that they are still thinking, the numbers and a crown for the winner. Drag it where you like; /dq loot turns it off and brings the game's frames back.
- Quests ready to turn in are in one part, "Turn in", one line per place (a town or a zone) with who takes what; the nearest by the real way (teleports and flights counted) comes first, and the blue card on top leads there. A quest done by talking to someone says so: pick the line in the dialogue.
- Dungeons with several ways in (Maraudon, Scarlet Monastery, Dire Maul, Stratholme): the ready card lists them with how far each is, and a click chooses the one the arrow leads to.
- Dead before a dungeon, in the caves in front of its portal: the ghost is led to the cave mouth first, then to the body. Checked for every dungeon.
- The Pariah's Instructions (Maraudon): its steps are goals under the quest: the Nameless Prophet and his amulet, then the five Khans, the ones done struck out and the arrow on to the next by itself.
- How to find a quest's goal stands right under the quest taken, as a plain line; not for quests done inside while you are outside.
- Alcaz Prison: the talk with Sergeant Ulka is a talk; The Man in the Iron Chains is taken inside, from the prisoner; More Valuable Than Gold leads to the loose floorboard in Moonbrook, Westfall; Overseer Wrex is counted killed once a boss behind his keys is, and says where he stands.
- The way to the goal is two lines instead of six; a click on a chain no longer puts a line in the middle of the screen over the arrow.
- The minimap button can be hidden in Options → AddOns → Dungeon Quest Forever. The addon is a LibDataBroker launcher, and with SexyMap or a minimap button bag loaded the button is LibDBIcon's, managed by them (thanks to rav-yoli for the idea).

## 3.54.0
- After a boss the group is told who is next: his name, then an item a line as a real link, with its drop chance where one is known and the classes in the group it is best in slot for. A switch in the settings menu, or /dq bis, turns it off. /dq test shows the lines to you alone.
- A quest done is told to the group, or yelled when you are alone (outside a dungeon the yell waits for your next key press or click). A switch in the settings menu, or /dq done, turns it off.
- Share now writes two short lines: the dungeon, and the quests you need.
- A new run clears the killed bosses: when the game says the dungeon was reset, when you come in four hours after the last kill or with a wholly new party, when a boss marked dead is met alive, or when he is killed again. A quest item brought from an earlier run no longer marks its boss dead, and looking at another dungeon no longer wipes the marks.
- The bosses of the seven new dungeons of Forever are listed in order, with notes on how the hidden ones are summoned.
- Inside a dungeon the panel turns to that dungeon by itself, also when all its quests are done.
- Dungeons with wings: the arrow leads to the door of the wing your quest is in, and inside you are told when a goal is in another wing.
- A quest done just by talking to someone outside says so and is no longer shown as done inside. The Spider God keeps its goal inside Zul'Farrak.
- "How to find it" also shows on the status card for the quest to finish first.
- Krol'dok Moulding says that it starts from an item dropped inside, by whom and where he stands.
- The arrow no longer jumps back to the start of a mountain pass when you are halfway through it.
- The minimap button steps aside from other buttons, and the settings menu is grouped.
- Everything the addon writes to other players is in English, and more of the English interface is translated.

## 3.53.0
- Caves with no dungeon behind them: the arrow leads to the mouth first and then on inside. This covers the mine under Sunnyglade (the stairs down in the ruined house), Roguefeather Den, the Dor'Danil Barrow Den, Emberstrife's Den, the egg cave of Jintha'Alor, Mazthoril and Skull Rock. In the mine under Sunnyglade the game does not say you are underground, so once you have passed the mouth, the arrow leads straight to the goal and no longer sends you back out.
- Dead in such a cave: the ghost is led to the mouth first, then to the body.
- 16 more quests whose goal lies in the tunnels before a dungeon portal (the Deadmines, Wailing Caverns, Blackfathom Deeps, Maraudon, the Sunken Temple, Uldaman, Blackrock Depths) lead to the cave mouth first instead of the grass above.
- When the database's spot for a quest is far from the area the game itself shows on the map, the arrow goes where the game shows. A point kept over a /reload is moved there by itself.
- "How to find it" hints for every dungeon quest that needs one: 478 now. Among them are quest givers inside dungeons, ghosts you see only with the scanner, bosses that come out after an event, people on upper floors, and the way into the Drowned City under water. The entrance to Mazthoril is corrected to (59, 59).
- A hint about who takes the quest in stays while you hand it in.
- The quest you unfolded in the tracker stays unfolded after a /reload, with its hint.

## 3.52.0
- "How to find it" hints for 359 quests: where the cave or mine entrance is, which floor of a tower, which object to click (it is not an NPC), what an item drops from, what has to happen first for someone to appear. Shown under "now" in the quest and in its tip. Gathered from Warcraft Wiki, guides and player comments.
- A quest with nothing to count (find someone, talk to someone) keeps its hint while it is in your log; with no written hint, its own words say where ("in the caves beneath Sunnyglade").
- Quest chains: the next quest the same giver offers right after you hand one in is taken by itself, even when the game shows it grey.

## 3.51.1
- When the goals of the quest the arrow leads to are met, the arrow goes on to whom the quest is handed in (in a fight, as soon as it is over). Before, it was left empty and could be sent to the dungeon door.
- The arrow no longer goes to the dungeon door by itself while a quest is still to be handed in or finished out there, farther than 600 yards from the way in. A new Forever dungeon stands in the middle of a quest zone (Krol'dok Stronghold in Riverglades), and the quests around it counted as "by the dungeon".

## 3.51.0
- The way to every boss: inside a dungeon the game shows no map and no position, so under the next boss a line or two say how to walk to him from the last one. 164 bosses of the 18 classic dungeons have them.
- Where a goal is inside: a quest you have taken says where in the dungeon its goal lies ("near boss ...", "outside, before the portal", "all over the dungeon"), and with Dungeon Quest Atlas installed the spot is shown on its floor plan.
- Rewards in the journal: every quest page shows what it gives (the items to choose from, the items given, the money), with the item icons, a green arrow on the ones better than what you wear, and Shift-click into the chat. What the game itself shows at the quest giver or in your log is remembered and stands over the database.
- A new copy of a dungeon (another group, a reset) clears the killed bosses by itself as soon as the creatures around show it is another copy.
- Dire Maul: its wings are known as Dire Maul, so the panel no longer loses the dungeon inside.
- The last step of a chain that is only a hand-in in a city (the Platinum Discs to Thunder Bluff) is kept with its dungeon and gets its line and its road.
- Sunken Temple: the two dragons come after Jammal'an and Ogom, as they do in the game.
- Item names, colours and links are read through the game's newer item functions too, where the old one is missing.
- In a dungeon group, a short line about the addon goes once to each new group mate who has not got it (again after two hours, not more often than every 20 minutes). The settings menu turns it off.
- Usage statistics through Wago App (for those who turned them on there) now count every button and setting, so we can see what is used and what is not. No names, text or places are sent.

## 3.50.1
- Inside Uldaman, the quests done in the tunnels before the portal (the Tablet of Ryun'eh, the Garrett and Stoutarm chests) say "outside, before the portal": a click tells you to do them on the way out, and no longer sets the arrow to the entrance.

## 3.50.0
- A boss in the list shows your best item when it drops from him (up to two, from the best-gear lists for your class, talent tree and level), with its icon and name.
- Under the next boss, a short tip on how to fight him: 132 bosses have one.
- Alcaz Prison and Shaper's Terrace have their quests: 22 and 6, for the Horde and the Alliance, with the chains that lead to them (from Wowhead's WoW Forever database). Their names are in English for now.
- The header of a boss no longer counts "best in slot" items: the item itself is shown.

## 3.49.0
- Best gear: a Gear button on the panel (also /dq gear and the minimap menu) opens a window like the character frame. Every slot shows the best item for your class and talent tree at your level and the next steps (up to 60): the dungeon and boss that drop it, or the quest, vendor or craft that gives it; "equipped", "+N over equipped" or the level it needs. Hover for the item and where it comes from; the figure in the middle wears the set. The lists are those of Timesaver.gg (13 November 2026).
- A small gold sight at the end of a goal that is one creature (one to kill, or one thing only he drops): a click targets him, like /target. It is set out of combat and stays put in one.
- Boss kills are kept as long as you are in the same copy of the dungeon, known by the creatures in it: a wipe, a long run back or a /reload no longer forget them. Another copy (a reset, another group) starts afresh.
- Scarlet Monastery: the wing is known by its map from the first step, so the Cathedral shows the Cathedral's bosses alone.
- The plate on top leads to the nearest quest to hand in, also when it stands by the dungeon and something far is left.
- A dungeon put away (right click in the journal, or the menu behind the dots) gives way on the panel to the next one.

## 3.48.12
- Fixed for real: a long quest name beside the distance at the right was laid out in the full width and measured as one line, then narrowed to two over the line under it. The name is now set in the width left to it.

## 3.48.11
- "Do before going in" and "Do at the entrance" go from the nearest to the farthest, and the plate on top leads to the nearest thing to run for out here.

## 3.48.10
- The tip of a dungeon told to the group goes in English on any client: the groups are of every tongue.

## 3.48.9
- Fixed: the way to a portal you had walked through was weighed as if the continent were a zone, and led through "Pass: Eastern Kingdoms" (the Drowned City's door). The portal is put on the map of its zone.
- Been inside with quests of the dungeon still in your log: the arrow leads in again by itself when nothing is left outside.

## 3.48.8
- A click on a chain quest unfolds nothing (its steps are there already): it sets the arrow and says in one line, in the chat and in the middle of the screen, what to do now: "Now, step 2 of 4: hand in «...» — Kin'vilai".
- The steps of a chain stand under the quest with dashes, as the goals of a quest do: done ones struck out, the one under way bright, the ones ahead grey. Click a step to set the arrow and see what to do there; hover it for its state.
- A quest that waits for two forerunners says the second one on its card: "and also: «Enemies in the Water»: Brinescale Trident 7/10" (the chain showed only one of them).

## 3.48.7
- The ways out of Thunder Bluff and the Undercity are called the lifts they are: "take the lift down" / "take the lift up" under the arrow and on the way card, instead of "pass between zones".
- A step of a chain under way says what is left of it, from the quest log (it said only "finish").
- Fixed again, for good this time: a long quest name beside the distance at the right went onto a second line over the line under it. The distance is now placed before the name is laid out.
- A quest to hand in out here says it in green at the front: "Hand in «The Gurubashi Legends of Old»: Kin'vilai • Stranglethorn Vale".
- "How to find" goes away once the goal is done.

## 3.48.6
- Fixed: a long quest name that went onto a second line beside the distance at the right was drawn over by the line under it.

## 3.48.5
- The step of a chain stands in the gold line, by the quest's name ("The Only Good Brinescale...  2/4"); the line under it begins with the step itself.
- A quest to finish out here says what the goal is taken from: "The Third Troll Legend: 0/1 • object 'Fall of Gurubashi' • Stranglethorn Vale", "Rock Elemental Shard: 3/5 • Rock Elemental • Badlands". The Gurubashi Legends step of the Drowned City's chain has a hint how to find the tablet.

## 3.48.4
- A goal taken from a thing in the world, not from a creature, is called an object: "object 'Gri'lek the Wanderer'", the tablet at the bottom of the Vile Reef, was taken for an NPC. The Vile Reef step of the Drowned City's chain has a hint how to find the tablet.
- The Drowned City's bosses are called by their Russian names on a Russian client (the database has only the English ones).

## 3.48.3
- The Drowned City has its bosses in order: Zul'Alai, Var'Taka, the Primeval Elemental (optional, in the underwater room off the Deep Archives), Captain Dreadrise, Deathless Marrow, Min'loth the Serpent.
- Fixed: a groupmate who died was taken for a boss, and once raised, for a boss alive again: every mark of the run was wiped. Players are never bosses now, and where a dungeon's bosses are not written only the game's own word of a boss's death counts.

## 3.48.2
- The tips of the new dungeons (the Drowned City's underwater room and rare encounters, Alcaz Prison's keyring, Krol'dok Stronghold's keys and Bossman Toof) are written step by step: a click on the tip shows the next step.

## 3.48.1
- Fixed: inside The Drowned City the addon did not know where you were on a Russian client (its name there is "Затонувший город"). A dungeon the addon does not recognise is noted in its saved settings, so the next ones can be added.

## 3.48.0
- Five new dungeons of Forever in the list and the book: The Drowned City (35–40), Krol'dok Stronghold (40–45), Alcaz Prison (48–53), Blackmaw Hold (55–60), Shaper's Terrace (58–60). The arrow leads to the way in, with a word on how to find it; inside, the addon knows where you are. Their quests from QuestieDB 1.1.1: six for the Drowned City, six for Krol'dok Stronghold, four for Blackmaw Hold; none known yet for Alcaz Prison and Shaper's Terrace.
- The book's list of dungeons says on hover that a right click marks a dungeon done (it leaves the list while done ones are hidden), and another brings it back.
- "You can go into the dungeon" comes as soon as all that is left is by the dungeon (to finish on the way in) or can be shared by the group: the green plate says what to do on the way and whom to ask, and the moment it turns so there is the ready sound and a line in the middle of the screen. A quest the group can share no longer keeps you outside.
- Under a quest to finish out here the line says what and where, without "do out here": the part above says it.
- Taken quests are split in parts: "Do before going in" (finish or hand in out here, first in the list), "Do at the entrance" (in the cave before the portal or within 600 yards of the way in: done on the way in, best with the group) and "Taken, done inside".
- How to find it: quests whose goal is hard to find with the arrow alone get a hint, in the unfolded card ("how to find:") and in the tooltip of the quest. First for the quests in the tunnels before the Uldaman portal: Reclaimed Treasures (both sides), Solution to Doom, Amulet of Secrets.
- Goals in the cave before a dungeon portal (those same Uldaman quests): outside, the arrow leads to the mouth of the cave; inside, straight to the goal. It no longer sends you a kilometre round the mountain to the spot above the cave.

## 3.47.2
- The one line about the addon after the first boss goes to a raid too, not only to a group (still only when someone there has no addon, and once in two hours at most). The setting is now called "Tell the group and the raid about the addon".

## 3.47.1
- After an update the addon says once in the chat what is new.

## 3.47.0
- A taken quest with two goals or more lists them under it with dashes, as the game's tracker does: the done ones struck out (on one line, without the count), the one the arrow leads to bright.
- A quest with several goals: when the goal the arrow leads to is done, the arrow goes on by itself to the nearest goal left, and the chat says which.
- Flight points you have not discovered yet, in silver, on the world map (continent and zone, even under the fog of war) and on the minimap; a farther one, within 1500 yards, waits at the rim of the minimap. Hover for its name and flight master; click to set the arrow to him.
- The arrow holds its bearing for up to three seconds between one walking way and the next, instead of pointing straight across the mountains for a moment.
- An undiscovered flight point by your way or by the goal stands under the way as a gold plate: "Flight point on the way: <name>", with the zone and distance. Click it to set the arrow to its flight master.
- The arrow no longer swings to the goal and back while a way is looked for again (off the path, after a fall): it holds its bearing until the new way is found.
- As a ghost the arrow leads to your body; on rising, back to the goal.
- The walking way begins at the node near you that makes it shortest, not at the nearest one: off the road it no longer sends you back to where the old way was; and while a new way is found the arrow holds its bearing instead of pointing back.
- The share button says "Share" with the scroll of a quest; button widths follow their words.
- Under the name of the dungeon, real buttons with a picture and a word instead of the row of words: Entrance (or Portal, Teleport, Exit), Journal, Group. "Group" shares your quests and asks for the missing ones; the blue "Ask the group to share" plate is gone: the part "The group shares" and the Group button say it. The status plate leads to the first quest you have to run for.

## 3.46.1
- "Later" (level too low, or taken inside) stands at the very bottom, under "Taken".

## 3.46.0
- Before the dungeon, what is not taken stands in parts, each with its count, folding by a click on its heading: Chains, The group shares (with the group's picture, and where to run if nobody shares), Take yourself, Later (level too low, or taken inside); then Taken.
- Fixed: the tooltip over a boss on the small floor plan broke when the boss had no level in the data.
- A taken quest with work out here says so: "do out here: <goal> • zone • distance" (it said only "do"); work inside keeps "in the log, done inside".
- How far a quest is stands in gold at the right of its name, with "via the pass" or "by flight faster" small under it, instead of at the end of the line.

## 3.45.1
- Fixed: the way could fly to a point you have not discovered yet (counted before your flight points were known). When the flight map opens and your points are learnt, the way to the goal is counted again and the arrow set anew.
- The English words of the loot window: "better than equipped +N", "equipped".

## 3.45.0
- Open the bug reporter from the quest book, next to Close, or type /dq bug. The link goes straight to a new GitHub issue.
- Optional Wago Analytics measures book usage, quest reading, loot previews and requests for directions when analytics is enabled in Wago App.

## 3.44.0
- A click on a boss in the list opens the window of his loot beside the row: each thing with its picture in the colour of its quality, its slot and kind, its stats, and a plate: BiS, better than worn +N, worn, or not for your class (then dimmed). Hover a thing for the game's tooltip; shift-click links it. The boss whose loot is open wears a gold frame; the same click again closes it.
- The parts "Bosses" and "Quests" fold and unfold by a click on their heading.

## 3.43.3
- Fixed: "Interface action failed because of an AddOn" in fights inside dungeons. The plate and icon switches of the object highlight wait until the fight is over.
- "Way to the boss" turns the small floor plan back to the boss's floor and makes his pin pulse.
- The small floor plan is live: hover a boss for his level, how he comes out, a note on the fight and his loot weighed for you; right-click a boss for the large atlas plan.
- A short note on 123 bosses of the classic dungeons (what they do that matters, a tip), in English and Russian, in that tooltip.
- Inside a dungeon the hand no longer hangs over a corpse being looted or another creature: only over things.

## 3.43.2
- The panel no longer folds down to the current step in a fight inside a dungeon: the page stays whole, the small floor plan too.
- The world map opened by the addon is the small (windowed) one, not the full-screen one.
- "Way to the boss" and a click on a boss no longer open the atlas's big plan together with the small one: the small floor plan alone. The big one is behind a right-click on the small plan.
- Inside a dungeon the hand hangs over the thing in sight that can be used (a gong, a chest, a quest object), even where the game keeps its identity secret; and things are looked for farther off (SoftTargetInteractRange 25, put back when the light is off).

## 3.43.1
- Fixed: the arrow to a quest goal led to the first spawn on the list, which could be far off over a cliff. It now leads to the nearest spawn of the nearest goal of the quest (for "A Host of Evil": the thornweavers and cultists by the Downs, not the one battleguard point on the cliff above).

## 3.43.0
- "Share quests" on the status plate now shares every quest of the dungeon in your log with the group and asks in one English line for the ones you lack (with their English names). Others with the addon share them by themselves.
- The chat lines carry no web address any more, just "find it on CurseForge".
- Ready state: when only what is by the way in is left (to take, finish or hand in by the entrance or the pad), the green "All quests taken - you can go into the dungeon" shows, with "on the way: ..." and the shortest way.
- Fixed: the flight map lit a wrong point (Brackenwall instead of Freewind Post). The point lit is now the one the panel and the arrow show, by its whole name.
- Right-click on a quest opens the journal on that quest; the dark window it used to open is gone.

## 3.42.0
- The getting ready goes in three stages: first the quests far from the dungeon you have to run to, then those to ask of the group, then what is by the way in (done on arriving). The status follows: "Take N more" with the first errand, "Ask the group to share: N" with an "Ask to share" button, or "At the entrance: ..." last.
- The "Share" word is always on top; out of a group it says to join one.

## 3.41.2
- Fixed: an item your class cannot wear (leather for a mage, an axe for a priest) is no longer weighed as "better than worn" or "best in slot", in the loot line or anywhere else.

## 3.41.1
- The errands are ranked by the distance from the dungeon: the far ones on top, those by the entrance at the bottom, so the road ends at the door. The status says "Start with" and its button "Way to the first".
- Quests a group member can share are marked with the group's picture in light blue.

## 3.41.0
- A "Share" word on top of the panel when in a group: one click shares every quest of the dungeon in your log with the group, and asks in the group chat for the shareable ones you lack (with a word about the addon). Group members with the addon share the asked quests by themselves.
- A shareable quest given neither at the entrance nor inside is no longer an errand to run to: it goes last with "ask the group to share it: no need to run there", and is left out of "Take N more" and the nearest errand.

## 3.40.2
- The panel has no dark ground again by default: it reads as part of the game's own quest list (/dq back gives the dark ground).

## 3.40.1
- Closer to the approved layout: no dashes before the lines, the rule under each section label.
- "Chains done: ask the group to share" no longer shows while the last step of a chain is still to do.

## 3.40.0
- Addons of the group and the guild tell each other their version, unseen; when someone near you has a later one, your chat says once that a new version is out and to update it with the CurseForge or Wago app.
- After a boss of a dungeon run, out of combat, the group hears one line about the addon with its CurseForge link - only when someone in the group does not have it, and not more than once in two hours. Switch it off in the minimap menu or with /dq share.

## 3.39.0
- A new layout of the panel and the book (designed with ChatGPT, approved by the owner):
  - On top, one status plate in one of five colours with a button: gold "Take N more quests of M" (way to the nearest), blue "Hand in N" (way to hand in), green "All taken: you can go in" (shortest way to the entrance), grey "You have been inside already", red "Next boss" inside (way to the boss).
  - Outside, two sections: "To take" and "Taken"; each quest is its name in gold, one line of what to do, with whom, where and how far, and a dim note (a group member can share it, take it at the entrance).
  - Inside: the next boss as the red plate, "What to do at the boss", the bosses, then the quests.
  - The book's right page is dark, with gold headings: What to do, Where, Chain.
  - The tips are no longer on the panel.

## 3.38.1
- The right page of the book is readable again: the frame's own dark marble lay over the parchment.

## 3.38.0
- Marks beside the quest names: "chain" (you go through it yourself) and "shared" with the group icon (a group member can give it to you).
- When every chain outside is done and quests a group member can share are left, the panel says "Chains done: ask the group to share" with their names, and once in the middle of the screen with a sound.

## 3.37.0
- Quests given within a few hundred yards of the way into the dungeon go last in the list and say "at the entrance: take it on the way in"; chains and errands elsewhere come first.

## 3.36.0
- On the flight map, the point your way flies to is lit and pointed at with the hand, and its name is said ("fly to: ...").
- Inside a dungeon, where the game does not tell an addon which object is in sight, the game's interact icon is shown over every usable object.

## 3.35.0
- The book's list of dungeons: a dungeon where a quest or a step of its chain is in your log shows "?" (gold when ready to hand in) instead of "!"; right-click marks a dungeon done (or back); "Hide done" hides the done and marked ones.

## 3.34.0
- Lighter: only the walking graph of the continent you are on is kept read (about 5 MB instead of up to 15 MB), in cells four times larger (reading it is four times faster); the quest data keeps only the game's language (about 0.6 MB less).
- The arrow counts its way ten times a second instead of twenty (it still turns with you every frame).

## 3.33.6
- Fixed the lag on hovering the panel, the arrow and the floor plan: the tooltip titles passed the wrap flag where this client wants the alpha, and every hover raised a Lua error (some 860 in one evening's log).

## 3.33.4
- Less work while playing: routine events (quest log touched, bags, a new hall) rebuild the panel at most once a second instead of four times; the quests not for your race are worked out once per dungeon; the map lookups of the arrow are kept instead of asked twenty times a second.

## 3.33.3
- The quests your race cannot take are no longer a row on the page; they are named in the tooltip of the Quests heading.

## 3.33.2
- Fixed a freeze of a tenth of a second or more the first time a walking way was looked for on a continent (after a teleport): the reading of the paths is spread over many frames.
- After a run (its last boss dead, or a quest that begins inside already done), the page no longer calls you in: "You have been inside already", what is left there, in grey, with no sound and no arrow to the door.

## 3.33.1
- The arrow points at a spot thirty yards ahead along the way instead of the next bend, so it no longer jumps on winding roads; a way already followed goes on under overhangs (the Drag of Orgrimmar) instead of switching to the straight line.

## 3.33.0
- The loot of the next boss is listed with item pictures.
- A drop that is best in slot or better than what you wear is announced in the middle of the screen with its picture, when it is put up for a roll ("press Need") or lies in the loot window.

## 3.32.1
- A dungeon's quests that your side can take but your race cannot are named on its page: "not for you", and which races it is for (the Compendium of the Fallen: orcs, tauren, trolls).

## 3.32.0
- A quest object in sight gets the pointing hand over it, as a boss does: the game's name plate over the soft-targeted object is switched on for quest objects only, and the hand hangs over it.

## 3.31.0
- Inside a dungeon of several wings (Scarlet Monastery), the wing is known by the hall you stand in: only its bosses are listed, the next one marked, and the heading reads "Library • Scarlet Monastery". Halls where a boss of a wing was seen are learnt.
- On the floor plan the entrance is larger, lit green and labelled "Entrance".

## 3.30.1
- The arrow no longer swings back and forth on the way: a bend left behind is not gone back to; off the way, the old way keeps leading while a new one is found; the first nodes of a new way that lie behind are skipped; near the goal it stays straight a little past the edge; indoors it points straight; and it turns at a bounded speed.

## 3.30.0
- The game's interact icon now appears only over objects a quest in your log needs (not over chairs, mailboxes and the like), for every quest in the database, not only dungeon quests. The sound and the "Here it is" line come with it.

## 3.29.1
- The status "All quests taken: you can go into the dungeon" is now the first line of the page, with the game's ready-check mark, above the way to the goal.
- The three dots in the heading open the quest journal of the dungeon; right-click them for the dungeon menu.

## 3.29.0
- When every quest and chain outside a dungeon is taken, the panel says so in a green-lit row: "All taken: you can go into the dungeon", with the way to the entrance under it and a "Shortest way to the entrance" button that sets the arrow and opens the card of the way (teleport, flight or pass, whichever is shorter).
- The moment the last quest outside is taken or handed in, it is also said in the middle of the screen with a sound, once.

## 3.28.1
- A teleport or a flight is offered when it saves a fifth of the walk (and 300 yards at least), not only when it halves it. A mage in Strahnbrad bound for the Scarlet Monastery now gets the Undercity teleport instead of three kilometres through the Plaguelands. Zeppelins and boats still have to halve the walk.

## 3.28.0
- Usable objects near you get the game's own interact icon (soft targeting is switched on; switched back off as it was with `/dq glow`). When it is a thing a quest in your log needs, a sound and a line say so.

## 3.27.0
- On foot the arrow follows walkable paths around mountains and cliffs, pointing to the next bend; the distance is counted along the way. Off the way, the way is found again. A switch in the minimap settings (`/dq paths`).

## 3.26.0
- No longer needs Questie or QuestieDB: the data the addon reads is built in, in English and Russian.
- A round button on the minimap: click for settings, right-click for the journal (`/dq minimap` hides it).

## 3.25.1
First public release.

- English version: every line of the interface, the tips and the dungeon routes.
- A welcome page on first login (`/dq welcome`) and a bug-report window (`/dq bug`).
- The panel sits in the quest tracker column and looks like the game's own quests; a quest
  unfolds in place with the steps of its chain.
- Routes with flight masters, zeppelins, ships, mage teleports and passes between zones.
- Boss loot with item icons, scoring against what you wear, and "best in slot" marks.
- Automatic quest pick-up and turn-in; a button that clears junk quests.
- A menu of dungeons behind the three dots, with progress and "cleared" marks.
