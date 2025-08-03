CREATE DATABASE projeto_musica;
USE projeto_musica;


CREATE TABLE artista (
    artistaID INT AUTO_INCREMENT PRIMARY KEY,
    nomeArtista VARCHAR(255) NOT NULL,
    nacionalidade VARCHAR(255) NOT NULL
);


CREATE TABLE album (
    albumID INT AUTO_INCREMENT PRIMARY KEY,
    nomeAlbum VARCHAR(255) NOT NULL,
    nomeArtista INT,
    ano_lancamento YEAR,
    FOREIGN KEY (artistaID) REFERENCES artista (artistaID)
);

CREATE TABLE musica (
    musicaID INT AUTO_INCREMENT PRIMARY KEY,
    nomeMusica VARCHAR(255) NOT NULL,
    duracaoMusica VARCHAR(255) NOT NULL,
    letraMusica VARCHAR(255) NOT NULL,
    albumID INT,
    artistaID INT
    FOREIGN KEY (albumID) REFERENCES album (albumID)
    FOREIGN KEY (artistaID) REFERENCES artista(artistaID)
);

CREATE TABLE IF NOT EXISTS `participante` (
  `participanteID` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_participacao` enum('Produtor','Compositor','Musico') COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`participanteID`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


CREATE TABLE IF NOT EXISTS `musica_participante` (
  `musicaID` int NOT NULL,
  `albumID` int NOT NULL,
  `artistaID` int NOT NULL,
  `participanteID` int NOT NULL,
  `participacao` varchar(45) NOT NULL,
  PRIMARY KEY (`musicaID`,`albumID`, `artistaID`),
  KEY `participanteID` (`participanteID`),
  KEY `participacao` (`participacao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


INSERT INTO `artista` (`artistaID`, `nomeArtista`, `nacionalidade`) VALUES
(1, 'GNR', 'Portugal'),
(2, 'Dire Straits', 'Reino Unido'),
(3, 'Bryan Adams', 'Canadá'),
(4, 'Maroon 5', 'EUA');


INSERT INTO album (nomeAlbum, nomeArtista, ano_lancamento, artistaID) VALUES 
('Concentrado', 'GNR', 1980, 1),
('Brothers in Arms',' Dire Straits', 1977, 2),
('Making Movies', ' Dire Straits',1977, 2),
('Reckless 30th Anniversary', ' Bryan Adams', 1959, 3),
('Songs About Jane', 'Adam Levine', 2002, 4),
('Dire Straits', 'Dire Straits', 1978, '2'),
('Communiqué', 'Dire Straits', 1979, '2'),
('Love over Gold', 'Dire Straits', 1982, '2'),
('On Every Street', 'Dire Straits', 1991, '2');



INSERT INTO musica (musicaID, nomeMusica, duracaoMusica, letraMusica, albumID, artistaID) VALUES 
(1, 'Sangue Oculto', '00:05:13', NULL, 1, 1),
(2, 'Video Maria', '00:04:41', NULL, 1, 1),
(3, 'Efectivamente', '00:04:00', NULL, 1, 1),
(4, 'Dunas', '00:04:10', NULL, 1, 1),
(5, 'Ana Lee', '00:04:05', NULL, 1, 1),
(6, 'Homens temporariamente sós', '00:04:15', NULL, 1, 1),
(7, 'Tirana', '00:04:00', NULL, 1, 1),
(8, 'Saliva', '00:03:40', NULL, 1, 1),
(9, 'Cais', '00:04:25', NULL, 1, 1),
(10, 'Morte ao sol', '00:03:45', NULL, 1, 1),
(11, 'So Far Away', '00:05:12', NULL, 2, 2),
(12, 'Money for Nothing', '00:08:27', NULL, 2, 2),
(13, 'Walk of Life', '00:04:12', NULL, 2, 2),
(14, 'Your Lateste trick', '00:06:35', NULL, 2, 2),
(15, 'Why Worry', '00:08:32', NULL, 2, 2),
(16, 'The mans too strong', '00:07:00', NULL, 2, 2),
(17, 'One world', '00:03:40', NULL, 2, 2),
(18, 'Brothers in Arms', '00:07:06', NULL, 2, 2),
(19, 'Tunnel of Love', '00:08:00', NULL, 3, 2),
(20, 'Romeo and Juliet', '00:06:01', NULL, 3, 2),
(21, 'Skateaway', '00:06:18', NULL, 3, 2),
(22, 'Expresso Love', '00:05:54', NULL, 3, 2),
(23, 'Hand in Hand', '00:04:30', NULL, 3, 2),
(24, 'Solid Rock', '00:03:07', NULL, 3, 2),
(25, 'Les Boys', '00:04:50', NULL, 3, 2),
(26, 'One Night Love Affair', '00:04:00', NULL, 4, 3),
(27, 'Shes only happy when shs dancin', '00:03:57', NULL, 4, 3),
(28, 'Run to you', '00:03:54', NULL, 4, 3),
(29, 'Jump', '00:04:00', NULL, 4, 3),
(30, 'Heaven', '00:04:02', NULL, 4, 3),
(31, 'Kids Wanna Rock', '00:03:38', NULL, 4, 3),
(32, 'Its only love', '00:03:15', NULL, 4, 3),
(33, 'Long Gone', '00:04:00', NULL, 4, 3),
(34, 'Wild Life', '00:03:50', NULL, 4, 3),
(35, 'The Best of Me', '00:03:30', NULL, 4, 3),
(36, 'Harder to Breathe', '00:02:54', NULL, 5, 4),
(37, 'This Love', '00:03:27', NULL, 5, 4),
(38, 'Shiver', '00:03:01', NULL, 5, 4),
(39, 'She Will Be Loved', '00:04:22', NULL, 5, 4),
(40, 'The sun', '00:03:36', NULL, 5, 4),
(41, 'Sunday Morning', '00:04:06', NULL, 5, 4),
(42, 'Secret', '00:04:16', NULL, 5, 4),
(43,'Bonus - Summer of 69', '00:04:00', '4', '3'),
(44,'Bonus - The Best of Me', '00:03:30', '4', '3');


INSERT INTO `participante` (`participanteID`, `nome`, `participacao`) VALUES
(1, 'Rui Reininho', 'Musico'),
(2, 'Mark Knopfler', 'Compositor'),
(3, 'Jim Vallance', 'Produtor'),
(4, 'Adam Levine', 'Musico');


INSERT INTO `musica_participante` (`musicaID`, `albumID`, `artistaID`, `participanteID`) VALUES
(1, 1, 1, 1),
(2, 1, 1, 1),
(3, 1, 1, 1),
(4, 1, 1, 1),
(5,  1, 1, 1),
(6, 1, 1, 1),
(7, 1, 1, 1),
(8, 1, 1, 1),
(9, 1, 1, 1),
(10, 1, 1, 1),
(11, 2, 2, 2),
(12, 2, 2, 2),
(13,  2, 2, 2),
(14, 2, 2, 2),
(15, 2, 2, 2),
(16, 2, 2, 2),
(17, 2, 2, 2),
(18, 2, 2, 2),
(19, 3, 2, 2),
(20, 3, 2, 2),
(21, 3, 2, 2),
(22, 3, 2, 2),
(23, 3, 2, 2),
(24, 3, 2, 2),
(25, 3, 2, 2),
(26, 4, 3, 3),
(27, 4, 3, 3),
(28, 4, 3, 3),
(29, 4, 3, 3),
(30, 4, 3, 3),
(31, 4, 3, 3),
(32, 4, 3, 3),
(33, 4, 3, 3),
(34, 4, 3, 3),
(35, 4, 3, 3),
(36, 5, 4, 4),
(37, 5, 4, 4),
(38, 5, 4, 4),
(39, 5, 4, 4),
(40, 5, 4, 4),
(41, 5, 4, 4),
(42, 5, 4, 4);


SELECT * FROM artista ORDER BY nomeArtista;

SELECT * FROM album ORDER BY nomeAlbum;

SELECT * FROM album WHERE artistaID = (SELECT artistaID FROM artista WHERE nomeArtista = 'Dire Straits') ORDER BY ano_lancamento;

SELECT * FROM musica WHERE albumID = (SELECT albumID FROM album WHERE nomeAlbum = 'Reckless 30th Anniversary');

SELECT * FROM musica WHERE nomeMusica = 'Walk of Life';

ALTER TABLE musica ADD letraMusica TEXT;

UPDATE `projeto_musica`.`musica` SET `letraMusica` = 'Here comes Johnny singing oldies, goldies\\r\\n\\\"Be-Bop-A-Lula,\\\" \\\"Baby What I Say\\\"\\r\\nHere comes Johnny singing, \\\"I Gotta Woman\\\"\\r\\nDown in the tunnels, trying to make it pay\\r\\nHe got the action, he got the motion\\r\\nYeah, the boy can play\\r\\nDedication, devotion\\r\\nTurning all the night time into the day\\r\\nHe do the song about the sweet lovin\\\' woman\\r\\nHe do the song about the knife\\r\\nHe do the walk, do the walk of life\\r\\nYeah, he do the walk of life\\r\\n\\r\\nHere comes Johnny, gonna tell you the story\\r\\nHand me down my walkin\\\' shoes\\r\\nHere comes Johnny with the power and the glory\\r\\nBackbeat the talkin\\\' blues\\r\\nHe got the action, he got the motion\\r\\nYeah, the boy can play\\r\\nDedication, devotion\\r\\nTurning all the night time into the day\\r\\nThe song about the sweet lovin\\\' woman\\r\\nHe do the song about the knife\\r\\nThen he do the walk, he do the walk of life\\r\\nYeah, he do the walk of life\\r\\n\\r\\nHere comes Johnny singing oldies, goldies\\r\\n\\\"Be-Bop-A-Lula,\\\" \\\"Baby What I Say\\\"\\r\\nHere comes Johnny singing, \\\"I Gotta Woman\\\"\\r\\nDown in the tunnels, trying to make it pay\\r\\nHe got the action, he got the motion\\r\\nYeah, the boy can play\\r\\nDedication, devotion\\r\\nTurning all the night time into the day\\r\\nAnd after all the violence and double talk\\r\\nThere\\\'s just a song in all the trouble and the strife\\r\\nYou do the walk, yeah, you do the walk of life\\r\\nHmm, you do the walk of life' WHERE (`musicaID` = '13');

DELETE FROM musica WHERE albumID = (SELECT albumID FROM album WHERE nomeAlbum = 'Reckless 30th Anniversary') AND nomeMusica LIKE '%Bonus%';

11:39:31 Dumping projeto_musica (all tables)
Running: mysqldump.exe --defaults-file="C:\Users\joaov\AppData\Local\Temp\tmpfotlfmyw.cnf"  --host=localhost --port=3306 --default-character-set=utf8 --user=root --protocol=tcp --skip-triggers "projeto_musica"
-- Warning: column statistics not supported by the server.

11:39:32 Export of C:\Users\joaov\Desktop\Caso Prático 5\caso_pratico_5_projeto_musica.sql has finished

DROP DATABASE projeto_musica;

Creating schema projeto_musica

11:42:57 Restoring C:\Users\joaov\Desktop\Caso Prático 5\caso_pratico_5_projeto_musica.sql
Running: mysql.exe --defaults-file="C:\Users\joaov\AppData\Local\Temp\tmpoa4nheya.cnf"  --protocol=tcp --host=localhost --user=root --port=3306 --default-character-set=utf8 --comments --database=projeto_musica  < "C:\\Users\\joaov\\Desktop\\Caso Prático 5\\caso_pratico_5_projeto_musica.sql"
11:42:57 Import of C:\Users\joaov\Desktop\Caso Prático 5\caso_pratico_5_projeto_musica.sql has finished

CREATE OR REPLACE VIEW view_album 
AS
SELECT 
    nomeAlbum AS Album, 
    nomeArtista AS Artista,
    ano_lancamento AS Lançamento
FROM album
ORDER BY nomeAlbum;

CREATE OR REPLACE VIEW view_artista
AS
SELECT 
    nomeArtista AS Artista,
    nacionalidade AS Nacionalidade
FROM artista
ORDER BY nomeArtista;

CREATE OR REPLACE VIEW view_dire_straits_albuns 
AS
SELECT 
    nomeAlbum AS Album, 
    nomeArtista AS Artista,
    ano_lancamento AS Lançamento
FROM album
WHERE nomeArtista = 'Dire Straits' 
ORDER BY ano_lancamento;

CREATE OR REPLACE VIEW view_reckless_songs 
AS
SELECT 
    artistaID AS Codigo_Artista,
    nomeMusica AS Musica,
    duracaoMusica AS Duração
FROM musica
WHERE albumID = '4'  
ORDER BY nomeMusica; 

CREATE OR REPLACE VIEW view_walk_of_life_info 
AS
SELECT 
    m.nomeMusica AS Musica,
    m.letraMusica AS Letra,
    m.duracaoMusica AS Duracao,
    a.nomeAlbum AS Album,
    ar.nomeArtista AS Artista,
    a.ano_lancamento AS Lançamento,
    p.nome AS Participante,
    p.participacao AS Participacao
FROM musica m
JOIN album a ON m.albumID = a.albumID
JOIN artista ar ON a.artistaID = ar.artistaID
LEFT JOIN musica_participante mp ON m.musicaID = mp.musicaID 
LEFT JOIN participante p ON mp.participanteID = p.participanteID  
WHERE m.nomeMusica = 'Walk of Life';

12:39:32 Dumping projeto_musica (all tables)
Running: mysqldump.exe --defaults-file="C:\Users\joaov\AppData\Local\Temp\tmpvk4xrkt8.cnf"  --host=localhost --port=3306 --default-character-set=utf8 --user=root --protocol=tcp --skip-triggers "projeto_musica"
-- Warning: column statistics not supported by the server.

12:39:33 Export of C:\Users\joaov\Desktop\Caso Prático 5\projeto_musica_completo.sql has finished