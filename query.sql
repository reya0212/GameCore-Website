CREATE TABLE Users (
    User_ID VARCHAR(10) PRIMARY KEY,
    Username VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL,
    DateJoined DATE NOT NULL
);

CREATE TABLE PaymentMethods (
    PaymentMethods_ID VARCHAR(10) PRIMARY KEY,
    MethodName VARCHAR(50) NOT NULL,
    Description TEXT
);

CREATE TABLE UsersPaymentMethods (
    UsersPaymentMethods_ID VARCHAR(10) PRIMARY KEY,
    User_ID VARCHAR(10) NOT NULL,
    PaymentMethods_ID VARCHAR(10) NOT NULL,
    FOREIGN KEY (User_ID) REFERENCES Users(User_ID) ON DELETE CASCADE,
    FOREIGN KEY (PaymentMethods_ID) REFERENCES PaymentMethods(PaymentMethods_ID) ON DELETE CASCADE
);

CREATE TABLE Orders (
    Order_ID VARCHAR(10) PRIMARY KEY,
    User_ID VARCHAR(10) NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (User_ID) REFERENCES Users(User_ID) ON DELETE CASCADE
);

CREATE TABLE Publishers (
    Publisher_ID VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Country VARCHAR(50),
    Website VARCHAR(255)
);
CREATE TABLE Games (
    Game_ID VARCHAR(10) PRIMARY KEY,
    Publisher_ID VARCHAR(10) NOT NULL,
    Title VARCHAR(100) NOT NULL,
    Genre VARCHAR(50),
    ReleaseDate DATE NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (Publisher_ID) REFERENCES Publishers(Publisher_ID) ON DELETE CASCADE
);
CREATE TABLE Inventory (
    Inventory_ID VARCHAR(10) PRIMARY KEY,
    Game_ID VARCHAR(10) NOT NULL,
    StockQuantity INT CHECK (StockQuantity >= 0),
    WarehouseLocation VARCHAR(100),
    FOREIGN KEY (Game_ID) REFERENCES Games(Game_ID) ON DELETE CASCADE
);

CREATE TABLE OrderInventory (
    OrderInventory_ID VARCHAR(10) PRIMARY KEY,
    Order_ID VARCHAR(10) NOT NULL,
    Inventory_ID VARCHAR(10) NOT NULL,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID) ON DELETE CASCADE,
    FOREIGN KEY (Inventory_ID) REFERENCES Inventory(Inventory_ID) ON DELETE CASCADE
);
CREATE TABLE Reviews (
    Review_ID VARCHAR(10) PRIMARY KEY,
    User_ID VARCHAR(10) NOT NULL,
    Game_ID VARCHAR(10) NOT NULL,
    Rating DECIMAL(2,1) CHECK (Rating >= 0 AND Rating <= 5),
    Comment TEXT,
    ReviewDate DATE NOT NULL,
    FOREIGN KEY (User_ID) REFERENCES Users(User_ID) ON DELETE CASCADE,
    FOREIGN KEY (Game_ID) REFERENCES Games(Game_ID) ON DELETE CASCADE
);


CREATE TABLE Categories (
    Category_ID VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Description TEXT
);
CREATE TABLE GameCategories (
    GameCategory_ID VARCHAR(10) PRIMARY KEY,
    Game_ID VARCHAR(10) NOT NULL,
    Category_ID VARCHAR(10) NOT NULL,
    FOREIGN KEY (Game_ID) REFERENCES Games(Game_ID) ON DELETE CASCADE,
    FOREIGN KEY (Category_ID) REFERENCES Categories(Category_ID) ON DELETE CASCADE
);

CREATE TABLE GamePublishers (
    GamePublisher_ID VARCHAR(10) PRIMARY KEY,
    Game_ID VARCHAR(10) NOT NULL,
    Publisher_ID VARCHAR(10) NOT NULL,
    FOREIGN KEY (Game_ID) REFERENCES Games(Game_ID) ON DELETE CASCADE,
    FOREIGN KEY (Publisher_ID) REFERENCES Publishers(Publisher_ID) ON DELETE CASCADE
);

ALTER TABLE
 OrderInventory
ADD
 COLUMN Quantity INT NOT NULL DEFAULT 1;


ALTER TABLE
 OrderInventory
ADD
 COLUMN Price DECIMAL(10, 2) NOT NULL;




ALTER TABLE Games
ADD Image varchar(255) AFTER Publisher_ID ;
ALTER TABLE Games
ADD salescount int ;
ALTER TABLE Users
ADD fullname varchar(255) after Username;


INSERT INTO Users (User_ID,Username,fullname, Email, Password, DateJoined) VALUES
('U1', 'JhonasonSmith','Jhonason Smith', 'js204@example.com', 'jhons@123', '2010-07-01'),
('U2', 'JannySmith', 'Janny Smith' ,'jane.smith@example.com', 'smiths@122', '2010-07-05'),
('U3', 'Alicekin','Alice Konstantin' ,'alicekin@example.com', 'kins@1234', '2010-07-10'),
('U4', 'CharlieBrown','Charlie Bailey' ,'charlie.brown@example.com', 'brownsly@112', '2010-07-15'),
('U5', 'Emilykas', 'Emma Evans' ,'emily.33@example.com', 'emiclark@3435', '2010-07-20'),
('U6', 'DavidGreen','David Wilson', 'david.greenhouse@example.com', 'greencoral@336', '2010-07-25'),
('U7', 'SophillsBlack', 'Sophia Anderson','sophia.black@example.com', 'buckshot@33', '2010-07-30'),
('U8', 'Ryansclue','Ryan Thompson', 'ryan.blue@example.com', 'bluesclues@438', '2010-08-01'),
('U9', 'Olivia49','Olivia Beiber', 'olivia.gray@example.com', 'graypasston@4546', '2010-08-05'),
('U10', 'Danielhitman','Daniel Markson', 'daniel.purple@example.com', 'bestmarksman@001', '2010-08-10');

INSERT INTO PaymentMethods (PaymentMethods_ID, MethodName, Description) VALUES
('PM1', 'Credit Card', 'Visa, Mastercard, American Express'),
('PM2', 'PayPal', 'Online payment system'),
('PM3', 'Debit Card', 'Direct bank transfer'),
('PM4', 'Bank Transfer', 'Manual transfer'),
('PM5', 'Google Pay', 'Mobile payment'),
('PM6', 'Apple Pay', 'Mobile payment'),
('PM7', 'Cryptocurrency', 'Bitcoin, Ethereum'),
('PM8', 'Store Credit', 'In-store credit'),
('PM9', 'Gift Card', 'Prepaid card'),
('PM10', 'Cash', 'In-person payment');



INSERT INTO UsersPaymentMethods (UsersPaymentMethods_ID, User_ID, PaymentMethods_ID) VALUES
('UPM1', 'U1', 'PM1'),
('UPM2', 'U2', 'PM2'),
('UPM3', 'U3', 'PM3'),
('UPM4', 'U4', 'PM4'),
('UPM5', 'U5', 'PM5'),
('UPM6', 'U6', 'PM6'),
('UPM7', 'U7', 'PM7'),
('UPM8', 'U8', 'PM8'),
('UPM9', 'U9', 'PM9'),
('UPM10', 'U10', 'PM10');




-- Insert Orders Including Multiple Games with AED Prices
INSERT INTO Orders (Order_ID, User_ID, OrderDate, TotalAmount) VALUES
('O101', 'U1', '2024-02-01', 333.10),  -- (Horizon Forbidden West) 201.17 + (Cyberpunk 2077) 182.93
('O102', 'U2', '2024-02-02', 384.10),  -- (NBA 2K25) 201.17 + (WWE 2K25) 182.93
('O103', 'U3', '2024-02-03', 445.80),  -- (Spider-Man 2) 238.57 + (God of War) 207.23
('O104', 'U4', '2024-02-04', 384.10),  -- (Ghost of Tsushima) 220.20 + (Red Dead 2) 163.90
('O105', 'U5', '2024-02-05', 384.10),  -- (Forza Motorsport) 220.20 + (Need for Speed) 163.90
('O106', 'U6', '2024-02-06', 172.40);   -- (Minecraft) 99.00 + (Resident Evil 3) 73.40


INSERT INTO Publishers (Publisher_ID, Name, Country, Website)
VALUES
  ('P1', 'Sony Interactive Entertainment', 'USA', 'www.sie.com'),
  ('P2', 'CD Projekt Red', 'Poland', 'www.cdprojektred.com'),
  ('P3', 'The Pokemon Company', 'Japan', 'www.pokemon.com'),
  ('P4', 'EA Sports', 'USA', 'www.easports.com'),
  ('P5', '2K Sports', 'USA', 'www.2ksports.com'),
  ('P6', 'Naughty Dog', 'USA', 'www.naughtydog.com'),
  ('P7', 'Insomniac Games', 'USA', 'www.insomniacgames.com'),
  ('P8', 'Santa Monica Studio', 'USA', 'www.santamonicastudio.com'),
  ('P9', 'Sucker Punch Productions', 'USA', 'www.suckerpunch.com'),
  ('P10', 'Rockstar Games', 'USA', 'www.rockstargames.com'),
  ('P11', 'Capcom', 'Japan', 'www.capcom.com'),
  ('P12', 'Rocksteady Studios', 'UK', 'www.rocksteadystudios.com'),
  ('P13', 'Turn 10 Studios', 'USA', 'www.turn10studios.com'),
  ('P14', 'Polyphony Digital', 'Japan', 'www.polyphony.com'),
  ('P15', 'EA Sports', 'USA', 'www.easports.com'),
  ('P16', 'Electronic Arts', 'USA', 'www.ea.com'),
  ('P17', 'Mojang', 'Sweden', 'www.minecraft.net'),
  ('P18', 'Telltale Games', 'USA', 'www.telltale.com'),
  ('P19', 'Red Barrels', 'Canada', 'www.redbarrels.com'),
  ('P20', 'FromSoftware', 'Japan', 'www.fromsoftware.jp');

-- Games with platforms in titles and prices in AED
INSERT INTO Games (Game_ID, Publisher_ID, Title, Genre, ReleaseDate, Price) VALUES
-- RPG Games
('G101', 'P1', 'Horizon Forbidden West (PS5)', 'RPG', '2022-02-18', 160.20),
('G102', 'P2', 'Cyberpunk 2077 (PS5)', 'RPG', '2020-12-10', 183.50),
('G103', 'P3', 'Pokemon Legends: Arceus (Switch)', 'RPG', '2022-01-28', 146.80),
('G104', 'P20', 'Elden Ring (PS5)', 'RPG', '2022-02-25', 220.20),
-- Sports Games
('G201', 'P4', 'FC 25 (PS5)', 'Sports', '2024-01-10', 183.50),
('G202', 'P5', 'NBA 2K25 (PS5)', 'Sports', '2024-02-15', 220.20),
('G203', 'P5', 'WWE 2K25 (PS5)', 'Sports', '2024-03-05', 183.50),
('G204', 'P5', 'Top Spin 2K25 (PS5)', 'Sports', '2024-04-01', 146.80),
-- Adventure Games
('G301', 'P6', 'The Last of Us Part I (PS5)', 'Adventure', '2013-06-14', 183.50),
('G302', 'P6', 'Uncharted: Legacy of Thieves Collection (PS5)', 'Adventure', '2007-11-19', 146.80),
('G303', 'P7', 'Marvel''s Spider-Man 2 (PS5)', 'Adventure', '2023-10-20', 257.00),
('G304', 'P8', 'God of War Ragnarök (PS5)', 'Adventure', '2022-11-09', 220.20),
-- Action Games
('G401', 'P9', 'Ghost of Tsushima (PS5)', 'Action', '2020-07-17', 220.20),
('G402', 'P10', 'Red Dead Redemption 2 (xbox one)', 'Action', '2018-10-26', 183.50),
('G403', 'P11', 'Devil May Cry 5 (PS5)', 'Action', '2019-03-08', 146.80),
('G404', 'P12', 'Batman: Arkham Knights (Xbox Series X)', 'Action', '2024-03-28', 110.10),
-- Racing Games
('G501', 'P13', 'Forza Motorsport (Xbox Series X)', 'Racing', '2024-05-10', 220.20),
('G502', 'P14', 'Gran Turismo 7 (PS5)', 'Racing', '2022-03-04', 183.50),
('G503', 'P15', 'F1 24 (PS5)', 'Racing', '2024-06-15', 220.20),
('G504', 'P16', 'Need for Speed Unbound (PS5)', 'Racing', '2022-12-08', 146.80),
-- Survival Games
('G601', 'P17', 'Minecraft (Xbox Series X)', 'Survival', '2011-11-18', 99.00),
('G602', 'P18', 'The Walking Dead (Xbox One)', 'Survival', '2012-04-24', 73.40),
('G603', 'P11', 'Resident Evil 3 Remake (PS5)', 'Survival', '2020-04-03', 146.80),
('G604', 'P19', 'The Outlast Trials (Xbox Series X)', 'Survival', '2023-09-27', 110.10);






