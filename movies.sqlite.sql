-- SQLite equivalent of the Neo4j Cypher movie database
-- This converts the graph structure to a relational database schema

-- Drop tables if they exist (for clean recreation)
DROP TABLE IF EXISTS movie_reviews;
DROP TABLE IF EXISTS person_follows;
DROP TABLE IF EXISTS movie_roles;
DROP TABLE IF EXISTS movie_directed;
DROP TABLE IF EXISTS movie_produced;
DROP TABLE IF EXISTS movie_wrote;
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS persons;

-- Create tables
CREATE TABLE movies (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT UNIQUE NOT NULL,
    released INTEGER,
    tagline TEXT
);

CREATE TABLE persons (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT UNIQUE NOT NULL,
    born INTEGER
);

CREATE TABLE movie_roles (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    movie_id INTEGER NOT NULL,
    person_id INTEGER NOT NULL,
    role TEXT NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (person_id) REFERENCES persons(id),
    UNIQUE(movie_id, person_id, role)
);

CREATE TABLE movie_directed (
    movie_id INTEGER NOT NULL,
    person_id INTEGER NOT NULL,
    PRIMARY KEY (movie_id, person_id),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (person_id) REFERENCES persons(id)
);

CREATE TABLE movie_produced (
    movie_id INTEGER NOT NULL,
    person_id INTEGER NOT NULL,
    PRIMARY KEY (movie_id, person_id),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (person_id) REFERENCES persons(id)
);

CREATE TABLE movie_wrote (
    movie_id INTEGER NOT NULL,
    person_id INTEGER NOT NULL,
    PRIMARY KEY (movie_id, person_id),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (person_id) REFERENCES persons(id)
);

CREATE TABLE person_follows (
    follower_id INTEGER NOT NULL,
    following_id INTEGER NOT NULL,
    PRIMARY KEY (follower_id, following_id),
    FOREIGN KEY (follower_id) REFERENCES persons(id),
    FOREIGN KEY (following_id) REFERENCES persons(id)
);

CREATE TABLE movie_reviews (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    movie_id INTEGER NOT NULL,
    person_id INTEGER NOT NULL,
    summary TEXT,
    rating INTEGER,
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (person_id) REFERENCES persons(id),
    UNIQUE(movie_id, person_id)
);

-- Insert movies
INSERT OR IGNORE INTO movies (title, released, tagline) VALUES
('The Matrix', 1999, 'Welcome to the Real World'),
('The Matrix Reloaded', 2003, 'Free your mind'),
('The Matrix Revolutions', 2003, 'Everything that has a beginning has an end'),
('The Devil''s Advocate', 1997, 'Evil has its winning ways'),
('A Few Good Men', 1992, 'In the heart of the nation''s capital, in a courthouse of the U.S. government, one man will stop at nothing to keep his honor, and one will stop at nothing to find the truth.'),
('Top Gun', 1986, 'I feel the need, the need for speed.'),
('Jerry Maguire', 2000, 'The rest of his life begins now.'),
('Stand By Me', 1986, 'For some, it''s the last real taste of innocence, and the first real taste of life. But for everyone, it''s the time that memories are made of.'),
('As Good as It Gets', 1997, 'A comedy from the heart that goes for the throat.'),
('What Dreams May Come', 1998, 'After life there is more. The end is just the beginning.'),
('Snow Falling on Cedars', 1999, 'First loves last. Forever.'),
('You''ve Got Mail', 1998, 'At odds in life... in love on-line.'),
('Sleepless in Seattle', 1993, 'What if someone you never met, someone you never saw, someone you never knew was the only someone for you?'),
('Joe Versus the Volcano', 1990, 'A story of love, lava and burning desire.'),
('When Harry Met Sally', 1998, 'Can two friends sleep together and still love each other in the morning?'),
('That Thing You Do', 1996, 'In every life there comes a time when that thing you dream becomes that thing you do'),
('The Replacements', 2000, 'Pain heals, Chicks dig scars... Glory lasts forever'),
('RescueDawn', 2006, 'Based on the extraordinary true story of one man''s fight for freedom'),
('The Birdcage', 1996, 'Come as you are'),
('Unforgiven', 1992, 'It''s a hell of a thing, killing a man'),
('Johnny Mnemonic', 1995, 'The hottest data on earth. In the coolest head in town'),
('Cloud Atlas', 2012, 'Everything is connected'),
('The Da Vinci Code', 2006, 'Break The Codes'),
('V for Vendetta', 2006, 'Freedom! Forever!'),
('Speed Racer', 2008, 'Speed has no limits'),
('Ninja Assassin', 2009, 'Prepare to enter a secret world of assassins'),
('The Green Mile', 1999, 'Walk a mile you''ll never forget.'),
('Frost/Nixon', 2008, '400 million people were waiting for the truth.'),
('Hoffa', 1992, 'He didn''t want law. He wanted justice.'),
('Apollo 13', 1995, 'Houston, we have a problem.'),
('Twister', 1996, 'Don''t Breathe. Don''t Look Back.'),
('Cast Away', 2000, 'At the edge of the world, his journey begins.'),
('One Flew Over the Cuckoo''s Nest', 1975, 'If he''s crazy, what does that make you?'),
('Something''s Gotta Give', 2003, NULL),
('Bicentennial Man', 1999, 'One robot''s 200 year journey to become an ordinary man.'),
('Charlie Wilson''s War', 2007, 'A stiff drink. A little mascara. A lot of nerve. Who said they couldn''t bring down the Soviet empire.'),
('The Polar Express', 2004, 'This Holiday Season... Believe'),
('A League of Their Own', 1992, 'Once in a lifetime you get a chance to do something different.');

