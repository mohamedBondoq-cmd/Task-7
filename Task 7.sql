CREATE DATABASE TASKSVN

USE TASKSVN

GO

CREATE SCHEMA MOVIES

GO

CREATE TABLE MOVIES.ACTOR(
act_id int primary key identity,
act_fname char(20),
act_lname char(20),
act_gender char(1) 
)

CREATE TABLE MOVIES.DIRECTOR(
dir_id int primary key identity,
dir_fname char(20),
dir_lname char(20)
)

CREATE TABLE MOVIES.MOVIE_DIRECTION(
act_id int,
dir_id int,
primary key(act_id , dir_id),
FOREIGN  KEY (act_id) references MOVIES.ACTOR(act_id),
FOREIGN  KEY (dir_id) references MOVIES.DIRECTOR(dir_id)
)


CREATE TABLE MOVIES.MOVIE(
mov_id int primary key identity, 
mov_title char(50),
mov_year int,
mov_time int,
mov_lang char(50),
mov_dt_rel date,
mov_re_country char(5)
)

CREATE TABLE MOVIES.MOVIE_CAST(
act_id int,
mov_id int,
role char(30),
primary key(act_id ,mov_id),
FOREIGN  KEY(mov_id) references MOVIES.MOVIE(mov_id),
FOREIGN  KEY (act_id) references MOVIES.ACTOR(act_id)
)

CREATE TABLE MOVIES.REVIEWER(
rev_id int primary key identity,
rev_name char(30)
)

CREATE TABLE MOVIES.GENRES(
gen_id int primary key identity,
gen_title char(20),
)

CREATE TABLE MOVIES.MOVIE_GENRES(
mov_id int,
gen_id int,
primary key(mov_id , gen_id),
FOREIGN  KEY (gen_id) references MOVIES.GENRES(gen_id),
FOREIGN  KEY(mov_id) references MOVIES.MOVIE(mov_id)
)

CREATE TABLE MOVIES.RATING(
mov_id int,
rev_id int,
rev_stars int,
num_o_ratings int,
FOREIGN KEY (rev_id) references MOVIES.REVIEWER (rev_id)
)





