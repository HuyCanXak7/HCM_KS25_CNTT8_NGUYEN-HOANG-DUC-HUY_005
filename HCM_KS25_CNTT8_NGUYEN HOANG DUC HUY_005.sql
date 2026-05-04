CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE team (
team_id INT  PRIMARY KEY,
Team_name VARCHAR(255),
team_country VARCHAR(255),
team_owner VARCHAR(255),
team_datecreate DATE
);

CREATE TABLE player (
player_id INT PRIMARY KEY,
player_fullname VARCHAR(255),
player_nickname VARCHAR(255),
player_location VARCHAR(255),
player_salary INT
);

CREATE TABLE game (
game_id INT PRIMARY KEY,
time_game TIME,
result INT 
);

CREATE TABLE match_statistic (
kills INT,
deaths INT,
assits INT
);

ALTER TABLE `esportsmanagement`.`player` 
ADD COLUMN `team_id` INT NULL AFTER `player_salary`;

ALTER TABLE `esportsmanagement`.`player` 
ADD INDEX `team_id_idx` (`team_id` ASC) VISIBLE;
;
ALTER TABLE `esportsmanagement`.`player` 
ADD CONSTRAINT `team_id`
  FOREIGN KEY (`team_id`)
  REFERENCES `esportsmanagement`.`team` (`team_id`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;

ALTER TABLE `esportsmanagement`.`game` 
ADD COLUMN `team_id` INT NULL AFTER `result`;

ALTER TABLE `esportsmanagement`.`game` 
ADD CONSTRAINT `team_idgame`
  FOREIGN KEY (`team_id`)
  REFERENCES `esportsmanagement`.`team` (`team_id`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;
  
  ALTER TABLE `esportsmanagement`.`match_statistic` 
ADD COLUMN `game_id` INT NULL AFTER `assits`;
ALTER TABLE `esportsmanagement`.`match_statistic` 
ADD INDEX `match_id_idx` (`game_id` ASC) VISIBLE;
;
ALTER TABLE `esportsmanagement`.`match_statistic` 
ADD CONSTRAINT `match_id`
  FOREIGN KEY (`game_id`)
  REFERENCES `esportsmanagement`.`game` (`game_id`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;
  ALTER TABLE `esportsmanagement`.`match_statistic` 
ADD COLUMN `match_static_id` INT NOT NULL AFTER `game_id`,
ADD PRIMARY KEY (`match_static_id`);
;
ALTER TABLE `esportsmanagement`.`match_statistic` 
CHANGE COLUMN `match_static_id` `match_static_id` INT NOT NULL FIRST;



ALTER TABLE `esportsmanagement`.`game` 
ADD COLUMN `price` DECIMAL(10,2) NULL AFTER `team_id`;

ALTER TABLE `esportsmanagement`.`team` 
CHANGE COLUMN `team_country` `team_rejion` VARCHAR(255) NULL DEFAULT NULL ;

DROP TABLE `esportsmanagement`.`game`;
DROP TABLE `esportsmanagement`.`match_statistic`;

ALTER TABLE `esportsmanagement`.`player` 
CHANGE COLUMN `player_salary` `player_salary` DECIMAL(10,2) NULL DEFAULT NULL ;

ALTER TABLE `esportsmanagement`.`team` 
CHANGE COLUMN `team_datecreate` `team_year` YEAR NULL DEFAULT NULL ;

INSERT INTO `esportsmanagement`.`team` (`team_id`, `Team_name`, `team_rejion`, `team_owner`, `team_year`) VALUES ('001', 'thuachattay', 'VN', 'DUC HUY', 2007);
INSERT INTO `esportsmanagement`.`team` (`team_id`, `Team_name`, `team_rejion`, `team_owner`, `team_year`) VALUES ('002', 'teamhai', 'USA', 'PHUC ĐUY', 1975);
INSERT INTO `esportsmanagement`.`team` (`team_id`, `Team_name`, `team_rejion`, `team_owner`, `team_year`) VALUES ('003', 'TEAMBA', 'US', 'VAN HOANG', 2020);
INSERT INTO `esportsmanagement`.`team` (`team_id`, `Team_name`, `team_rejion`, `team_owner`, `team_year`) VALUES ('004', 'TEAMTU', 'TW', 'KHOA ', 2025);
INSERT INTO `esportsmanagement`.`team` (`team_id`, `Team_name`, `team_rejion`, `team_owner`, `team_year`) VALUES ('005', 'TEAMNAM', 'TQ', 'CHI LAN', 2019);

INSERT INTO `esportsmanagement`.`player` (`player_id`, `player_fullname`, `player_nickname`, `player_location`, `player_salary`, `team_id`) VALUES ('101', 'NGUYEN HOANG DUC HUY', 'VUA DI RUNG', 'VN', '50', '001');
INSERT INTO `esportsmanagement`.`player` (`player_id`, `player_fullname`, `player_nickname`, `player_location`, `player_salary`, `team_id`) VALUES ('102', 'LE PHUC DUY', 'DUY SORRY', 'DUBAI', '10', '002');
INSERT INTO `esportsmanagement`.`player` (`player_id`, `player_fullname`, `player_nickname`, `player_location`, `player_salary`, `team_id`) VALUES ('103', 'NGUYEN VAN HOANG', 'VUA CO BAC THIEU NO TUM LUM', 'CAMPUCHIA', '05', '003');
INSERT INTO `esportsmanagement`.`player` (`player_id`, `player_fullname`, `player_nickname`, `player_location`, `player_salary`, `team_id`) VALUES ('104', 'DANG TRAN ANH KHOA', 'KHOA SE', 'NKR', '10', '004');
INSERT INTO `esportsmanagement`.`player` (`player_id`, `player_fullname`, `player_nickname`, `player_location`, `player_salary`, `team_id`) VALUES ('105', 'BACH CHI LAN', 'LU NGAN', 'USA', '01', '005');
UPDATE `esportsmanagement`.`player` SET `player_location` = 'di rung' WHERE (`player_id` = '101');
UPDATE `esportsmanagement`.`player` SET `player_location` = 'di top' WHERE (`player_id` = '102');
UPDATE `esportsmanagement`.`player` SET `player_location` = 'duong duoi' WHERE (`player_id` = '103');
UPDATE `esportsmanagement`.`player` SET `player_location` = 'ho tro' WHERE (`player_id` = '104');
UPDATE `esportsmanagement`.`player` SET `player_location` = 'xa thu' WHERE (`player_id` = '105');


INSERT INTO `esportsmanagement`.`game` (`game_id`, `time_game`, `result`, `team_id`, `price`) VALUES ('111', '60:10:10', '30', '001', '100');
INSERT INTO `esportsmanagement`.`game` (`game_id`, `time_game`, `result`, `team_id`, `price`) VALUES ('222', '55:03:03', '21', '002', '100');
INSERT INTO `esportsmanagement`.`game` (`game_id`, `time_game`, `result`, `team_id`, `price`) VALUES ('333', '40:04:04', '11', '003', '100');
INSERT INTO `esportsmanagement`.`game` (`game_id`, `time_game`, `result`, `team_id`, `price`) VALUES ('444', '60:06:06', '01', '004', '100');
INSERT INTO `esportsmanagement`.`game` (`game_id`, `time_game`, `result`, `team_id`, `price`) VALUES ('555', '60:07:07', '03', '005', '100');

INSERT INTO `esportsmanagement`.`match_statistic` (`match_static_id`, `kills`, `deaths`, `assits`, `game_id`) VALUES ('1011', '100', '98', '72', '111');
INSERT INTO `esportsmanagement`.`match_statistic` (`match_static_id`, `kills`, `deaths`, `assits`, `game_id`) VALUES ('1022', '151', '72', '98', '222');
INSERT INTO `esportsmanagement`.`match_statistic` (`match_static_id`, `kills`, `deaths`, `assits`, `game_id`) VALUES ('1033', '200', '150', '172', '333');
INSERT INTO `esportsmanagement`.`match_statistic` (`match_static_id`, `kills`, `deaths`, `assits`, `game_id`) VALUES ('1044', '213', '200', '109', '444');
INSERT INTO `esportsmanagement`.`match_statistic` (`match_static_id`, `kills`, `deaths`, `assits`, `game_id`) VALUES ('1055', '212', '199', '200', '555');

SET SQL_SAFE_UPDATES =0;
UPDATE player
SET player_salary = player_salary * 1.2
WHERE player_location = 'di rung';

DELETE FROM team 
WHERE team_owner IS NULL;