-- Insert persons
INSERT OR IGNORE INTO persons (name, born) VALUES
('Keanu Reeves', 1964),
('Carrie-Anne Moss', 1967),
('Laurence Fishburne', 1961),
('Hugo Weaving', 1960),
('Lilly Wachowski', 1967),
('Lana Wachowski', 1965),
('Joel Silver', 1952),
('Emil Eifrem', 1978),
('Charlize Theron', 1975),
('Al Pacino', 1940),
('Taylor Hackford', 1944),
('Tom Cruise', 1962),
('Jack Nicholson', 1937),
('Demi Moore', 1962),
('Kevin Bacon', 1958),
('Kiefer Sutherland', 1966),
('Noah Wyle', 1971),
('Cuba Gooding Jr.', 1968),
('Kevin Pollak', 1957),
('J.T. Walsh', 1943),
('James Marshall', 1967),
('Christopher Guest', 1948),
('Rob Reiner', 1947),
('Aaron Sorkin', 1961),
('Kelly McGillis', 1957),
('Val Kilmer', 1959),
('Anthony Edwards', 1962),
('Tom Skerritt', 1933),
('Meg Ryan', 1961),
('Tony Scott', 1944),
('Jim Cash', 1941),
('Renee Zellweger', 1969),
('Kelly Preston', 1962),
('Jerry O''Connell', 1974),
('Jay Mohr', 1970),
('Bonnie Hunt', 1961),
('Regina King', 1971),
('Jonathan Lipnicki', 1996),
('Cameron Crowe', 1957),
('River Phoenix', 1970),
('Corey Feldman', 1971),
('Wil Wheaton', 1972),
('John Cusack', 1966),
('Marshall Bell', 1942),
('Helen Hunt', 1963),
('Greg Kinnear', 1963),
('James L. Brooks', 1940),
('Annabella Sciorra', 1960),
('Max von Sydow', 1929),
('Werner Herzog', 1942),
('Robin Williams', 1951),
('Vincent Ward', 1956),
('Ethan Hawke', 1970),
('Rick Yune', 1971),
('James Cromwell', 1940),
('Scott Hicks', 1953),
('Tom Hanks', 1956),
('Parker Posey', 1968),
('Dave Chappelle', 1973),
('Steve Zahn', 1967),
('Nora Ephron', 1941),
('Rita Wilson', 1956),
('Bill Pullman', 1953),
('Victor Garber', 1949),
('Rosie O''Donnell', 1962),
('John Patrick Stanley', 1950),
('Nathan Lane', 1956),
('Billy Crystal', 1948),
('Carrie Fisher', 1956),
('Bruno Kirby', 1949),
('Liv Tyler', 1977),
('Brooke Langton', 1970),
('Gene Hackman', 1930),
('Orlando Jones', 1968),
('Howard Deutch', 1950),
('Christian Bale', 1974),
('Zach Grenier', 1954),
('Mike Nichols', 1931),
('Richard Harris', 1930),
('Clint Eastwood', 1930),
('Takeshi Kitano', 1947),
('Dina Meyer', 1968),
('Ice-T', 1958),
('Robert Longo', 1953),
('Halle Berry', 1966),
('Jim Broadbent', 1949),
('Tom Tykwer', 1965),
('David Mitchell', 1969),
('Stefan Arndt', 1961),
('Ian McKellen', 1939),
('Audrey Tautou', 1976),
('Paul Bettany', 1971),
('Ron Howard', 1954),
('Natalie Portman', 1981),
('Stephen Rea', 1946),
('John Hurt', 1940),
('Ben Miles', 1967),
('Emile Hirsch', 1985),
('John Goodman', 1960),
('Susan Sarandon', 1946),
('Matthew Fox', 1966),
('Christina Ricci', 1980),
('Rain', 1982),
('Naomie Harris', NULL),
('Michael Clarke Duncan', 1957),
('David Morse', 1953),
('Sam Rockwell', 1968),
('Gary Sinise', 1955),
('Patricia Clarkson', 1959),
('Frank Darabont', 1959),
('Frank Langella', 1938),
('Michael Sheen', 1969),
('Oliver Platt', 1960),
('Danny DeVito', 1944),
('John C. Reilly', 1965),
('Ed Harris', 1950),
('Bill Paxton', 1955),
('Philip Seymour Hoffman', 1967),
('Jan de Bont', 1943),
('Robert Zemeckis', 1951),
('Milos Forman', 1932),
('Diane Keaton', 1946),
('Nancy Meyers', 1949),
('Chris Columbus', 1958),
('Julia Roberts', 1967),
('Madonna', 1954),
('Geena Davis', 1956),
('Lori Petty', 1963),
('Penny Marshall', 1943),
('Paul Blythe', NULL),
('Angela Scope', NULL),
('Jessica Thompson', NULL),
('James Thompson', NULL);