INSERT INTO Inventory (Inventory_ID, Game_ID, StockQuantity, WarehouseLocation) VALUES
-- RPG Games
('I101', 'G101', 100, 'Warehouse A'),  -- Horizon Forbidden West (PS5)
('I102', 'G102', 150, 'Warehouse B'),  -- Cyberpunk 2077 (PS5)
('I103', 'G103', 80, 'Warehouse C'),   -- Pokemon Legends: Arceus (Switch)
('I104', 'G104', 120, 'Warehouse A'),  -- Elden Ring (PS5)

-- Sports Games
('I201', 'G201', 200, 'Warehouse B'),  -- FC 25 (PS5)
('I202', 'G202', 90, 'Warehouse C'),   -- NBA 2K25 (PS5)
('I203', 'G203', 110, 'Warehouse A'),  -- WWE 2K25 (PS5)
('I204', 'G204', 160, 'Warehouse B'),  -- Top Spin 2K25 (PS5)

-- Adventure Games
('I301', 'G301', 220, 'Warehouse C'),  -- The Last of Us Part I (PS5)
('I302', 'G302', 130, 'Warehouse A'),  -- Uncharted: Legacy of Thieves Collection (PS5)
('I303', 'G303', 100, 'Warehouse B'),  -- Marvel's Spider-Man 2 (PS5)
('I304', 'G304', 150, 'Warehouse C'),  -- God of War Ragnarök (PS5)

-- Action Games
('I401', 'G401', 80, 'Warehouse A'),   -- Ghost of Tsushima (PS5)
('I402', 'G402', 120, 'Warehouse B'),  -- Red Dead Redemption 2 (xbox one)
('I403', 'G403', 200, 'Warehouse C'),  -- Devil May Cry 5 (PS5)
('I404', 'G404', 90, 'Warehouse A'),   -- Batman: Arkham Knights (Xbox Series X)

-- Racing Games
('I501', 'G501', 110, 'Warehouse B'),  -- Forza Motorsport (Xbox Series X)
('I502', 'G502', 160, 'Warehouse C'),  -- Gran Turismo 7 (PS5)
('I503', 'G503', 220, 'Warehouse A'),  -- F1 24 (PS5)
('I504', 'G504', 130, 'Warehouse B'),  -- Need for Speed Unbound (PS5)

-- Survival Games
('I601', 'G601', 100, 'Warehouse C'),  -- Minecraft (Xbox Series X)
('I602', 'G602', 150, 'Warehouse A'),  -- The Walking Dead (Xbox One)
('I603', 'G603', 80, 'Warehouse B'),   -- Resident Evil 3 Remake (PS5)
('I604', 'G604', 120, 'Warehouse C');  -- The Outlast Trials (Xbox Series X)

-- Insert Order Inventory Details for Each Order with AED Prices
INSERT INTO OrderInventory (OrderInventory_ID, Order_ID, Inventory_ID, Quantity, Price) VALUES
  -- Order O101 (User U1)
('OI101', 'O101', 'I101', 1, 150.17),  -- Horizon Forbidden West at discounted price
('OI102', 'O101', 'I102', 1, 182.93),  -- Cyberpunk 2077 at regular price
  -- Order O102 (User U2)
('OI103', 'O102', 'I202', 1, 201.17),  -- NBA 2K25 at discounted price
('OI104', 'O102', 'I203', 1, 182.93),  -- WWE 2K25 at regular price
  -- Order O103 (User U3)
('OI105', 'O103', 'I303', 1, 238.57),  -- Spider-Man 2 at discounted price
('OI106', 'O103', 'I304', 1, 207.23),  -- God of War Ragnarök at regular price
  -- Order O104 (User U4)
('OI107', 'O104', 'I401', 1, 220.20),  -- Ghost of Tsushima at regular price
('OI108', 'O104', 'I402', 1, 163.90),  -- Red Dead Redemption 2 at discounted price
  -- Order O105 (User U5)
('OI109', 'O105', 'I501', 1, 220.20),  -- Forza Motorsport at regular price
('OI110', 'O105', 'I504', 1, 163.90),  -- Need for Speed Unbound at discounted price
  -- Order O106 (User U6)
('OI111', 'O106', 'I601', 1, 99.00),  -- Minecraft at regular price
('OI112', 'O106', 'I603', 1, 73.40);  -- Resident Evil 3 at discounted price

INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
-- Horizon Forbidden West (G101) Reviews
('R101', 'U2', 'G101', 5.0, 'An absolute masterpiece! Horizon Forbidden West is everything I hoped it would be. The first game had a wonderful introduction to Aloy and her rise to save the world from derranged machines - Now in Forbidden West, her journey continues - Searching for a backup of GAIA to restore the biosphere and fulfill Dr. Sobek''s dream. 

Machines: Some of the classic machines have made a glorious return, seeing them in action again brought a smile to my face. With also an even bigger list of brand new machines, definitely got me by surprise. 

Skill Tree: The upgraded skill tree in FW is fantastic, so many new options to enhance Aloy''s skills - increasing her strength for upcoming battles. 

Weapons: The new weapons you find in different settlements are astounding - I keep finding better weapons as I progress through the game, allowing me to tackle the more difficult enemies, giving me a powerful edge.

Armor: The choices of outfits is vast - Now each selection of clothing has its own stats. No more are they just asthetic, but now they actually provide protection and adding their own extra skill - Each outfit has different stats - Which can be improved by upgrading at a workbench -- AND! You can now change the color of your outfit at a Dye merchant. 

Upgrades: In FW - Upgrading is essential - You''re now given the ability to upgrade your gear as well as your outfits - Strengthening and inhancing your abilities, making you OP as heck. Enemies will be running after they see the heavy gear you''re packing💪🏻

Story: The game being bigger than ZD - An impressive 98gb of memory installed onto your console - every gig is worth it - The story is absolutely amazing and just keeps on getting better. The character developement is beautiful - You can''t help but feel proud after seeing Aloy and her friends grow - Working together to save the world. 

Exploration: The world of Forbidden West is huge and it''s definitely worth it to slow down and explore. Mount up and take charge, Cauldrons, Side Quests, Machine sites and Rebel bases are everywhere. As well as new settlements occupied by interesting people to say the least. The exploration alone will take you some time to fulfill, but once you take it to the skies, the view is something to be simply amazed by. 

Overall: This game is beautifully designed - You can tell how much effort was poured into this software - I''m still running through, but I am enjoying every second of it - There are some tear shedding moments, but there are also times of victory and celebrations. I definitely recommend this game; literally to anyone who has inner rage they need to let out -- Or if you just want to escape from reality for 30+ hours.', '2024-02-20'),

('R102', 'U5', 'G101', 3.0, 'This game would be a masterpiece if it wasn''t for it''s disrespect and poor storytelling.

Before I rip into this game, let''s talk about what it does well. I have played few other games with an open world as beautiful and interesting as this one. For a console to pc port it ran very well on day one. The gameplay has evolved from Zero Dawn and feels better than ever before with a large variety of dinosaurs and better weapons and skills to use. And while I don''t like the writing, the character design and world building is top notch.

Now let''s talk about why I''m giving a masterpiece level game 3 out of 5 stars. 

When I say disrespect I mean that this game feels sexist towards men and the map is so gamey it makes the real places that it tries to represent unrecognizable. By sexist I mean I''ve played games that push female empowerment without putting men down as hard as this game does and as a man, it actually makes me a bit uncomfortable from dialouge designed to make men unlikable and scenes designed to make men weak while women get the exact opposite treatment and it''s like a troupe you grow to expect the more you play. And as for my complaints about the map, I''m from Colorado and I really don''t like how off the scale of everything is. In zero dawn you can run from Denver to redrocks theater in what, 2 minutes? irl that takes more than 2 hours and because of it, the map feels so ridiculous to me it breaks my immersion.

As for the bad storytelling, (SPOILER WARNING) I found myself rooting for Far Zenith over Alloy by the end of the game because of how ridiculous all of her victories feel, how her and Sylens bad communication turned half this game into a damn idiot plot, and how her comments feel immature and hypocritical considering how many people she''s killed and it what context she''s killed them, and how this game makes out the tribals to be the savage idiots far zenith makes them out to be even though it tries hard not to just because of little comments like ''most of my tribe dies by 30''.

Anyways, I give this game 6.8/10. If you''re a girl, especially a feminist who likes adventure, you may see this as a 9/10 but to me this game is aging like milk the more I play it because it sacrifices philosophical depth to force anti masculine power pro feminine power moments in there.', '2024-03-15'),

('R103', 'U8', 'G101', 4.0, 'Graphics 10/10
Combat 7/10
Interface 3/10
Controls 5/10

Amazing world ruined by a clunky interface that does everything but display pertinent information, combined with horrible control. Your either over stepping and falling off everything or not able to track airborn foes because to aim with a bow your zoomed in. 
They removed quest objectives showing on the compass and your now forced to try and find them on the edges of your screen. In fights anything not melee range or just over is not displayed on your hud, so you sit and spin trying to find where arrows are coming from or where that last machine that is still agroed but is behind a patch of tall grass. 
The difficulty is ramped up however some puzzles have a clueless feel (cauldron tau for example). 
Lastly collectables right at the start need items not aqquired till way later in the game. Some like to get everything done in one area then move on to the next, and its not possible at first. 
A lot more side quests (yay) however unlike zero dawn that feel they add to the story, these feel to detract. Your on a mission with (SPOILER SOMEWHAT) a very small timeline which will save all of earths population, so lets throw a side quest to save 1 person, or retrieve a family heirloom. Yeah those make sense. Zero dawn story felt that it lends itself to exploring and side quests, some of which made the main plot more enjoyable. Here side quests just feel extra. 
Overall awesome game with amazing story twists, just wish the controls were improved and the hud was more informative.', '2024-04-10');
INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
-- Cyberpunk 2077 (G102) Reviews
('R104', 'U1', 'G102', 5.0, 'The game has been in production for 8 years, in my opinion i feel like they focused 95% of this time creating the perfect story with perfect characters but only 5% on making sure the game actually runs, this game became in my opinion the best campaign in a game ever created(it used to be the last of us for me) even though it''s not as heartbreaking and emotional as tlof, the story is just near perfection with amazing characters, emotional moments, and an amazing ginormous world with side quests that feel like main missions, one time I mixed the missions and I spend over 4 hours doing side quests and I didn''t even notice because of how good written they were, they did not feel like just a random side quest but a unique story that did in fact have an impact on the world and the story. But of course, nothing is perfect, as I stated before, this game has many problems when it comes to gameplay, the game was obviously not ready to be launched but the executives made sure the game was launched because they didn''t want to delay it for the fourth time, at first the game had an enormous amount of bugs, it''s either people spawning in front of you, textures not loading, camera been stuck in place and many many more, I do not know when you will be reading this, cd project is doing their best to make sure the game gets fixed and depending on when you see this the game will be in a really good shape. The gameplay is good, combat is fluid not hard to understand, progression is also not a bad thing about this game also. So to summarize everything up, the story, there are no words to describe it, it''s so so close to perfection, the only problem is the bugs and glitches but they can always be patched, so right now as in general, I would give the game an 8.5/10 just because of the bugs if they get fixed then mark my words this game will go down been one of the best games ever created and probably the game of the decade. And so you know I have about 80 hours of gameplay at this moment but every day it passes will probably have 15 more hours because of how addictive it is and once you start playing it you will not be able to stop. and if you got this far congratulations and I hope you have an amazing rest of your day.', '2024-02-25'),

('R105', 'U4', 'G102', 3.0, 'Some thoughts from a player with 100+ hours in thus far: Unacceptably buggy with a main storyline that''s great but far too short. Side jobs/gigs and world events are very hit or miss in quality; some standouts, for sure, but most are just copied and pasted all over the map with a few little things changed here and there to make it all seem more varied, and the game overall more substantial in its content, than it actually is. Soundtrack is one of the best ever made in any medium (I''ve been listening to it even when not playing the game for weeks). Good voice acting across the board with some truly excellent performances such as those by Keanu Reeves as Johnny Silverhand and Rome Kanda as Takemura. Graphics are great (on PC, particularly) but the aforementioned bugginess very regularly hinders your appreciation of the visuals (things will glitch out in distracting ways in cutscenes more often than not, for example). Gameplay has been the game''s saving grace for me: the gunplay and quickhacking dynamic is very enjoyable so it''s made drudging through the "meh" stuff (which, again, makes up a lot of the game) still enjoyable enough to play. Overall, it''s a "good" game. There''s the potential for a great game here but it''s nowhere near as polished as it should be (it may actually be worse than anything Bethesda has ever put out; I''ve never, ever had to reload saves because of something breaking more than I have in this game) and there''s not enough actually great content in it right now. For a game that took 8 years to make, it''s just too skimpy on the excellent content we know for a fact CDPR can deliver. Play it in a year when it''s been fixed and has been updated with a lot more of the main story-level content (if the Witcher 3''s DLC is any indication, they should deliver more of that by then).', '2024-03-10'),

('R106', 'U7', 'G102', 3.0, 'Long story short. Gameplay like fighting, exploring, driving feel pretty good. The visuals are great (playing with a high end comp running on a 3070), the lore of the world feels great, with cool characters and things to see. However besides for an extraordinary few cases the quest writing doesn''t feel up to normal CDPR standards, V is not nearly as interesting as Geralt, and that''s because you''re not really playing your own role in this game, you''re playing through V and Johnny''s story. The gun rarity and crafting system is pretty lame tbh, especially when there are things like legendary drops with random stats and just an uninteresting way of crafting. The attributes rarely affect anything outside of combat or the governing skill, sometimes affecting dialogue and decision making in a meaningful way other than strong arming or adding something about your technical know-how. The ending I saw was pretty cool at first but after what I thought was the end adds a disappointing scene where they taunted an epic mission in front of me. Gotta play the other endings to see but I feel like the RPG where decision making matters would be better in this game. That being said there is incredible potential for CDPR to make this a great game. Right now though they need to fix this for previous console owners.', '2024-03-20');

INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
-- Pokémon Legends: Arceus (G103) Reviews
('R107', 'U3', 'G103', 4.0, 'Its a pretty good game there a lot of things that I would have loved to see in this game and aside from the tiny pokedex compared to other Pokemon games everything you did you cant really blame them for. I have to say the visuals are horrible for how big of a franchise Pokemon is, You can argue that it shouldn''t have good graphics since its a cartoony Pokemon game but with how differently the game feel to play than traditional Pokemon games I dont see it as right, especially since it looks worse than breath of the wild which is probably what they were inspirational form. and the games physics engine strongly disagrees with slopes which are essentially every where. The soundtrack is absolutely amazing with the central village having strong ghost of Hiroshima vibes ( I know I spelled that wrong), The new format for combat is really cool and I feel like the trainers have improve as now they at least have an excuse for only having one Pokemon. Speaking of trainers I think that although it makes sense for them to have Pokemon that one Pokemon is now a bit too drugged up than it should be as now the style of combat is just keep sending out Pokemon until it dies as almost all of your Pokemon will get on shot even if you use status moves or increase defense. The new boss fights are amazing although extremely repetitive for people more experienced with games like dark souls. The new style of combat of not having a turn based rpg but rather a "speed bar" based rpg with ways to raise the speed bar faster than usual does work well it leads to you encountering a trainer without knowing they would be there as they popped up during a cut scene and now your first Pokemon gets hit by a super effective attack before you can switch out or do anything besides watch unfairly killing of a random Pokemon.', '2024-02-28'),

('R108', 'U6', 'G103', 4.0, 'Short version of review:
Pros: 
- new mechanics 
- catching Pokémon is fun now
- research focus vs battling

Cons: 
- Typhlosion is ugly
- music is kinda bad and repetitive (but it kinda always was)
- drowning in pointless dialogue 
- some tasks and side quests are tedious', '2024-03-05'),

('R109', 'U9', 'G103', 4.0, 'A gigantic improvement from the last few Mario Party games from 9 up to The Top 100. The original concept is kind of almost back. The minigames were also a lot more entertaining. With the inclusion of Team and Ally Minigames that includes The Allies helping out their fellow player that collected them. There was also some fun modes outside of the main course. The roster also have a variety of characters to play as without being too repetitive. There are a few let downs though, first, there''s only 4 game boards in both Team Party and Mario Party. The Power Stars cost is too low and should have been a way to increase the price for difficulty or turn purposes. The Bonus Stars at the end aren''t as special as they were too. But there''s always one thing that will always be entertaining. A minigame called Slapparazzi. Where you take pictures of beating up your favorite (maybe even least favorite) Mario characters. And of course you can use them for meme pictures if taken at the right moment.', '2024-03-15');
INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
-- Elden Ring (G104) Reviews
('R110', 'U2', 'G104', 5.0, 'Elden Ring is nothing less than a Masterpiece. I had never played a souls game before this and wow am I glad I picked it up after speculating about whether it would be as good as the hype around it was on release.
First off, this game is the most beautiful game ever. The world building, art style and use of beautiful buildings and vistas aswell as sheer size of the map form together a beautiful concoction for players to navigate. I loved travelling the world, and discovering new areas, seeing all the new enemies in each little pocket of the map, and seeing just how far the map goes. As I quickly learnt, FromSoft hide some of the best content of their games in secret parts of the maps, with the underground areas being some of my favourite.
The combat was very challenging for me at first. You get those moments of ''I can''t do this'' and wanting to quit when you are bested by a colossal halberd wielding beast, though taking my time to learn and conquer the mechanics, the anguish in facing difficulty is heavily rewarded when you fell an big boss - Just nothing beats that feeling. The unique variety of bosses in this game is astounding, with some of them housing some of the best spectacles in gaming. (Placidusax is definitely my favourite)
I ended up 100% ing this game as I wanted to experience everything FromSoftware was serving me, and I still can''t get enough (so excited for the DLC). I loved it so much I am currently going backwards through their games, having already 100%ed Sekiro, and currently on DS3!

If you love video games, you have to give Elden Ring a shot. It is so different to anything I had experienced before, but I would pay any amount of money to go back and experience it for the first time again. It is a emotion filled journey that every fan of gaming needs in their life!', '2024-03-01'),

('R111', 'U5', 'G104', 5.0, 'This game is absolutely incredible I know that can be viewed as an over used enology in the gaming community these days which I don''t take as a bad thing in the slightest but as a souls fan I would not call myself a veteran though I''ve played all of them with the exception of the original demons souls and some of them I''ve played multiple times, DS3, Sekiro and bloodborne being amongst my top favorite this game absolutely sores among them in my opinion this game deserves every single highly rated review it gets, give this game all the awards the sheer scope and scale of this world is absolutely astounding truly it is hard for me to wrap my head around the fact they fit this game into 44GB''s of data I''m nearly 80hrs in at level 102 and I have A LOT of the map/world uncovered but even within those areas It''s almost scary to think about all of the things, bosses, secrets and areas I have not discovered yet. That said I feel I should mention that I''m the type of gamer that goes absolutely hard exploring in games like this that I love so if your happy to hear about my time put into it or weary because of it that''s mostly on me your mileage may very but I want to milk and squeeze this game I want to enjoy all it has to give and then some. I cannot wait to jump into new game plus and see how that fairs or excels in comparison to the previous souls games. The world is mesmerizing the game is utterly and completely ridiculously challenging but if you have the patience and determination to push through and if need be look up some key item and upgrade material locations you will be an absolute animal in no small frame of time but it will all be so enjoyable and worth it. New favorite game of all time.', '2024-03-10'),

('R112', 'U10', 'G104', 5.0, 'In short, if you haven''t got the game yet (it''s on sale at the minute) and you''re like me, never played a fromsoft/soulsbourne game, usually play games on easy or normal - I''d still 100% buy this game. One of the best I''ve ever played.', '2024-03-20');
INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
-- FC 25 (G201) Reviews
('R113', 'U1', 'G201', 1.0, 'AN UNFORGIVABLE FAILURE.

I have never experienced such discard and carelessness for a community who is hunger for something real. EA has shown over and over again, that their top priority is making a game that takes away your valuable time and money intentionally. Yes, intentionally, I repeat they have intentionally ruined the player experience for which ever reason they had in mind. For years they have given us the exact opposite of what we deserve as a football community. Knowing the response from the community has given for years. They have not cared one bit to do anything for the people. It''s a monopoly and casino based system. These people are rats and don''t care about your speculation one bit.', '2024-01-15'),

('R114', 'U4', 'G201', 1.0, 'If I could give EA Sports FC25 zero stars, I would. This is hands down the worst soccer game I''ve ever played. First, the gameplay is absolutely broken. The controls feel sluggish and unresponsive, making it impossible to have any real control over your players. Every match feels like a frustrating mess of misplaced passes, ridiculous AI decisions, and infuriating bugs.

Speaking of AI, it''s a disaster. Opposing teams are either superhuman, intercepting every pass and making flawless plays, or complete idiots who just stand around doing nothing. My teammates? Useless. They refuse to make runs, constantly get caught out of position, and seem to have no awareness of the ball or their surroundings. It''s like playing with mannequins.

Then there''s the graphics. For a 2024 game, FC25 looks shockingly outdated. Player models are generic and stiff, animations are clunky, and the stadiums all feel lifeless. There''s no immersion here, just a bland, dull experience with almost no attention to detail.

The bugs are endless. I''ve had matches freeze mid-game, player models glitching through each other, and replays that don''t even show the right moments. Even worse, the online modes are practically unplayable due to lag and constant connection issues. Good luck trying to play a smooth match online without being booted out or facing severe lag spikes.

And of course, EA couldn''t resist cramming in microtransactions. Ultimate Team has become a complete cash grab, with pay-to-win mechanics making it impossible to compete unless you''re willing to dump serious money into buying packs. It''s not even fun anymore—it''s just a grind to get anywhere without paying extra.

Overall, EA Sports FC25 is an absolute failure. Between the broken gameplay, awful AI, outdated graphics, endless bugs, and greedy microtransactions, it''s clear that EA only cares about profit, not delivering a quality soccer experience. Do yourself a favor and avoid this game at all costs. Total waste of time and money!', '2024-01-20'),

('R115', 'U7', 'G201', 1.0, 'Rating: 1/10

EA has officially taken football gaming to a new low. EA FC 25 isn''t just bad. it''s a scripted, buggy, and frustrating mess that feels more like a casino than a football game. If you''re thinking about buying it, don''t waste your money.', '2024-01-25');

INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
-- NBA 2K25 (G202) Reviews
('R116', 'U3', 'G202', 1.0, 'I''ve never written a review in my entire life but this game deserves a review. It was 60% so I thought I would download it and try it since I''ve been playing 2k24 for a while. 

First things first why am I missing wide open layups there should be no reason for a basketball game to make me miss a layup when there''s no one contesting at the rim.

Secondly the shooting is absolutely horrible, in other games having a 68-70 three means you can n consistently hit open threes, but this game you can''t even shoot an open three with an 85. Every release time feels the same I''ve tried multiple "top jump shots for 2k25" and they felt the same not to mention all the visual cues make no sense and the greens are so inconsistent. In past 2ks it took maybe a couple min to at least somewhat understand your jump shot and the timing, but this game is so confusing and so inconsistent you can''t even find the timing.

Lastly, in past 2ks it would penalize you for reaching or jumping when someone pump fakes but this games a new level, I press x to get a steal or attempt to get one and my guy sits there frozen for about three seconds before I can even turn, why do I sit there and have to watch him score just because I went for a steal.

Save your money, don''t but this trash game. Even if it comes out for free save the 100+ gigabytes for something enjoyable. I had zero fun playing this and will most likely never return to another 2k after this horrible game. Count your days Ronnie and Mike wang.', '2024-02-15'),

('R117', 'U6', 'G202', 1.0, 'A game has to be balanced. You guys just buy a 200 dollar game and spend 100+ per build that''s like spending money to buy a PlayStation 5 ea year make it make sense. Yeah it maybe a bit smother but when corporate greed takes over. 2k15/16 was the only game where you can grind and it be slightly balanced between VC micro transactions and leveling ur player. VC should only be for swag. Remember the days you go full games and not have to pay add ons. There''s no true gamers just sheepeople that spend all their hard own cash or get paid for reviews. We''re not buying it anymore I''m never spending money on 2k until they value their customer instead of using as their cash cows and dropping bricking and broken games on launch every year and yall swear it''s good then they patch things left and right and destroy they game. They barely have a solid vision. To keep the game balance and fun. Too many years of bad business NBA 2k needs to die and something else come from the ashes like a fan made vol 3 street. There''s been no competition to improve 2k it''s like IPhone they only release the good  ever couple years when their player base drops instead of providing a quality game is it that bad to ask for the balance we''re not kids and u want us to pay our way to 99 is laughable we paid 80+ and more for the game each year for micro progression in quality is backwards asf and people who don''t get that don''t work and actually have a life.', '2024-02-20'),

('R118', 'U9', 'G202', 1.0, 'I would rather drink battery acid than play a more underdeveloped, copy and paste, pile of vomit that 2k25.

MyCareer 
You like making builds right? GO SPEND 110 to grind it for free while everyone is a 99 overall. So let''s say you spend your hard earned money to get to 99 overall. Guess what? YOU STILL HAVE TO PUT OF 60 HOURS OF YOUR LIFE FOR THE BADGES JUST FOR THEM TO NOT WORK.

MyTeam 
At this point just call it my gambling addiction because that''s just what it is. Very low chance you get any good cards. You are better off actually gambling in Vegas then spending a single cent on this disaster of a game. Spend as much money as you want, it won''t change a damn thing.

Play now online
Yeah skill based is so messed up. I started my first game with a record of 0-0 only to go 0-28. Not every player I went against just so happened to be a 114-7 win ratio. Games so unbalanced that it makes the judicial system look functional. 

Look whoever reads this or is thinks about buying. USE YOUR EYES AND LOOK AT MOST OF THE REVIEWS BECAUSE THIS GAME IS NOT WORTH THE 326 HOURS I HAVE PUT INTO IT. LEARN A LANGUAGE, INSTRUMENT, or here''s a good one, HOW TO PLAY THE  SPORT.', '2024-02-25');

INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
-- WWE 2K25 (G203) Reviews
('R119', 'U1', 'G203', 5.0, 'I think 2K25 is the best wrestling game in years. The gameplay is so smooth, the graphics are the best they''ve ever been, the wrestlers look great, the Underground and Bloodline Rules matches are great & fun new additions, the Intergender matches are fun, MyRise is very good this year, Showcase is the best it has been in forever and overall, this game is just a beautiful wrestling experience. The microtransactions are quite terrible but outside of that, this is the game we''ve been waiting for. 2K22, 2K23 and 2K24 were all great as well but 2K25 takes everything to a whole new level. I have absolutely loved it ever since I started playing on March 7th when the Deadman & Bloodline Editions were released. 

I can''t wait to see what they do with 2K26 next year. I am sure they will add even more new features and I am excited to see what those could be. What a string of games and it just keeps getting better and better.

9/10 for me', '2024-03-10'),

('R120', 'U4', 'G203', 4.0, 'I''ve been playing since last week with early access, It''s a very fun game. Not perfect, however compared to a few years back the game has improved, the mechanics, the rosters, and I love doing my GM Mode, drafting a roster with a limited budget, making big matches, starting new rivalries,  doing role changes and call outs, doing trades with other brands, and the fact the mode doesn''t end I just want to keep playing. I think it''s worth the $70 for someone who loves wrestling. The roster is big, can unlock more along the way. You can light tables on fire, throw opponents off the cell, do a casket match, triple threat, fatal 4 ways, royal rumble, iron man, last man standing, etc if you''re a big wrestling fan I think this game will satisfy your needs. The possibilities are endless.', '2024-03-15'),

('R121', 'U7', 'G203', 4.0, 'I like it buuuuut….WWE 2K25 feels like a copy-paste job with minimal improvements. I am enjoying the inter gender matches, women bleeding was definitely needed for the longest in these games. Camera angles for entrances are good. MyRise is the best it''s been in years, making it the only real highlight. However, the Community Creations Suite is underwhelming, The Island is a blatant cash grab, and Showcase Mode is boring. Bugs are still present like Jey Uso''s entrance mistake from last year making a return which makes the lack of innovation even more frustrating. The overall gameplay pace feels sluggish like the effort to put on 5 star matches, and while animations are smoother, it doesn''t feel like a super major upgrade decent enough . If you''re not into MyRise, this one isn''t worth full price. Just a free idea if anyone reads this from the Devs. Take a year, because that when you work best to gather everything and produce good work, improve limits. I understand the whole not increasing the slot limits for CAS because you want us to be able to play with base roster but change it to whether you want to keep the images of downloaded superstar or not, when it comes to music. It''s simple give us that feature to be able to use on our superstars and when we upload the wrestler it doesn''t have their music that way you avoid licensing issues.', '2024-03-20');

INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
-- Top Spin 2K25 (G204) Reviews
('R122', 'U2', 'G204', 4.0, 'I''m a huge fan of tennis games and for me Top Spin 4 was the best of all time. Recent tennis additions on current gen consoles were okay but not the same in terms of gameplay and content. I almost wanted to buy another Xbox 360 just to play Top Spin 4. Top Spin 2k25 is a welcomed addition to current gen and is a FUN game to play. It may not have tons of pro''s or legends to choose from and the graphics may not be as flashy as you''d like but I''m ecstatic that there is a great Tennis game that can hopefully only get better with editions to come. Mechanics are slightly different but so much easier to hit shot variations and also encourages coming forward to the net for those lethal volleys whereas in the past I was always worried about the delay getting to the net and mis-timing the shot. Overall it is a thrill and I''m for one glad that there is a decent game for fans of the old Top Spin franchise.', '2024-04-05'),

('R123', 'U5', 'G204', 4.0, 'Huge Top Spin fan here, since Top Spin 3 back on the ps3, so I probably have a bias towards it; what I will say however, is that it would be good if they add more players; I play against Medvedev in almost every final final and I''m in year 17, it gets boring after a while just going against him; I dont loose to him, but is just boring seeing him every time; I missed old top spin in the sence that in the finals you could play against Rafa, Fed, Djoko, Murray (not the great value one we have in the game) etc. Here you play against Medvedev mostly in finals and it just dont feel the same in that sense. In terms of gameplay, it reminds me a lot of passed Top Spin so its a 10/10 for me; love the gameplay and mechanics, but the repetitiveness against Medvedev makes me give it a 4 star.', '2024-04-10'),

('R124', 'U8', 'G204', 5.0, 'I''m upgrading my 4 to a 5. After the learning curve has been passed, this game is tennis nirvana. Not the virtual tennis arcade nonsense. This is complicated and winning a point makes me scream out. I lost a tough 5 set match today but absolutely loved the cat and mouse. Drop shot to draw him in and then pop one over his head. It was an incredible chess match.', '2024-04-15');

INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
-- The Last of Us Part I (G301) Reviews
('R125', 'U2', 'G301', 5.0, 'After initial skepticism regarding releasing this title yet again, playing through the game left me satisfied and impressed by a remake that amounts to more than a facelift. Visually, the environments, lighting and animation is stunning whilst the controls and mechanics remain faithful to the original. There were fundamental issues upon release with attacking animations and enemy interaction, but, thankfully, these were fixed by a comprehensive patch. Revisiting a game that many regard as a masterpiece is often a risky prospect, but Naughty Dog have delivered. The story, pacing, emotion and bitter-sweet tone of the original remains in tact, whilst the atmosphere has been boosted by the beautiful graphical presentation. Reflections in water, blood and glass are more accurate, shadows sharper, distant buildings fleshed out, interiors full of assets, materials rendered with ultra realism, etc, etc. The ability to smash windows, vending machines and glass doors adds a satisfying level of immersion to the experience, despite not being an important mechanic. A small complaint would be the slight blurring, or loss of fidelity when ever the camera is moving, which I found initially fatigued my eyes as I strained to scour the environment for items or distant enemies. It''s unpleasant and makes the whole image look muddy whilst dulling the saturation of the colours. Overall, this retains the status of a masterpiece, keeping everything great about the original whilst adding enough to make the experience feel more polished and accomplished.', '2023-09-05'),

('R126', 'U5', 'G301', 5.0, 'Once you play the remake you won''t be able to go back to the PS4 remaster. The amount of visual detail that was in the Last Of Us Part II has finally been put into The Last Of Us Part I and that alone makes more of a difference than you might think. I never thought graphics alone would make much of a difference on a game as old as TLOU but this game proved me wrong. The faces are more realistic looking and the gore is just absolutely amazing. Along with the visually stunning graphics it seems the physics are better and while Ellie still ran out in front of the enemy AI at times, it wasn''t near as bad as the original or the remaster which helped keep me immersed into the world of TLOU. 

PRICE: Well, this game was remade so my personal opinion is that it is definetly worth full price. HOWEVER, I myself could never justify spending $70 on a game let alone for the standard edition but that''s just me. (I was gifted this game) The only time I spent more than $60 on a game was RDR 2. That might sound hypocritical but I''ve been a fan of the Red Dead series since Red Dead Revolver. (2004) 
Ultimately the price tag is going to be very controversial to those who''ve already bought the game for the previous generations of consoles and it is up to you to decide what this game is worth. That being said, if you''re reading this and have never played The Last Of Us...
BUY THIS GAME IMMEDIATELY', '2023-09-10'),

('R127', 'U8', 'G301', 5.0, 'THIS IS THE BEST WAY TO EXPERIENCE ONE OF THE BEST GAMES OF ALL TIME! The Last of Us will always be one of my favourite video games of all time, I''ve lost track of how many full playthroughs I''ve done of the original/remastered versions of the game, but I''ve probably beat the game around 30 times and I''ve put over 400 hours into the remastered, and I think the game was very close to perfect, and this remake allows the game to become even closer to being perfect. In 2013 Naughty Dog was limited by the technology of the time on PS3, but now with this PS5 remake they were able to fully reach their original vision for TLoU. I completed the main story for the remake already, and I loved every second of it. The Last of Us Part I shows what The Last of Us would''ve been like if it released in 2022 instead of 2013, and it''s beautiful. The added accessibility options are incredible as they allow more players the ability to play this game, because some people might not have been able to play the original game due to the lack of accessibility options at the time, so this remake definitely justifies its existence for many reasons. This remake keeps the same amazing story, performances, and soundtrack as the original, while improving every other aspect of the game. The Last of Us Part I is the definitive way to experience The Last of Us, the graphics, attention to detail, sound design, gameplay, AI, UI, character models, accessibility options, and more are all way better than in the original and remastered versions of the game. Also the haptic feedback and adaptive triggers are awesome, they definitely add more immersion to the game, same with the 3D audio. People shouldn''t be leaving reviews of the game without playing it, even if you''ve played the original/remaster if you haven''t played the remake you shouldn''t review it because the remake technically counts as a new game, so if you''re someone who''s thinking about getting this game please only listen to the reviews from people who have actually played and completed The Last of Us Part I remake, as someone who completed it I think it''s amazing and worth it. (10/10)', '2023-09-15'),

-- Uncharted: Legacy of Thieves Collection (G302) Reviews
('R128', 'U1', 'G302', 5.0, 'It''s okay you''re getting two games uncharted 4 the better one of the collection in my opinion and uncharted Lost legacy the spin-off one starring Nathan''s friend cloie and that said it''s kind of underwhelming Nathan is barely referenced you see some callbacks to uncharted 2 and other uncharted games that said this is one of the shortest if not the shortest game in the franchise uncharted 4 is one of the best games in the franchise and lost legacy was the worst of the franchise', '2023-10-01'),

('R129', 'U4', 'G302', 4.0, 'I have never played Uncharted in my life but the way this game turned out was just mind-blowing. I regret that it took me this long to play this game. Even though we get 2 games I felt Nathan''s storyline was more interesting.', '2023-10-05'),

('R130', 'U7', 'G302', 5.0, 'Uncharted 4: A Thieves End and Uncharted The Lost Legacy are the first two games I played from my PC. Aside from the Nathan Drake Collection and PS Vita''s Uncharted: Golden Abyss, Uncharted: Legacy Thieves Collection goes straight to the point of the two games. I don''t even know the full story of the Nathan Drake Collection, including Golden Abyss, but I assure you the gameplay of those two games is the same, very realistic, and fun. The scenery in the game glorifies the areas in the game. The combat for melee and range is limited but a bit realistic having to pull melee attacks with just only one attack button but pulling off amazing moves including buddy-up moves and range for having limited space of weapons one for primary and the other secondary which still gives the realistic feel and the climbing system felt a bit more like Assassin''s Creed but using a personal rope swing. The boss battles here may be too basic but it was challenging. Mostly the levels in the game focus on climbing so if you don''t have acrophobia then these games are something that you need your hands on

Uncharted 4: A Thieves End
I don''t know anything much about the previous stories of Nathan Drake''s adventure but I assure you that fights here in the game started amazing where everything is about the long-lost treasure of Henry Avery. From the point the prologue starts in advance from adventuring to an island the next level shows off young Nathan and the present time mostly like years ago before the island adventure I get to see an amazing prison escape until it reaches a pirate sword fight in the final chapter. Not to mention almost all other parts of the chapters so many interactable parts but mostly in Chapter 4 and the Epilogue. And just like in the previous old games, Nathan writes notes using his book for his adventure. The chapters were amazingly long enough I loved how much the storytelling has to offer based on the previous Uncharted Games which I have not played yet.

Uncharted: The Lost Legacy
The same gameplay and combat as Uncharted 4: A Thieves End but unlike the fourth game, The Lost Legacy focuses on the story of Chloe Frazer who searches for the Tusk of Ganesh. Unlike Nathan, Chloe uses her phone for collecting notes by taking pictures and that side mission of finding the Queen''s Ruby was worth it so I can see the treasure properly wherever I go only one chapter has an open world level and that part of the game was a bit short and it had a bit few glitches but the best part of this game is that I get to use a silenced pistol I can be stealthy in range whenever I want and I also loved the combat with having flexible animations.

In conclusion, both games are absolutely the best temple adventure games with the amazing graphics this has to offer. The playstyle may look simple but it becomes challenging and amazing both at the same time. The only problem that this game does not have is the multiplayer mode.', '2023-10-10'),

-- Marvel's Spider-Man 2 (G303) Reviews
('R131', 'U3', 'G303', 5.0, 'This is probably the best game I''ve ever played. It was so satisfying to see some of my favorite characters show up in various forms. I did not expect this game to surprise me, but it did, many times.

Everything is stellar, from just swinging and gliding around New York, to squaring off against a multitude of classic Spider-Man villains. So much story left to tell here.', '2023-10-20'),

('R132', 'U6', 'G303', 5.0, 'Easily one of the best games i have ever played.The story is amazing, i have waited 7 months to play this game and managed to not have it spoiled for me and let me tell you it had me on the edge of my seat at times wondering what going to happen next! The introduction of new characters is great, they fit into the story so seamlessly and its nice to see some old characters return or make cameos throughout the story. Gameplay i thought was actually really difficult at times but thats what i loved about it, the game was fun but also a real challenge whereas i dont feel like the first 2 games were that hard especially the boss fight, this games boss fight really kicked it up a notch and i found myself being stuck on some of them for at least half an hour, but it makes it feel that much more satisfied and relieved when you do actually finish them. Graphics like the first 2 games were really good and the fluidity of the game is really good at no point did i discover any bugs or glitches during my play through which you sometimes do when playing single players games. Overall i''d give this game a 9.5/10, it was almost perfect i just wish the story was a little bit longer.', '2023-10-25'),

('R133', 'U9', 'G303', 5.0, 'Spider-Man 2 met my surpassed my expectations. Every scene was of Hollywood quality. (NO SPOILERS)

(Gameplay) is 9.7/10 they add many aspects such as a fully fledged out skill tree for both individual Miles and Peter and one combination tree. Here you can level up special abilities and some combos. The aerial combos are well diverse to make the game feel fresh. Not mention you have gadgets that you don''t have to pause time to switch but it''s seamless real time gameplay.

(Graphics) are 9.6/10 The graphics are an A tier quality in fidelity mode you can see the fine detail in the suits of the characters. The point that stands out the most is hair on the characters. Each scene in the world had great textures, it feels like they put a clean slate on New York. Facial Macao is well done during the cut scenes you feel the gravity of all the characters emotions. The lighting is done well in according to the daylight and even in dark places.

(Bosses and Enemy quality) 9.8/10 Spider-Man 2 features a number of new enemies such as the hunters, sandmen, symbiote, and classic robbers. There is a boss for each of these enemies except for the robbers. Some bosses will take you by surprise. The amount of bosses in this game put a smile on my face because there was something new to challenge me, and multiple bosses have different phases where they get stronger.

Story is a (9.9/10) (No Spoilers) The story was phenomenal because it answered all the questions from two previous titles. It all made sense and the new villain was interesting. New villains are introduced to the game but are part of the Spider-Man universe. Each villain gets their respected stories. A lot of events happen in this game and most of it focuses on Peter 75% of the story and Miles gets 25-30% of the story. Although this is fair because Miles Morales had his own game. All in all Insomniac Games meshed the duo together to bring a fun, serious, action packed game that covers all aspects of the universe. I can''t believe there is this much content in 100gbs.

FINAL RATING: 9.7 OUT OF 10', '2023-10-30');

INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
-- God of War Ragnarök (G304) Reviews
('R134', 'U1', 'G304', 5.0, 'I''m a casual gamer , if you''d asked me 13 years ago and I would have laughed because I was anything but casual . Now I''m an adult and have a career, family and bills . With that being said , I am not easily sold on purchasing games and giving my little free time to them . It''s far easier to play a few matches of whatever fps shooter and call it a night . Requires no thought . This is the first story driven game I''ve played in well over a year . It is truly a masterpiece. The visuals are good, the story is immersive and offers fantastic character development. A slew of characters to partner up with . The dialogue is A+, not just in the cut scenes but as you roam through a given level . The characters often have conversations that deepen the lore, the development and sometimes goof off . The mechanics are great as well. Something is SO satisfying about comparing how lunky the chaos blades start out , to where they end up . The combat is so seamless and feels true to the GOW series , even the old ones . The new weapons are fun and though it doesn''t FORCE a them down your throat , there are times that you just use them and just might find they are entertaining, but it never takes the chaos blades from you . The upgrading is great . I find that the system is not overly confusing, there are plenty of options and possible okay styles to suit you . Atreus feels useful , and playing as him was a shocked me with how enjoyable it was . I can''t express enough how great this game is . As someone who played the first 3, and the newest two - the revamped versions are just unbeatable . It takes all the awesome concepts of the first games, and doubles down with a deeper plot with intense substance . The originals did that too , but it was often overshadowed with Kratos just being a dick - I get it that''s who he was but it did get old . Get this game - you will not regret it . Just an absolute joy from start to finish.', '2022-11-15'),

('R135', 'U4', 'G304', 5.0, 'As a person who is playing this game as the second game of the Franchise (first being God of War 2018 obviously), this is a solid game that I would strongly recommend. :) Let''s break down:

1. Story: The most crucial part of any single-player Video game is of course story. Talking about the same, I would say this one completely nailed it. It is a direct continuation of the first part where the Norse mythology is continued and we basically beat Odin and overcome his Evil Plans blah blah. But lots of twists (won''t spoil it), turns and adventures to keep you fully engrossed all the time. Even the side-missions (I mean not all) are genuinely worth your time

2. Gameplay: Definitely an upgrade over the first part. Lots of new gear (Spear is so cool), armors, set of moves and my favourite new skill tree. This genre of game is something I always like. The best part is.. it is challenging (At Hard difficulty, not hardest) which gives you an overwhelming satisfactory feeling after defeating boses or even when you discover a new loot.

3. Graphics: There is not much to say about them. They are as beautiful as the first part. There are Stunning Visuals and excellent scenery.

4. Performance: It worked like a charm for me. FYI, I have a 3060 laptop GPU and get 60fps on 1080p medium setting ALL the time. Good optimization.

5. Miscellaneous:
Depth of the characters, dialogue delivery, thier emotions.. they are just wow...

All in all.. I would say.. man.. Go for it.. :)', '2022-11-20'),

('R136', 'U7', 'G304', 5.0, 'Simply an amazing game, immerses you into something you have never get before. I remember loading up God Of War (2018) and it was remarkable, like a new journey, but God Of War Rägnarok brings this feeling to another level. Character development, plot twists that are beyond your comprehension, scenery that puts real-life to shame, darkness in the eyes of the villains, incredible orchestra that glimmers in your ears; i really cannot express how unique and beautiful this game is. 

I haven''t heard one single negative thought about this game, I''m looking forward for what the developers create with the broadened world that awaits our main characters, which may i say, the cast is so carefully picked for the difficult roles but they play the part incredibly well, such shear emotion and dedication to something that we never foreseen in the past.

I really want everyone to experience this game and tell me how they felt; it''s such a gritting, painful, heartbreaking, tense, magical, joyful, and once again; beautiful path.

10/10.', '2022-11-25'),

-- Ghost of Tsushima (G401) Reviews
('R137', 'U2', 'G401', 5.0, 'One of the best games I''ve played in a long time, A totally immersive experience the combat was great and did not get stale due to the difference stances for each type of enemy, even late in the game switching fluidly from one stance to another while fighting multiple different enemies fun and rewarding. Also traveling the map didn''t feel like a chore like other games (red dead redemption) there was always different side quests and collectibles that weren''t just wastes of time but improved your various character stats and then turned in to fast travel points so you never had to spend long periods of time traversing the map. Those things aside the story is what stood out the most, the story of jins journey was very touching between the flashbacks when he was a child sparring with his uncle to fighting side by side with a grieving mother looking for justice for her family. They did a good job not to flood the game with to many characters that are forgotten as soon as the missions over but 
instead focus on a core few that you build your relationship with throughout the game through their side missions, so by the end of the game you really feel for these characters who have been by your side from the beginning. I''m so glad I ended up reading a few reviews on this game then ultimately buying it, worth every penny probably put over 50 hours into it. I never write reviews but this game was that good.', '2020-07-20'),

('R138', 'U5', 'G401', 5.0, 'Ghost of Tsushima is single-handedly, one of the greatest games I have ever played. As a trophy hunter, i like to complete games in their entirety, and when Ghost of Tsushima was added to the playstation subscription service, decided to give it a go.

I enjoyed every single aspect of the single player campaign. Every mission was enjoyable, every side quest was engaging. Stealth didn''t feel as daunting as it does in other games. Not to mention, the story as a whole is one of the best i''ve ever experienced in any media form. One year on from when i first played Tsushima, i am still returning to it and loving every second. The characters and dialogue are portrayed to perfection, and no game has ever made me feel so in touch with these characters. A stand out in this game is certainly the graphical performance of it, easily being the most beautiful game I''ve ever played.

Combat in the game can be slightly challenging to grip, but its nothing the game wont tell you how to do, and once understood, feels like second nature. I enjoyed this game so much, I even decided to complete New Game Plus and didn''t mind doing so at all, turning the difficulty up to max, and pushing myself for the extra challenge.

Ghost also has an online aspect to the game, with a separate story, and many multiplayer modes. Most of which consist of 4 players working together with differing character classes to survive waves of enemies, to level up and collect gear to increase the effectiveness of their characters. This can be done in preparation for the hardest mode of the online multiplayer, and the game is made up of several difficulty settings online, that are locked util you reach a certain gear status. While most single player games having online is a turn off for me, Ghost executes it to perfection.

I cannot recommend this game enough if you haven''t played it already. 5 stars', '2020-07-25'),

('R139', 'U8', 'G401', 5.0, 'I love this game. The beautiful world, music, missions, combat system, stealth, story and everything in between. Hands down my favourite game ever. 

The final mission was heavy and tear jerking and legends mode is fun as hell with friends or even solo.

I can''t wait for Ghost of Ikishima.

BTW the white ghost armor with the skeletal vengeance mask, headband of ruin and snow demon''s eyes sword kit is my favourite gear loadout and look...I usually wear it in Kamiagata because of the snow( and I know the color of the armor doesn''t make a difference in stealth but it helps in the immersion and arguably best looking combo) but I also like the Sly cooper set with the Gosaku''s armor + The photo mode.....beautiful👌 + Kurosawa mode makes you feel like you are in one of Akira Kurosawa''s samurai movies like Seven Samurai and the entire game is soo cinematic even without Kurosawa mode

BTW again, I''m not sure if many people know this but when Jin starts to become more violent, dishonorable(even Jin says that he has abandoned his honor) and more like the Ghost, the storms that occuring in tsushima become stronger and more violent.', '2020-07-30'),

-- Red Dead Redemption 2 (G402) Reviews
('R140', 'U3', 'G402', 5.0, 'Red Dead Redemption 2 (RDR2) is widely regarded as a masterpiece in gaming for several reasons. Here are some of the best aspects of the game:

1. Immersive Storytelling

The narrative of Arthur Morgan and the Van der Linde gang is deeply emotional and engaging. The characters are complex, and their relationships evolve throughout the game, making it a memorable experience.


2. Rich Open World

RDR2 features a vast and stunning open world filled with dynamic environments, from snowy mountains to dense forests, swamps, and bustling towns. Every area feels alive, with unique wildlife, NPCs, and activities.


3. Incredible Graphics

The level of detail in RDR2 is unparalleled, from realistic weather systems to intricate character models. The game sets a benchmark for visual fidelity.


4. Attention to Detail

From the way Arthur''s beard grows over time to the reactions of NPCs based on your actions, the level of detail adds immersion. Even minor aspects like gun customization and horse grooming feel meaningful.


5. Dynamic Gameplay

Whether it''s robbing trains, hunting wildlife, playing poker, fishing, or simply exploring, the game offers countless activities that are satisfying and impactful.


6. Moral Choices

Your actions shape Arthur''s story and the way NPCs interact with you. The honor system gives a sense of consequence, allowing players to experience different outcomes based on their choices.


7. Memorable Characters

Characters like Dutch Van der Linde, Sadie Adler, and John Marston are deeply developed and unforgettable, each contributing significantly to the narrative.


8. Music and Sound Design

The soundtrack enhances the emotional depth of the game, with tracks tailored to specific moments. The ambient sounds further immerse players in the wild west setting.


9. Wildlife and Ecosystem

The game features a realistic ecosystem where predators and prey interact naturally. The variety of wildlife is astounding, with animals behaving authentically.


10. Cinematic Presentation

The seamless transitions between gameplay and cutscenes make the game feel like an interactive movie. Rockstar''s attention to cinematic framing enhances dramatic moments.


11. Exploration and Secrets

Hidden caves, legendary animals, mysterious NPCs, and Easter eggs encourage players to explore every corner of the map.


12. Emotional Depth

Themes of loyalty, redemption, and mortality are explored with nuance. Arthur''s journey is poignant, leaving a lasting impression on players.


RDR2 isn''t just a game—it''s an experience that combines storytelling, technical excellence, and immersive gameplay in a way that few titles achieve', '2018-10-30'),

('R141', 'U6', 'G402', 5.0, 'Now this my friend is what I clarify as an amazing game. I should of played this as soon as it was released and to experience and complete this prequel to the original Red Dead Redemption game. Being a huge fan of this series, I have to say that Rockstar Games knocked this one out of the Wild West unlike before.  I''ve heard many positive reviews about this and now I can see why. Red Dead Redemption 2 is a beautiful game. From it being an open-world,  and making you feel as you''re part of the posse. 

The storyline is well done, and quite strong as it is driven.  The environment is well designed,  and yet very vibrant when it comes to exploring, horseback riding,  or just walking taking a look at everything around you. There is absolutely no mistake with this game. It''s perfect,  and I can say it has a very strong replay value.', '2018-11-05'),

('R142', 'U9', 'G402', 5.0, 'I only started playing a few days ago, it''s daunting at first as there''s just so much to learn and do but I would suggest to new players to down load the official RDR app and also to check out the wiki games guide to RDR2, you may have to pause a lot in first weeks to read up but it''s worth it. The graphics are wonderful , the cinematic parts gripping , it''s like watching a movie, even the photo mode is amazing. I would say take your time , explore , your going to make mistakes but hey don''t we all, it''s up to you what kind of character you want to be wether your going to play Arthur as a stone cold killer or a loveable rogue . You honestly could spend hours on this game just going for a ride on your horse picking flowers and herbs and taking photos it''s actually that relaxing. 
I can''t offer much advice as I''m so new but I took a good while walking round camp exploring the different areas and especially when you''ve not got much money it helps to read up on the herbs and see what ones are best to pick or if you have to buy at shop so your not wasting money and of course you must remember to take care of your health as in weight etc and not dress too warm or not enough clothes and take care and keep clean your horse. 

Basically I''m in love with this game and I think I will be on it For a while, the hunting and fishing is even great fun . I hope to use the online game too at some point and I can imagine it''s great too. 

To rockstar , thank you so much 

I added the below on after 6months, original reviews above was in February. 

Edit - 6 months later now played story mode 5 times through …. Yes 5 and I''m still finding new stuff, I know I said earlier quite dramatically I was in love with this game well after much thought and time I''m still deeply passionately in love  honestly folks your letting yourself down if you don''t buy this game.', '2018-11-10'),

-- Devil May Cry 5 (G403) Reviews
('R143', 'U1', 'G403', 4.0, 'This is a Devil May Cry Game

It is the epiphany of all things teenager...
The game-play is fun.
The story is stupid but not distracting from the fun game-play.
The movie scenes that play before every boss battle will make you squeal from joy on account of their genius choreography and clever humor.
Bosses are repeated but they''re so good that it can be forgiven.

The Beginning is a bit slow but it is for introductions.
The middle is incredible (would be given 5 stars if not for the ending)
I hate the ending -don''t finish this game; everything after mission 17 is putrid.

I will explain what I don''t like about the game in reverse so it doesn''t get spoiled for you.', '2019-03-15'),

('R144', 'U4', 'G403', 4.0, 'This game is great and unique and I really enjoyed it.  First of all, I must say that this game is a kind of nostalgia.  Basically, this game is a game with old styles, which is presented with high and stunning graphics.  This game is worth buying and experiencing for those who have not yet experienced this game.  The first thing that caught my attention was the option to narrate the previous versions of this fascinating game series.  This game sometimes becomes a comedy because of the jokes between cutscenes.  There are only two things that bother me about this game: the first thing is that the player can use red orbs to revive, which makes the players feel comfortable about dying in the game and makes the players less challenged.  The second thing is the way character V fights with demons.  So that V defeats all the demons from a distance and takes the least damage from the demons.  In general, this game is worth experiencing and buy this game with confidence and enjoy the environment, graphics, characterization and ((storytelling in a kind of illogical)) of this game.  We are impatiently waiting for the sixth edition of this fascinating game series and I love this game very much.', '2019-03-20'),

('R145', 'U7', 'G403', 4.0, 'Still deserving to spend time with. 
Dante is still enjoyable like the good old days.
Plenty of diffferent combos, weapons and demons.

I''m with Dante', '2019-03-25');

INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
-- Batman: Arkham Knight (G404) Reviews
('R146', 'U2', 'G404', 4.0, 'A lot of people seemed to be dissapointed with this game, I am thankfully not one of them. It is my second favoruite arkham game. It is near perfect but sadly suffers some problems that holds it down from being the best Batman game that everyone thought it would be. The story is pretty solid,(Besides some plot holes) Side missions are good, The Batmobile is very fun to drive and I did not mind battle mode (What are you gonna use against a couple of tanks anyway?) The game looks amazing, Gotham city looks great, The combat is amazing (The best in the series) Predator is fun, Traversal is great, Joker was really funny to listen to, Jason Todd as the Arkham Knight is really intresting (Yeah, I like it) Tons of stuff to collect, The voice acting is pretty awesome, The music is good but sadly, like I said. It has flaws, Cobra Tank battles are tedious, and I find the lack of boss fights disturbing.... Besides those complaints, the game is amazing and defintley a satasfying conclousion to a beloved franchise..... Thank you Rocksteady, I can''t wait for Suicide Squad: kill the justice Leauge.
9/10
Now to rank the Arkham games
1: City (Best Story)
2:Arkham Knight (Best Gameplay) 
3:Arkham Asylum (Best Atmosphere)
4:Arkham Origins (Best boss battles)
But all of them are amazing', '2015-06-25'),

('R147', 'U5', 'G404', 5.0, 'Batman Arkham Knight is probably one of my favorite games I''ve ever played, this game is probably one of my favorite in the Arkham series and this game blew me away on how good this game is, for starters the combat is fluid as ever! The combat feels better and faster in this game than all the other previous games and so good as ever! The stealth has been improved in this game and it''s has a major improvement, the stealth actually introduces more enemies to worry about such as Minigunners and Medics which change up the stealth in such a great way! Now for one of the most controversial thing in the game is The Batmobile which is basically a tank in this game and the Batmobile is probably imo one of the most fun addition to the game! Although imo there are tank battles that needs to be tone down a bit more, I feel like the game is still fun even if there''s so many tank battles in the game, and the story is amazing in this game too! In this game, Batman has to fight off against Scarecrow and The Arkham Knight which not surprisely is Jason Todd and the story is all about Batman trying to fight his fears of becoming The Joker, which is one of the best stories in the series imo, and the best part of the game are the suits, many come in variety such as the comics, movies you name it, all the suits look so detailed and all of them looks amazing in their own unique way, overall this game is pretty good and I would highly recommend this game to anyone who wants to give this game a go! So if you want to get this game, please go and buy the game, I promise you won''t regret it!', '2015-06-30'),

('R148', 'U8', 'G404', 4.0, 'This game is great, the graphics, the dark atmosphere which suits Batman as a character the horror, psychological elements make this great game. The combat was also pretty great and the fear multi takedowns made things easy and a bit too easy at times. But I wasn''t a big of a fan of the tank fights they were good for henchmen battles, the boss fights weren''t fun because there were none except for the second last one which was a stealth mission, Arkham Origins (which I think is a pretty good game) had the obviously superior fights no doubt except for the electrocutioner boss. Joker was handled very well in this and he was quite funny, getting the chance to play Robin and Nightwing was also great, Gordon is again a great supporting character for Batman and he has more to do in this than in the other games where he just came in for a bit so the plot could move on. Scarecrow and Arkham Knight are great villains but for the upcoming Suicide Squad kill the justice league rocksteady should focus on boss battles a bit more. Overall this was a fun game like the previous 3 and I am counting Origins because I think it deserves to be in it', '2015-07-05'),

-- Forza Motorsport (G501) Reviews
('R149', 'U1', 'G501', 5.0, '18+ year Xbox Live member. I have played every Forza Motorsport and I can''t get enough of this iteration. For me, this one was well worth the wait. The sense of speed on the lower PI cars has blown me away, they are so fun to drive now. I''m not a fan of the builders cup format, I like the lower PI cars (D, C, & B) and I haven''t seen too many race series where the selection of those cars is abundant, but I still absolutely love the game. I''m Driver level 85, over halfway through the builders cup and I think I''ve said "This feels great" or "That felt fantastic" after a perfect sector or beautifully performed pass over 100 times. Turn 10, in my opinion you''ve built something really truly special here, bravo! Can''t wait to see your additions. . . Better be Road Atlanta, Burmese Alps, & my Lancia Delta . . . Great job folks', '2023-10-10'),

('R150', 'U4', 'G501', 1.0, 'Overall I cannot recommend this game in it''s current state at all. I honestly have no idea how this game got past any sort of peer review and made it''s way to market in it''s current form. I would recommend if you are a die hard fan of Forza that you get it for free on game pass at this point and try it out for yourself. It has moments of fun but overall it has been a terrible experience riddled with bugs and poorly thought out game play decisions.', '2023-10-15'),

('R151', 'U7', 'G501', 5.0, 'Great starting point for Forza Motorsports 2023. Looks like they are trying to create a platform that will expand greatly in the next couple years and have some truly fun and competitive racing. We cant have everything at once, but what we do have is a great base-game that has plans to add heaps of cars, events, tracks and customisation. 
Loving that working your way up to having a nice car with a little grind is here, it actually gives value to cars u put time into and others wont have what you have if they don''t put in the work. 
Looking forward to the future of this game!', '2023-10-20'),

-- Gran Turismo 7 (G502) Reviews
('R152', 'U3', 'G502', 5.0, 'I''ve been playing the Digital Deluxe Edition of Gran Turismo 7 for a while (DDE and Standard are the same, DDE just comes with more avatars and gives you free cars at the start) and my goodness it is beyond brilliant (not exactly perfect though). The feeling of driving on this game is very stimulating, especially the cockpit view when driving; the 3rd person does still need improving but other than the game is brilliant. Making liveries is so enjoyable as well, but the only thing Polyphony Digital need to improve is to get rid of the "if you proceed, current decals will be removed" which is a major annoyance to making liveries for JDM Cars of the 90s, instead, the option to proceed with the current decals should be an option. Other than that slight problem, the Livery Creator is a major improvement from previous Gran Turismo Titles. Car customisation is brilliant (do be aware that adding a wide-body kit doesn''t give a Rocket Bunny Kit, it just widens the arches). With the car customisation, you can have: custom body kits, aftermarket rims, number plates (license plates), even the tuning is very enjoyable (do be aware that tuning your car will break your wallet as it did with me). So, should you get? ABSOLUTELY YES, DO IT!!!', '2022-03-05'),

('R153', 'U6', 'G502', 1.0, 'What could have been an incredible driving/racing/car collection game has been ruined by corpo greed microtransactions and a lack of meaningful content.

It''s subtle at first, but after a few hours you''ll realize what a hunk of junk this game is.

The "characters" are some low effort copy/paste stock image people with some unengaging text that rolls across the screen. No voice acting or character models in a $70.00 AAA first party title. Weird.

You''re required to collect and upgrade lots of junk cars you don''t care about. Any car that you''d actually want to drive, like a Ferrari, Lambo, McLaren, Ford GT ect is so expensive, the only feasible way for a regular person to obtain them is to buy credits with real life money. The point of driving games is to drive fun cars, yet GT7 tries its hardest to prevent you from doing that unless you pony up some real life dough in a $70.00 AAA first party title.

In order to progress the campaign, I had to do a Japanese race. I needed to upgrade a ''98 Integra from PP430 to at least PP550. It cost me 60k credits to upgrade, and the maximum amount of credits I could earn from the race was 20k. I don''t care about the Integra, and I don''t want to have to spend my hard earned credits on cars I don''t care about. I can''t even sell the Integra to try to recoup some of the credits. Pretty pathetic for a $70.00 AAA first party title.

Even though the cars are too expensive, at least there are tons of tracks to race low level cars?
There are some good tracks in the game, but it is still severely lacking. No Watkins Glen. No Road America. No Sonoma. No Talladega. No Indianapolis. No Long Beach. Just to name a few. Luckily there are some generic fictional tracks, but I want to drive real tracks! Why so many tracks missing in a $70.00 AAA first party title?

The game requires an always online connection, so when GT7''s servers are down, you can''t play the single player campaign. Too bad when the servers randomly shut off for 24+ hours. 

In a driving game, I''ve never spend less time driving and more time flipping through tedious, poorly designed, absolutely intrusive menus. No quality of life or convenience features to be found. Again, I''ve never seen UI fail so bad in a $70.00 AAA first party title.

The sense of speed and agility in the cars felt better on Forza Motorsports 7 back in 2017. The "cutting edge" graphics look like Horizon 3 from 2016. Honestly there is no excuse for this when running on a system like the PS5. We''ve seen what this system is capable of, but GT7 doesn''t meet expectations for a $70.00 AAA first party title running on exclusive hardware.

Honestly people who are saying it looks good and feels good, what game did you play??

On top of all the missing content, on top of the low effort quests and NPCs, on top of online always required, on top of the already soul crushingly expensive cars, GT7 nerfed in game reward to try steer you towards microtransactions in a $70.00 AAA first party title.

Sony, wake up. You''ve delivered hit after hit after hit, but with GT7 you''re asleep at the wheel (no pun intended)

GT7 in mediocre at best. I wouldn''t buy it again. You shouldn''t either until this is resolved, but I fear it won''t. GT7 isn''t worth $70.00 and all the money it hopes to shake out of you.', '2022-03-10'),

('R154', 'U9', 'G502', 5.0, 'Let me start by stating I own both a ps5 and a Xbox series x, and I do play and have all the major racing games. This will be one for the books! While i never normally talk about the soundtrack to a racing game, I have to say something about this piece of perfection. This soundtrack is absolutely amazing. Some of the best classical music, in fact you can probably have a glass of wine or bourbon and have the soundtrack playing in the background. So many other games should take note on how to do a good soundtrack.

Graphics are outstanding as always, and game play is as smooth as can be. The features in this game is what makes it stand out ahead of its competitors! You can really tell the developers loved making this game. They even added the history of many cars to bring to life the compassion many car enthusiast have. I like cars, i am not a hardcore car racing fan, I am a more casual racing fan but this game grips you in their car racing world with all the great features it offers that many other racing games do not offer including some of the newest games like Horizon and Forza. If you are remotely interested in racing games or have been thinking about getting the game, trust me it is worth every penny and then some. Additionally, I did not like Grand Turismo sport because of the lack of cars and features and this game is the complete opposite! if you can afford to purchase this game, it is worth every penny!! do yourself a favor and enjoy the best racing game money can buy!', '2022-03-15');

-- F1 24 (G503) Reviews
INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
('R155', 'U1', 'G503', 4, 'Before the patch, I hated the game. There are still some issues and bugs which is completely normal at this stage. I play on controller and I find it very hard to drive during wet sessions so I always simulate those. There is still an invisible bump in Catalunya. I don''t remember which turn though. At Silverstone the car is bouncing a little bit aggressive before turn one. Good improvement on the AI in my opinion. I used to play at 66 but now I''m at 90. The handling is way better. The last thing is that whenever I win the championship, the #1 is not available and I love having the #1 on the car bcuz it''s the best number out there. One more thing.... I think you guys can spice it up a little bit with the contract system. For example.... A mid-season team switch whenever you''re frustrated and the team isn''t performing the way you want and let there be an option where you can choose to sign for next season or immediately. This is probably a lot... Lol.... But think about it.', '2024-07-01'),
('R156', 'U3', 'G503', 2, 'Let''s start off with the positive! Career mode - Nice improvement, about time they did something with career mode. Because it''s been stagnant for quite sometime which obviously means the game especially in recent years has become boring. Graphics; I think graphically it looks the most polished of any F1 game in recent years. Online, seems to function okay. Bugs, haven''t encountered many if any at all. Handling, shocking, I can''t quite work out what''s wrong but it feels horrible. And before you jump to conclusion I''m a slow player, well so far on Melbourne I am top500 out of thousands of players and similar case in Bahrain doing competitive lap times of 1:27.1 and 1.16.1. So this criticism is coming from a player who''s competing! Also with experience having played every F1 game since F1 2002!! In fact that''s what this game feels a little like, F1 2002, very sharp front end and a very unstable rear end. It''s not pleasant at all.', '2024-07-10'),
('R157', 'U5', 'G503', 1, 'As a enjoyer of sim racing and racing games, and being an IRL driver as well as playing every f1 game since 2019 i can confidently say this game is one of the worst f1 games ever made. like where do i start really, the update to the handeling is just not right at all, the physics are super bad, the curb riding is full arcade with zero consiquences for hitting sausage curbs while in last years game you couldn''t touch them without being sent into a wall. the audio of the cars is a huge step down from last year, i dont even know how that''s possible, the career mode has been improved after no improvements for idk how long, (not my team, my team remains the same for the 5th year in a row) but its minimal effort like the ideas where there but its just not making the best of it, its like going to bake a cake and you have all the ingredients there but you forget to bake the cake and just left with the ingredients. IMO you are better off buying asseto corsa ( a ten year old game ) and downloading the VRC formula alpha24 mod and driving that, a mod on a ten year old game is better then a AAA title, unbeliveable', '2024-07-15');

-- Need for Speed Unbound (G504) Reviews
INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
('R158', 'U2', 'G504', 1, 'Actually the WORST racing game and game in general I have ever played, HOLY SH*T. Where do I even begin? The things that make this game an actual felony are the racer ai, the cops, and the physics. Those are what make this game terrible. The racers are extremely op even on RELAXED difficulty. They will be hundreds of hards ahead of you for no reason, even if you drive flawlessly sometimes. And it gets even worse when you start doing S+ races, because apparently the racers in those races have access to brand new technology that makes their cars rocket cars, and they are IMPOSSIBLE to pass if you don''t drive at the impossible level of skill the game expects you to have. Not to mention, they''re just so annoying and I actually have never hated npcs more than I have in unbound. Next, the cops. The cops are honestly worse than in heat, and that''s saying something. On heat level 5, they aren''t even challenging, but they are SO tedious and annoying, and they keep obviously spawning right in the area that you''re in, and the game doesn''t even try to hide it. they just blatantly spawn around you. The undercover cops are the worst though, because EVERY time you try to drive out in the open or take ONE turn onto a different road, or out of a tunnel, there''s a mf undercover cop there, and they spot you way too quickly. Next is the physics. Wtf even are these physics? You get a crash cam and your car flips like 5 times when you SCRAPE another vehicle. Even sometimes when you skim walls lightly your car just actually loses it''s mind. The handling is way too weird and just does not make sense either. Sometimes using nitros makes your car straighten out and go really fast, other times it hardly does anything and you will spin out trying to use it. The handling in heat was extremely good, and I don''t know why they made the vehicle handling so bad and unsatisfying to drive. I can look past the cartoony driving effects and characters, and some of the wokeness, but the things I mentioned above are just inexcusable. There is no reason they had to make them that bad. Another thing, I know people said this game was bad because of it''s soundtrack, which is partially true, the soundtrack is bad, but you can just turn the music off if it bothers you that much, that''s what I did. The characters are so annoying, boring, and uninteresting and lame, the voice acting is bad, even cringe at times, especially cop dialogue. And what was even the point of having asap rocky? he didn''t feel like he had a natural place in the world, he was just there for the sake of being there. The story was mediocre too, and they could''ve made it way more interesting. The ONLY good thing about this game is the map. They did a good job making the map, and adding a lot of car customization, but everything else is just bad. This game should not have been made. They should''ve just put their effort and resources into remastering Most Wanted 2005, or something else. Good job EA, you messed up yet again.', '2024-07-05'),
('R159', 'U4', 'G504', 5, 'The game is definitelly going to the right direction. Being an arcade game, developing the animation art style was very welcomed and it shows that they are putting an effort to the franchise and not only milking it!! Good job Criterion! Played the free trial and considering buying it. Pros: -Game looks more alive than before -Art is very good -For 1-2 level cops the difficulty is good enough. The other levels still not experienced. -Customization is even better -Playlist is very lit especially having different languages like German and Arabic. Awesome -Handling is much better and now we have options to change between presets. Awesome - AI difficulty is very good Cons: -Graphics could be lot better considering other current gen games -The sense of speed seems to make the game look a little bit awkward P.S: Didnt play Multiplayer so i cant comment on it. Last Words: This time the new NFS Unbound screems creativity and new opportunities to the franchise', '2024-07-20'),
('R160', 'U6', 'G504', 2, 'Not great, I dont get at all why you would want to play this above Forza Horizon unless your on PS, in which case you have my pity. Yeah the graphics are nice, epecially on PC at 1440p Max settings, the soundtrack is decent, cutsomisation does its job (although i prefer other games systems better) and there is cross system play online. However, the handling isn''t great, even after tuning. The AI of both racers and police is questionable at best, the characters far too teeny bopper and annoying, the story rehashed from previous titles, no fast travel, very little variety in things to do/race styles, Lakeshore is old hat, night/day cycle is a pain, cartoony effects onscreen become iritating, voice acting passable and the comedy predictable. Difficulty wise its decent enough. Challenging is an OK but very winnable setting if you can avoid the inevitable carnage during races, Intense I found to be a mixed bag. It was difficult but not really because of the hardness of the track or the skill of the AI, but more the sheer randomness of the traffic, the ability of the other drivers to keep speed no matter what is occuring on the road and the fact the numerous police seems to have a 6th sense for you alone. From a pure racing sense, I''d argue Forza and Dirt are more difficult at higher levels (and no decent player plays with rewind active in Horizon career, as is often accused). I just dont undertand why EA keep rebooting the same game over and over. Most wanted was great, Hot pursuit and Carbon decent but not as good as Most wanted and theyve just declined ever since. If they did a police chase game every 3 games or so then fine, but every sinlge release nearly is just tedious, especially when theres other quality racers out there. If they did a proper street racing game again with variety like Underground/U2 I''d be all in. It could rival Horizon, but it doesn''t look like they will. If this wasn''t on PC Xbox Game Pass there''s no chance i''d pay £40+ for this. Another franchise EA has ruined like Madden, Battlefield and Mass Effect. Reskin the year befores game and break the few features that worked.', '2024-07-25');

-- Minecraft (G601) Reviews
INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
('R161', 'U7', 'G601', 5, 'Minecraft is the most fun, enjoyable, and nostalgic video game ever. The best thing about it is the objectives are up to you. This game has made several famous gaming YouTubers we know today like Dream, Preston, Jelly, Skeppy, BadBoyHalo, Bionic, Unspeakable, and many more!', '2024-07-30'),
('R162', 'U8', 'G601', 5, 'Wow, where to begin. Minecraft is possibly one of the best video games I have ever played, it challenges you to build, craft and fight after you become stranded on an almost infinite terrain named by you. Using whatever you can find (trees, stone, dirt) you have to build a shelter to defend yourself against the dangers of the night (like skeletons, zombies, spiders and Creepers). Of course, if you''re a first time player, your first house will probably be a little hut made of dirt, for some players, who devote their lives to this game, it will be a massive sprawling mansion with a swimming pool and an en-suite bathroom. Anyone can make that, because when morning arises, you have about 7 minutes(real time) to gather supplies or add to your house. The crafting interface is that of genius, using a 4 by 4 table, you arrange items to craft swords, axes or different blocks. The game is simply amazing, and I would recommend it to anyone who loves sandbox games, be because if you are one of those people, this will be the best video game you ever play', '2024-08-01'),
('R163', 'U9', 'G601', 5, 'I like this game, you may build anything you want, explore, and fight against monsters, I love the new update because it added more blocks, but it''s a pity that the fireflies got cancelled. I recommend it, It''s so good, if you are wondering if this game is good the answer is... YES! Minecraft Is A Good Game You Will Love! Parents, You And Your Children Will Be Able To Have A Lot Of Fun With This Awesome Game!', '2024-08-05');

-- The Walking Dead (G602) Reviews
INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
('R164', 'U1', 'G602', 5, 'When I first heard a game was being made with the title ''The Walking Dead'' I jumped for joy. I love the show and was hyped as hell for the game. But when I learned that it wasn''t based around the characters from the show, I started to lose interest. I mean, no characters from the show? This game is gonna fail badly. But around it was released, I decided to give it the benefit of the doubt and bought it. And let me just say, I was completely wrong to judge it before release. This game blew my expectations away. It''s full of decisions and choices you struggle to pick and packed with so much emotion it toyed with my own. Anyone considering to buy this game; buy it. It is worth every single cent.', '2024-07-05'),
('R165', 'U3', 'G602', 5, 'Hardly a game. This point and click ''game'' is essentially an interactive film where the player chooses from speech opinions which have moderately significant impact upon the narrative. Some of these decisions include things such as choosing which character to save out of two which need help, and breaking a promise made to another character in order to do what you think is right (you can also choose not to promise anything initially, resulting in the character you asking for the promise disliking you, but saving you from greater dislike later), etc. The player''s choice of speech and actions for the protagonist changes the way in which non-player characters will behave around and towards the protagonist. The ending will likely stick with you for your the rest of your life', '2024-07-15'),
('R166', 'U5', 'G602', 5, 'I am not a gamer whatsoever. I play here in there, but never "seriously". That being said, this may be the greatest game I''ve ever played. I laughed and cried so many times that I''d have to take breaks from playing it because I got so involved. That NEVER happens with me but the way this story is told is beautiful. If you haven''t checked it out yet, this is a formal invitation to do so.', '2024-07-25');

-- Resident Evil 3 Remake (G603) Reviews
INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
('R167', 'U2', 'G603', 5, 'In conclusion, RE3 is a good game that is dragged down by its criminally short length of 6 hours. You DEFINITELY DO NOT need to play RE3 to play RE4, since none of the story is connected. RE2 and 4 are connected though. As someone who played all the remakes, if you are running want the full Resident Evil experience, RE3 is definitely worth a shot.', '2024-07-10'),
('R168', 'U4', 'G603', 5, 'Great game, highly recommend, regardless of it''s minor drawbacks or flaws it is definitely worth a play. Like an interactive movie, the graphics and cutscenes are sensational. You can tell a lot of work went into production. Even if it doesn''t remain true to the original, and things have essentially been beefed up a bit, it is still a great reimagining of a classic. When compared to it''s predecessor I can see why people say it is lacking in some areas, making replayability less (mainly just for trophies) but as a standalone game I was in awe at some parts, and if anything just wish the experience I had first play through lasted a bit longer! If it''s on offer, and you are thinking of buying, don''t hesitate it''s well worth a play or a few!', '2024-07-20'),
('R169', 'U6', 'G603', 5, 'Ignore the bad reviews, this is a great game full of tension and thrills. I haven''t played the RE2 remake, or the original RE3 only the RE4 remake. The early part is tense survival horror, it becomes more action heavy as you progress due to the more powerful weapons you pick up along with more plentiful ammunition. Enemies are harder to dispose of than in RE4 due to your pistol and knife being weaker, there are no knife blocks or parries and no kicks, this makes each enemy encounter a test but you won''t be frustrated by a lack of ammunition which I believe is the case in RE2. I have no problem with the length, I took my time and it took me just over 8 hours to complete, as an older gamer with family commitments this was the perfect length, besides the game is cheap nowadays and is good value for money.', '2024-07-30');

-- The Outlast Trials (G604) Reviews
INSERT INTO Reviews (Review_ID, User_ID, Game_ID, Rating, Comment, ReviewDate) VALUES
('R170', 'U7', 'G604', 5, 'One of the best co op horror games you can play and one of my favourite games out right now. I think everyone should give this game a chance Red Barrels have put a lot of love and hard work into this game and are very active on listening to community''s feedback. The game is scary there is a lot of creative ways this game makes you never feel safe. Now there is a perk system (3 allowed at a time) and different classes that you will have to put hours into to unlock but it''s 100% worth it but at a point the game will become how difficult/scary you want it to be you can either be op and enjoy your hard work on the 1-2 difficulty or you can go med/low hard on the next but the 4th difficulty has the odds against you so your never at a point where you are too strong unless you want to be. And there''s plenty of free updates with new trials (levels) probably over 20 different ones now. They''re unique events with twist to make the game even even harder e.g. a bomb with a timer on your chest, poison gas, a event where you can''t leave your teammates within a certain distance or you start taking damage. Basically any handicap you can think of and there''s even a mode called escalation therapy where you start with nothing and each trial completed you earn rewards and go straight to the next with increasing difficulty and different handicaps each trial basically it''s an endurance test even the starting room is cool ,I feel the negatives review on this game came from initial release where there was less variety (only a few levels) now the game is in a amazing state.', '2024-08-01'),
('R171', 'U8', 'G604', 5, 'Terrifying but incredibly fun sometimes difficult horror/thriller game. You are tasked by some evil company leader to do questionable things you go in trying to complete tasks but it''s not that simple there''s a couple enemies you cannot kill that roam map you can hide,use abilities or throw bottles and bricks at them but they will not die. There''s traps galore,mines,electric traps on doors,noise traps that lure enemies spots you need teammate to help you get through its best played with friends but you can also search for random group and it instantly finds teammates for you. No complaints for the game however I was a bit ticked off one of my teammates was joking with a guy on there through headset about him having to get off to please his girlfriend and the one being teased whined he''s only 16 implying he shouldn''t hear that. I laughed sarcastically and said why are you playing a rated M 17+ game that has nudity, sexual themes and intense grotesque gorey scenes it''s YOUR fault for playing. He had nothing to say... I wouldn''t let my 16 year old play this some parents let their kids do whatever and then they wanna be like I''m too young yes you are young so you get off or let the adults joke while the Whiney kid goes and plays Fortnite where he belongs', '2024-08-05'),
('R172', 'U10', 'G604', 5, 'For a fan like myself who loves Outlast this game takes it on whole new level by adding co op experience or you can play by yourself if you dare to take that Risk! I just played this today and loved it! Red Barrles has knocked it out of the park with this one and it''s intense and terrifying as you never know what you might come across i don''t wanna give away on the Trials themselves but if you wanna be scared with friends or by yourself then this is the game for you, I highly recommend it even for fans who love Outlast! This Is Not Only The Best Co Op Horror game but the best and scariest Horror Experience!', '2024-08-10');


INSERT INTO Categories (Category_ID, Name, Description) VALUES
('CAT1', 'RPG', 'Role-playing games'),
('CAT2', 'Sports', 'Sports simulation games'),
('CAT3', 'Adventure', 'Exploration and narrative games'),
('CAT4', 'Action', 'Fast-paced combat games'),
('CAT5', 'Racing', 'Vehicle racing games'),
('CAT6', 'Survival', 'Survival and horror games');


INSERT INTO GameCategories (GameCategory_ID, Game_ID, Category_ID) VALUES
-- RPG Games
('GC001', 'G101', 'CAT1'),  -- Horizon Forbidden West
('GC002', 'G102', 'CAT1'),  -- Cyberpunk 2077
('GC003', 'G103', 'CAT1'),  -- Pokemon Legends
('GC004', 'G104', 'CAT1'),  -- Elden Ring
-- Sports Games
('GC005', 'G201', 'CAT2'),  -- FC 25 
('GC006', 'G202', 'CAT2'),  -- NBA 2K25
('GC007', 'G203', 'CAT2'),  -- WWE 2K25
('GC008', 'G204', 'CAT2'),  -- Top Spin 2K25
-- Adventure Games
('GC009', 'G301', 'CAT3'),  -- The Last of Us Part I
('GC010', 'G302', 'CAT3'),  -- Uncharted: Legacy of Thieves
('GC011', 'G303', 'CAT3'),  -- Marvel's Spider-Man 2
('GC012', 'G304', 'CAT3'),  -- God of War Ragnarök
-- Action Games
('GC013', 'G401', 'CAT4'),  -- Ghost of Tsushima
('GC014', 'G402', 'CAT4'),  -- Red Dead Redemption 2
('GC015', 'G403', 'CAT4'),  -- Devil May Cry 5
('GC016', 'G404', 'CAT4'),  -- Batman: Arkham Knights
-- Racing Games
('GC017', 'G501', 'CAT5'),  -- Forza Motorsport
('GC018', 'G502', 'CAT5'),  -- Gran Turismo 7
('GC019', 'G503', 'CAT5'),  -- F1 24
('GC020', 'G504', 'CAT5'),  -- Need for Speed Unbound
-- Survival Games
('GC021', 'G601', 'CAT6'),  -- Minecraft
('GC022', 'G602', 'CAT6'),  -- The Walking Dead
('GC023', 'G603', 'CAT6'),  -- Resident Evil 3 Remake
('GC024', 'G604', 'CAT6');  -- The Outlast Trials

INSERT INTO GamePublishers (GamePublisher_ID, Game_ID, Publisher_ID) VALUES
('GP101', 'G101', 'P1'),
('GP102', 'G102', 'P2'),
('GP103', 'G103', 'P3'),
('GP104', 'G104', 'P20'),
('GP201', 'G201', 'P4'),
('GP202', 'G202', 'P5'),
('GP203', 'G203', 'P5'),
('GP204', 'G204', 'P5'),
('GP301', 'G301', 'P6'),
('GP302', 'G302', 'P6'),
('GP303', 'G303', 'P7'),
('GP304', 'G304', 'P8'),
('GP401', 'G401', 'P9'),
('GP402', 'G402', 'P10'),
('GP403', 'G403', 'P11'),
('GP404', 'G404', 'P12'),
('GP501', 'G501', 'P13'),
('GP502', 'G502', 'P14'),
('GP503', 'G503', 'P15'),
('GP504', 'G504', 'P16'),
('GP601', 'G601', 'P17'),
('GP602', 'G602', 'P18'),
('GP603', 'G603', 'P11'),
('GP604', 'G604', 'P19');


-- Insert sales data with top 5 bestsellers (all under 900 copies)
INSERT INTO GameSales (Sales_ID, Game_ID, CopiesSold) VALUES
-- Top 5 Bestsellers
('S1', 'G104', 900),  -- Elden Ring (max copies)
('S2', 'G303', 850),  -- Marvel's Spider-Man 2
('S3', 'G601', 800),  -- Minecraft
('S4', 'G103', 750),  -- Pokemon Legends: Arceus
('S5', 'G304', 700),  -- God of War Ragnarök

-- Other Games
('S6', 'G101', 600),  -- Horizon Forbidden West
('S7', 'G102', 550),  -- Cyberpunk 2077
('S8', 'G201', 500),  -- FC 25
('S9', 'G202', 450),  -- NBA 2K25
('S10', 'G203', 400), -- WWE 2K25
('S11', 'G204', 350), -- Top Spin 2K25
('S12', 'G301', 650), -- The Last of Us Part I
('S13', 'G302', 600), -- Uncharted Collection
('S14', 'G401', 550), -- Ghost of Tsushima
('S15', 'G402', 500), -- Red Dead Redemption 2
('S16', 'G403', 300), -- Devil May Cry 5
('S17', 'G404', 250), -- Batman Arkham Knights
('S18', 'G501', 200), -- Forza Motorsport
('S19', 'G502', 350), -- Gran Turismo 7
('S20', 'G503', 150), -- F1 24
('S21', 'G504', 100), -- Need for Speed Unbound
('S22', 'G602', 400), -- The Walking Dead
('S23', 'G603', 350), -- Resident Evil 3 Remake
('S24', 'G604', 200); -- The Outlast Trials


UPDATE Games SET Image = 'HFW.jpg' where Title = 'Horizon Forbidden West (PS5)';
UPDATE Games SET Image = 'Cyberpunk-2077-Ps5.jpg' where Title = 'Cyberpunk 2077 (PS5)';
UPDATE Games SET Image = 'Pokemon Legends- Arceus (Switch).jpg' where Title = 'Pokemon Legends: Arceus (Switch)';
UPDATE Games SET Image = 'Elden Ring (PS5).jpg' where Title = 'Elden Ring (PS5)';
UPDATE Games SET Image = 'FC 25 (PS5).jpg' where Title = 'FC 25 (PS5)';
UPDATE Games SET Image = 'NBA 2K25 (PS5).jpg' where Title = 'NBA 2K25 (PS5)';
UPDATE Games SET Image = 'WWE 2K25 (PS5).jpg' where Title = 'WWE 2K25 (PS5)';
UPDATE Games SET Image = 'Top Spin 2K25 (PS5).jpg' where Title = 'Top Spin 2K25 (PS5)';
UPDATE Games SET Image = 'The Last of Us Part I (PS5).jpg' where Title = 'The Last of Us Part I (PS5)';
UPDATE Games SET Image = 'Uncharted- Legacy of Thieves Collection (PS5).jpg' where Title = 'Uncharted: Legacy of Thieves Collection (PS5)';
UPDATE Games SET Image = 'Marvel Spider-Man 2 (PS5).jpg' where Title = 'Marvel''s Spider-Man 2 (PS5)';
UPDATE Games SET Image = 'God-of-War-Ragnarok.jpg' where Title = 'God of War Ragnarök (PS5)';
UPDATE Games SET Image = 'Ghost of Tsushima (PS5).jpg' where Title = 'Ghost of Tsushima (PS5)';
UPDATE Games SET Image = 'Red Dead Redemption 2 (xbox one).jpg' where Title = 'Red Dead Redemption 2 (xbox one)';
UPDATE Games SET Image = 'Devil May Cry 5 (PS5).jpg' where Title = 'Devil May Cry 5 (PS5)';
UPDATE Games SET Image = 'Batman- Arkham Knights (Xbox Series X).jpg' where Title = 'Batman: Arkham Knights (Xbox Series X)';
UPDATE Games SET Image = 'Forza Motorsport (Xbox Series X).jpg' where Title = 'Forza Motorsport (Xbox Series X)';
UPDATE Games SET Image = 'Gran Turismo 7 (PS5).jpg' where Title = 'Gran Turismo 7 (PS5)';
UPDATE Games SET Image = 'F1 24 (PS5).jpg' where Title = 'F1 24 (PS5)';
UPDATE Games SET Image = 'Need for Speed Unbound (PS5).jpg' where Title = 'Need for Speed Unbound (PS5)';
UPDATE Games SET Image = 'Minecraft (Xbox Series X).jpg' where Title = 'Minecraft (Xbox Series X)';
UPDATE Games SET Image = 'The Walking Dead (Xbox One).jpg' where Title = 'The Walking Dead (Xbox One)';
UPDATE Games SET Image = 'RE3R (PS5).jpg' where Title = 'Resident Evil 3 Remake (PS5)';
UPDATE Games SET Image = 'The Outlast Trials (Xbox Series X).jpg' where Title = 'The Outlast Trials (Xbox Series X)';

UPDATE Games SET salescount = 2 where Title = 'Horizon Forbidden West (PS5)';
UPDATE Games SET salescount = 10 where Title = 'Cyberpunk 2077 (PS5)';
UPDATE Games SET salescount = 30 where Title = 'Pokemon Legends: Arceus (Switch)';
UPDATE Games SET salescount = 15 where Title = 'Elden Ring (PS5)';
UPDATE Games SET salescount = 34 where Title = 'FC 25 (PS5)';
UPDATE Games SET salescount = 12 where Title = 'NBA 2K25 (PS5)';