-- Insert movie roles (ACTED_IN relationships)
INSERT OR IGNORE INTO movie_roles (movie_id, person_id, role) VALUES
-- The Matrix
((SELECT id FROM movies WHERE title = 'The Matrix'), (SELECT id FROM persons WHERE name = 'Keanu Reeves'), 'Neo'),
((SELECT id FROM movies WHERE title = 'The Matrix'), (SELECT id FROM persons WHERE name = 'Carrie-Anne Moss'), 'Trinity'),
((SELECT id FROM movies WHERE title = 'The Matrix'), (SELECT id FROM persons WHERE name = 'Laurence Fishburne'), 'Morpheus'),
((SELECT id FROM movies WHERE title = 'The Matrix'), (SELECT id FROM persons WHERE name = 'Hugo Weaving'), 'Agent Smith'),
((SELECT id FROM movies WHERE title = 'The Matrix'), (SELECT id FROM persons WHERE name = 'Emil Eifrem'), 'Emil'),

-- The Matrix Reloaded
((SELECT id FROM movies WHERE title = 'The Matrix Reloaded'), (SELECT id FROM persons WHERE name = 'Keanu Reeves'), 'Neo'),
((SELECT id FROM movies WHERE title = 'The Matrix Reloaded'), (SELECT id FROM persons WHERE name = 'Carrie-Anne Moss'), 'Trinity'),
((SELECT id FROM movies WHERE title = 'The Matrix Reloaded'), (SELECT id FROM persons WHERE name = 'Laurence Fishburne'), 'Morpheus'),
((SELECT id FROM movies WHERE title = 'The Matrix Reloaded'), (SELECT id FROM persons WHERE name = 'Hugo Weaving'), 'Agent Smith'),

-- The Matrix Revolutions
((SELECT id FROM movies WHERE title = 'The Matrix Revolutions'), (SELECT id FROM persons WHERE name = 'Keanu Reeves'), 'Neo'),
((SELECT id FROM movies WHERE title = 'The Matrix Revolutions'), (SELECT id FROM persons WHERE name = 'Carrie-Anne Moss'), 'Trinity'),
((SELECT id FROM movies WHERE title = 'The Matrix Revolutions'), (SELECT id FROM persons WHERE name = 'Laurence Fishburne'), 'Morpheus'),
((SELECT id FROM movies WHERE title = 'The Matrix Revolutions'), (SELECT id FROM persons WHERE name = 'Hugo Weaving'), 'Agent Smith'),

-- The Devil's Advocate
((SELECT id FROM movies WHERE title = 'The Devil''s Advocate'), (SELECT id FROM persons WHERE name = 'Keanu Reeves'), 'Kevin Lomax'),
((SELECT id FROM movies WHERE title = 'The Devil''s Advocate'), (SELECT id FROM persons WHERE name = 'Charlize Theron'), 'Mary Ann Lomax'),
((SELECT id FROM movies WHERE title = 'The Devil''s Advocate'), (SELECT id FROM persons WHERE name = 'Al Pacino'), 'John Milton'),

-- A Few Good Men
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Tom Cruise'), 'Lt. Daniel Kaffee'),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Jack Nicholson'), 'Col. Nathan R. Jessup'),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Demi Moore'), 'Lt. Cdr. JoAnne Galloway'),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Kevin Bacon'), 'Capt. Jack Ross'),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Kiefer Sutherland'), 'Lt. Jonathan Kendrick'),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Noah Wyle'), 'Cpl. Jeffrey Barnes'),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Cuba Gooding Jr.'), 'Cpl. Carl Hammaker'),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Kevin Pollak'), 'Lt. Sam Weinberg'),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'J.T. Walsh'), 'Lt. Col. Matthew Andrew Markinson'),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'James Marshall'), 'Pfc. Louden Downey'),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Christopher Guest'), 'Dr. Stone'),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Aaron Sorkin'), 'Man in Bar'),

-- Top Gun
((SELECT id FROM movies WHERE title = 'Top Gun'), (SELECT id FROM persons WHERE name = 'Tom Cruise'), 'Maverick'),
((SELECT id FROM movies WHERE title = 'Top Gun'), (SELECT id FROM persons WHERE name = 'Kelly McGillis'), 'Charlie'),
((SELECT id FROM movies WHERE title = 'Top Gun'), (SELECT id FROM persons WHERE name = 'Val Kilmer'), 'Iceman'),
((SELECT id FROM movies WHERE title = 'Top Gun'), (SELECT id FROM persons WHERE name = 'Anthony Edwards'), 'Goose'),
((SELECT id FROM movies WHERE title = 'Top Gun'), (SELECT id FROM persons WHERE name = 'Tom Skerritt'), 'Viper'),
((SELECT id FROM movies WHERE title = 'Top Gun'), (SELECT id FROM persons WHERE name = 'Meg Ryan'), 'Carole'),


-- The Polar Express (multiple roles for Tom Hanks)
((SELECT id FROM movies WHERE title = 'The Polar Express'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Hero Boy'),
((SELECT id FROM movies WHERE title = 'The Polar Express'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Father'),
((SELECT id FROM movies WHERE title = 'The Polar Express'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Conductor'),
((SELECT id FROM movies WHERE title = 'The Polar Express'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Hobo'),
((SELECT id FROM movies WHERE title = 'The Polar Express'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Scrooge'),
((SELECT id FROM movies WHERE title = 'The Polar Express'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Santa Claus'),

-- Additional Tom Hanks movies
((SELECT id FROM movies WHERE title = 'You''ve Got Mail'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Joe Fox'),
((SELECT id FROM movies WHERE title = 'Sleepless in Seattle'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Sam Baldwin'),
((SELECT id FROM movies WHERE title = 'Joe Versus the Volcano'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Joe Banks'),
((SELECT id FROM movies WHERE title = 'That Thing You Do'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Mr. White'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Zachry'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Dr. Henry Goose'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Isaac Sachs'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Dermot Hoggins'),
((SELECT id FROM movies WHERE title = 'The Da Vinci Code'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Dr. Robert Langdon'),
((SELECT id FROM movies WHERE title = 'The Green Mile'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Paul Edgecomb'),
((SELECT id FROM movies WHERE title = 'Apollo 13'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Jim Lovell'),
((SELECT id FROM movies WHERE title = 'Cast Away'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Chuck Noland'),
((SELECT id FROM movies WHERE title = 'Charlie Wilson''s War'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Rep. Charlie Wilson'),
((SELECT id FROM movies WHERE title = 'A League of Their Own'), (SELECT id FROM persons WHERE name = 'Tom Hanks'), 'Jimmy Dugan'),

-- Co-actors in Tom Hanks movies
-- You've Got Mail co-actors
((SELECT id FROM movies WHERE title = 'You''ve Got Mail'), (SELECT id FROM persons WHERE name = 'Meg Ryan'), 'Kathleen Kelly'),
((SELECT id FROM movies WHERE title = 'You''ve Got Mail'), (SELECT id FROM persons WHERE name = 'Greg Kinnear'), 'Frank Navasky'),
((SELECT id FROM movies WHERE title = 'You''ve Got Mail'), (SELECT id FROM persons WHERE name = 'Parker Posey'), 'Patricia Eden'),
((SELECT id FROM movies WHERE title = 'You''ve Got Mail'), (SELECT id FROM persons WHERE name = 'Dave Chappelle'), 'Kevin Jackson'),
((SELECT id FROM movies WHERE title = 'You''ve Got Mail'), (SELECT id FROM persons WHERE name = 'Steve Zahn'), 'George Pappas'),

-- Sleepless in Seattle co-actors
((SELECT id FROM movies WHERE title = 'Sleepless in Seattle'), (SELECT id FROM persons WHERE name = 'Meg Ryan'), 'Annie Reed'),
((SELECT id FROM movies WHERE title = 'Sleepless in Seattle'), (SELECT id FROM persons WHERE name = 'Rita Wilson'), 'Suzy'),
((SELECT id FROM movies WHERE title = 'Sleepless in Seattle'), (SELECT id FROM persons WHERE name = 'Bill Pullman'), 'Walter'),
((SELECT id FROM movies WHERE title = 'Sleepless in Seattle'), (SELECT id FROM persons WHERE name = 'Victor Garber'), 'Greg'),
((SELECT id FROM movies WHERE title = 'Sleepless in Seattle'), (SELECT id FROM persons WHERE name = 'Rosie O''Donnell'), 'Becky'),

-- Joe Versus the Volcano co-actors
((SELECT id FROM movies WHERE title = 'Joe Versus the Volcano'), (SELECT id FROM persons WHERE name = 'Meg Ryan'), 'DeDe'),
((SELECT id FROM movies WHERE title = 'Joe Versus the Volcano'), (SELECT id FROM persons WHERE name = 'Meg Ryan'), 'Angelica Graynamore'),
((SELECT id FROM movies WHERE title = 'Joe Versus the Volcano'), (SELECT id FROM persons WHERE name = 'Meg Ryan'), 'Patricia Graynamore'),
((SELECT id FROM movies WHERE title = 'Joe Versus the Volcano'), (SELECT id FROM persons WHERE name = 'Nathan Lane'), 'Baw'),

-- That Thing You Do co-actors
((SELECT id FROM movies WHERE title = 'That Thing You Do'), (SELECT id FROM persons WHERE name = 'Liv Tyler'), 'Faye Dolan'),
((SELECT id FROM movies WHERE title = 'That Thing You Do'), (SELECT id FROM persons WHERE name = 'Charlize Theron'), 'Tina'),

-- Cloud Atlas co-actors
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Hugo Weaving'), 'Bill Smoke'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Hugo Weaving'), 'Haskell Moore'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Hugo Weaving'), 'Tadeusz Kesselring'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Hugo Weaving'), 'Nurse Noakes'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Hugo Weaving'), 'Boardman Mephi'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Hugo Weaving'), 'Old Georgie'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Halle Berry'), 'Luisa Rey'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Halle Berry'), 'Jocasta Ayrs'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Halle Berry'), 'Ovid'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Halle Berry'), 'Meronym'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Jim Broadbent'), 'Vyvyan Ayrs'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Jim Broadbent'), 'Captain Molyneux'),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Jim Broadbent'), 'Timothy Cavendish'),

-- The Da Vinci Code co-actors
((SELECT id FROM movies WHERE title = 'The Da Vinci Code'), (SELECT id FROM persons WHERE name = 'Ian McKellen'), 'Sir Leight Teabing'),
((SELECT id FROM movies WHERE title = 'The Da Vinci Code'), (SELECT id FROM persons WHERE name = 'Audrey Tautou'), 'Sophie Neveu'),
((SELECT id FROM movies WHERE title = 'The Da Vinci Code'), (SELECT id FROM persons WHERE name = 'Paul Bettany'), 'Silas'),

-- The Green Mile co-actors
((SELECT id FROM movies WHERE title = 'The Green Mile'), (SELECT id FROM persons WHERE name = 'Michael Clarke Duncan'), 'John Coffey'),
((SELECT id FROM movies WHERE title = 'The Green Mile'), (SELECT id FROM persons WHERE name = 'David Morse'), 'Brutus "Brutal" Howell'),
((SELECT id FROM movies WHERE title = 'The Green Mile'), (SELECT id FROM persons WHERE name = 'Bonnie Hunt'), 'Jan Edgecomb'),
((SELECT id FROM movies WHERE title = 'The Green Mile'), (SELECT id FROM persons WHERE name = 'James Cromwell'), 'Warden Hal Moores'),
((SELECT id FROM movies WHERE title = 'The Green Mile'), (SELECT id FROM persons WHERE name = 'Sam Rockwell'), '"Wild Bill" Wharton'),
((SELECT id FROM movies WHERE title = 'The Green Mile'), (SELECT id FROM persons WHERE name = 'Gary Sinise'), 'Burt Hammersmith'),
((SELECT id FROM movies WHERE title = 'The Green Mile'), (SELECT id FROM persons WHERE name = 'Patricia Clarkson'), 'Melinda Moores'),

-- Apollo 13 co-actors
((SELECT id FROM movies WHERE title = 'Apollo 13'), (SELECT id FROM persons WHERE name = 'Kevin Bacon'), 'Jack Swigert'),
((SELECT id FROM movies WHERE title = 'Apollo 13'), (SELECT id FROM persons WHERE name = 'Ed Harris'), 'Gene Kranz'),
((SELECT id FROM movies WHERE title = 'Apollo 13'), (SELECT id FROM persons WHERE name = 'Bill Paxton'), 'Fred Haise'),
((SELECT id FROM movies WHERE title = 'Apollo 13'), (SELECT id FROM persons WHERE name = 'Gary Sinise'), 'Ken Mattingly'),

-- Cast Away co-actors
((SELECT id FROM movies WHERE title = 'Cast Away'), (SELECT id FROM persons WHERE name = 'Helen Hunt'), 'Kelly Frears'),

-- Charlie Wilson's War co-actors
((SELECT id FROM movies WHERE title = 'Charlie Wilson''s War'), (SELECT id FROM persons WHERE name = 'Julia Roberts'), 'Joanne Herring'),
((SELECT id FROM movies WHERE title = 'Charlie Wilson''s War'), (SELECT id FROM persons WHERE name = 'Philip Seymour Hoffman'), 'Gust Avrakotos'),

-- A League of Their Own co-actors
((SELECT id FROM movies WHERE title = 'A League of Their Own'), (SELECT id FROM persons WHERE name = 'Geena Davis'), 'Dottie Hinson'),
((SELECT id FROM movies WHERE title = 'A League of Their Own'), (SELECT id FROM persons WHERE name = 'Lori Petty'), 'Kit Keller'),
((SELECT id FROM movies WHERE title = 'A League of Their Own'), (SELECT id FROM persons WHERE name = 'Rosie O''Donnell'), 'Doris Murphy'),
((SELECT id FROM movies WHERE title = 'A League of Their Own'), (SELECT id FROM persons WHERE name = 'Madonna'), '"All the Way" Mae Mordabito'),
((SELECT id FROM movies WHERE title = 'A League of Their Own'), (SELECT id FROM persons WHERE name = 'Bill Paxton'), 'Bob Hinson');

-- Insert director relationships
INSERT OR IGNORE INTO movie_directed (movie_id, person_id) VALUES
((SELECT id FROM movies WHERE title = 'The Matrix'), (SELECT id FROM persons WHERE name = 'Lilly Wachowski')),
((SELECT id FROM movies WHERE title = 'The Matrix'), (SELECT id FROM persons WHERE name = 'Lana Wachowski')),
((SELECT id FROM movies WHERE title = 'The Matrix Reloaded'), (SELECT id FROM persons WHERE name = 'Lilly Wachowski')),
((SELECT id FROM movies WHERE title = 'The Matrix Reloaded'), (SELECT id FROM persons WHERE name = 'Lana Wachowski')),
((SELECT id FROM movies WHERE title = 'The Matrix Revolutions'), (SELECT id FROM persons WHERE name = 'Lilly Wachowski')),
((SELECT id FROM movies WHERE title = 'The Matrix Revolutions'), (SELECT id FROM persons WHERE name = 'Lana Wachowski')),
((SELECT id FROM movies WHERE title = 'The Devil''s Advocate'), (SELECT id FROM persons WHERE name = 'Taylor Hackford')),
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Rob Reiner')),
((SELECT id FROM movies WHERE title = 'Top Gun'), (SELECT id FROM persons WHERE name = 'Tony Scott')),
((SELECT id FROM movies WHERE title = 'Jerry Maguire'), (SELECT id FROM persons WHERE name = 'Cameron Crowe')),
((SELECT id FROM movies WHERE title = 'Stand By Me'), (SELECT id FROM persons WHERE name = 'Rob Reiner')),
((SELECT id FROM movies WHERE title = 'As Good as It Gets'), (SELECT id FROM persons WHERE name = 'James L. Brooks')),
((SELECT id FROM movies WHERE title = 'What Dreams May Come'), (SELECT id FROM persons WHERE name = 'Vincent Ward')),
((SELECT id FROM movies WHERE title = 'Snow Falling on Cedars'), (SELECT id FROM persons WHERE name = 'Scott Hicks')),
((SELECT id FROM movies WHERE title = 'You''ve Got Mail'), (SELECT id FROM persons WHERE name = 'Nora Ephron')),
((SELECT id FROM movies WHERE title = 'Sleepless in Seattle'), (SELECT id FROM persons WHERE name = 'Nora Ephron')),
((SELECT id FROM movies WHERE title = 'Joe Versus the Volcano'), (SELECT id FROM persons WHERE name = 'John Patrick Stanley')),
((SELECT id FROM movies WHERE title = 'When Harry Met Sally'), (SELECT id FROM persons WHERE name = 'Rob Reiner')),
((SELECT id FROM movies WHERE title = 'That Thing You Do'), (SELECT id FROM persons WHERE name = 'Tom Hanks')),
((SELECT id FROM movies WHERE title = 'The Replacements'), (SELECT id FROM persons WHERE name = 'Howard Deutch')),
((SELECT id FROM movies WHERE title = 'RescueDawn'), (SELECT id FROM persons WHERE name = 'Werner Herzog')),
((SELECT id FROM movies WHERE title = 'The Birdcage'), (SELECT id FROM persons WHERE name = 'Mike Nichols')),
((SELECT id FROM movies WHERE title = 'Unforgiven'), (SELECT id FROM persons WHERE name = 'Clint Eastwood')),
((SELECT id FROM movies WHERE title = 'Johnny Mnemonic'), (SELECT id FROM persons WHERE name = 'Robert Longo')),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Tom Tykwer')),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Lilly Wachowski')),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Lana Wachowski')),
((SELECT id FROM movies WHERE title = 'The Da Vinci Code'), (SELECT id FROM persons WHERE name = 'Ron Howard')),
((SELECT id FROM movies WHERE title = 'V for Vendetta'), (SELECT id FROM persons WHERE name = 'James Marshall')),
((SELECT id FROM movies WHERE title = 'Speed Racer'), (SELECT id FROM persons WHERE name = 'Lilly Wachowski')),
((SELECT id FROM movies WHERE title = 'Speed Racer'), (SELECT id FROM persons WHERE name = 'Lana Wachowski')),
((SELECT id FROM movies WHERE title = 'Ninja Assassin'), (SELECT id FROM persons WHERE name = 'James Marshall')),
((SELECT id FROM movies WHERE title = 'The Green Mile'), (SELECT id FROM persons WHERE name = 'Frank Darabont')),
((SELECT id FROM movies WHERE title = 'Frost/Nixon'), (SELECT id FROM persons WHERE name = 'Ron Howard')),
((SELECT id FROM movies WHERE title = 'Hoffa'), (SELECT id FROM persons WHERE name = 'Danny DeVito')),
((SELECT id FROM movies WHERE title = 'Apollo 13'), (SELECT id FROM persons WHERE name = 'Ron Howard')),
((SELECT id FROM movies WHERE title = 'Twister'), (SELECT id FROM persons WHERE name = 'Jan de Bont')),
((SELECT id FROM movies WHERE title = 'Cast Away'), (SELECT id FROM persons WHERE name = 'Robert Zemeckis')),
((SELECT id FROM movies WHERE title = 'One Flew Over the Cuckoo''s Nest'), (SELECT id FROM persons WHERE name = 'Milos Forman')),
((SELECT id FROM movies WHERE title = 'Something''s Gotta Give'), (SELECT id FROM persons WHERE name = 'Nancy Meyers')),
((SELECT id FROM movies WHERE title = 'Bicentennial Man'), (SELECT id FROM persons WHERE name = 'Chris Columbus')),
((SELECT id FROM movies WHERE title = 'Charlie Wilson''s War'), (SELECT id FROM persons WHERE name = 'Mike Nichols')),
((SELECT id FROM movies WHERE title = 'The Polar Express'), (SELECT id FROM persons WHERE name = 'Robert Zemeckis')),
((SELECT id FROM movies WHERE title = 'A League of Their Own'), (SELECT id FROM persons WHERE name = 'Penny Marshall'));

-- Insert producer relationships
INSERT OR IGNORE INTO movie_produced (movie_id, person_id) VALUES
((SELECT id FROM movies WHERE title = 'The Matrix'), (SELECT id FROM persons WHERE name = 'Joel Silver')),
((SELECT id FROM movies WHERE title = 'The Matrix Reloaded'), (SELECT id FROM persons WHERE name = 'Joel Silver')),
((SELECT id FROM movies WHERE title = 'The Matrix Revolutions'), (SELECT id FROM persons WHERE name = 'Joel Silver')),
((SELECT id FROM movies WHERE title = 'Jerry Maguire'), (SELECT id FROM persons WHERE name = 'Cameron Crowe')),
((SELECT id FROM movies WHERE title = 'When Harry Met Sally'), (SELECT id FROM persons WHERE name = 'Rob Reiner')),
((SELECT id FROM movies WHERE title = 'When Harry Met Sally'), (SELECT id FROM persons WHERE name = 'Nora Ephron')),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Stefan Arndt')),
((SELECT id FROM movies WHERE title = 'V for Vendetta'), (SELECT id FROM persons WHERE name = 'Lilly Wachowski')),
((SELECT id FROM movies WHERE title = 'V for Vendetta'), (SELECT id FROM persons WHERE name = 'Lana Wachowski')),
((SELECT id FROM movies WHERE title = 'V for Vendetta'), (SELECT id FROM persons WHERE name = 'Joel Silver')),
((SELECT id FROM movies WHERE title = 'Speed Racer'), (SELECT id FROM persons WHERE name = 'Joel Silver')),
((SELECT id FROM movies WHERE title = 'Ninja Assassin'), (SELECT id FROM persons WHERE name = 'Lilly Wachowski')),
((SELECT id FROM movies WHERE title = 'Ninja Assassin'), (SELECT id FROM persons WHERE name = 'Lana Wachowski')),
((SELECT id FROM movies WHERE title = 'Ninja Assassin'), (SELECT id FROM persons WHERE name = 'Joel Silver')),
((SELECT id FROM movies WHERE title = 'Something''s Gotta Give'), (SELECT id FROM persons WHERE name = 'Nancy Meyers'));

-- Insert writer relationships
INSERT OR IGNORE INTO movie_wrote (movie_id, person_id) VALUES
((SELECT id FROM movies WHERE title = 'A Few Good Men'), (SELECT id FROM persons WHERE name = 'Aaron Sorkin')),
((SELECT id FROM movies WHERE title = 'Top Gun'), (SELECT id FROM persons WHERE name = 'Jim Cash')),
((SELECT id FROM movies WHERE title = 'Jerry Maguire'), (SELECT id FROM persons WHERE name = 'Cameron Crowe')),
((SELECT id FROM movies WHERE title = 'When Harry Met Sally'), (SELECT id FROM persons WHERE name = 'Nora Ephron')),
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'David Mitchell')),
((SELECT id FROM movies WHERE title = 'V for Vendetta'), (SELECT id FROM persons WHERE name = 'Lilly Wachowski')),
((SELECT id FROM movies WHERE title = 'V for Vendetta'), (SELECT id FROM persons WHERE name = 'Lana Wachowski')),
((SELECT id FROM movies WHERE title = 'Speed Racer'), (SELECT id FROM persons WHERE name = 'Lilly Wachowski')),
((SELECT id FROM movies WHERE title = 'Speed Racer'), (SELECT id FROM persons WHERE name = 'Lana Wachowski')),
((SELECT id FROM movies WHERE title = 'Something''s Gotta Give'), (SELECT id FROM persons WHERE name = 'Nancy Meyers'));

-- Insert follows relationships
INSERT OR IGNORE INTO person_follows (follower_id, following_id) VALUES
((SELECT id FROM persons WHERE name = 'James Thompson'), (SELECT id FROM persons WHERE name = 'Jessica Thompson')),
((SELECT id FROM persons WHERE name = 'Angela Scope'), (SELECT id FROM persons WHERE name = 'Jessica Thompson')),
((SELECT id FROM persons WHERE name = 'Paul Blythe'), (SELECT id FROM persons WHERE name = 'Angela Scope'));

-- Insert movie reviews
INSERT OR IGNORE INTO movie_reviews (movie_id, person_id, summary, rating) VALUES
((SELECT id FROM movies WHERE title = 'Cloud Atlas'), (SELECT id FROM persons WHERE name = 'Jessica Thompson'), 'An amazing journey', 95),
((SELECT id FROM movies WHERE title = 'The Replacements'), (SELECT id FROM persons WHERE name = 'Jessica Thompson'), 'Silly, but fun', 65),
((SELECT id FROM movies WHERE title = 'The Replacements'), (SELECT id FROM persons WHERE name = 'James Thompson'), 'The coolest football movie ever', 100),
((SELECT id FROM movies WHERE title = 'The Replacements'), (SELECT id FROM persons WHERE name = 'Angela Scope'), 'Pretty funny at times', 62),
((SELECT id FROM movies WHERE title = 'Unforgiven'), (SELECT id FROM persons WHERE name = 'Jessica Thompson'), 'Dark, but compelling', 85),
((SELECT id FROM movies WHERE title = 'The Birdcage'), (SELECT id FROM persons WHERE name = 'Jessica Thompson'), 'Slapstick redeemed only by the Robin Williams and Gene Hackman''s stellar performances', 45),
((SELECT id FROM movies WHERE title = 'The Da Vinci Code'), (SELECT id FROM persons WHERE name = 'Jessica Thompson'), 'A solid romp', 68),
((SELECT id FROM movies WHERE title = 'The Da Vinci Code'), (SELECT id FROM persons WHERE name = 'James Thompson'), 'Fun, but a little far fetched', 65),
((SELECT id FROM movies WHERE title = 'Jerry Maguire'), (SELECT id FROM persons WHERE name = 'Jessica Thompson'), 'You had me at Jerry', 92);
