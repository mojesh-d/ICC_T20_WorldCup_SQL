--CREATE ONE DATABASE NAME CRICKET
create database cricket 
use cricket
--Then import the file ICC Mens T20 Worldcup
SELECT * FROM [dbo].[ICC Mens T20 Worldcup]
/*1) Prepare the output in which you will be having following column: venue,match_detail (column gives the data in string format team1 vs team2
and if match is affected by rain then the format will be team1 vs team2 (match abandoned due to rain)),total_run_scored(total runs scored in a match),
total_fall_of_wickets(total fall wicket in a match),winners.*/
select
    Venue,
    case
        when First_Innings_Score is null and Second_Innings_Score is null  then
            concat(_1st_Team, ' vs ', _2nd_Team, ' (match abandoned due to rain)')
         else
           concat(_1st_Team, ' vs ', _2nd_Team)
   end as match_detail,
    coalesce(First_Innings_Score, 0) + coalesce(Second_Innings_Score, 0) as total_run_scored,
    cast(coalesce(Fall_of_wickets_First_Innings, 0) as int) + 
    cast(coalesce(Fall_of_wickets_Second_Innings, 0) as int)as total_fall_of_wickets,
    Winners AS winners
from
    [ICC Mens T20 Worldcup]

--2) Create a view that will give you the name of team and total run scored by team in entire world cup

create view TeamTotalRuns as
select
    team_name,
    sum(runs_scored) as total_runs
from (
   select 
        _1st_Team as team_name,
        First_Innings_Score as runs_scored
   from [ICC Mens T20 Worldcup]

   union all
    select _2nd_Team as team_name, Second_Innings_Score as runs_scored
     from [ICC Mens T20 Worldcup]) as team_scores
group by team_name;

select * from TeamTotalRuns

--3) Write a query that will give you the name of the player who became player of the match for most number of time

select top 1 
    player_of_the_match,
    count(*) as number_of_times
from[ICC Mens T20 Worldcup]
group by player_of_the_match
order by number_of_times desc

--4)Write a query that will give you the name of the player who became player of the match for less number of time
select top 1 
    player_of_the_match,
    count(*) as number_of_times
from[ICC Mens T20 Worldcup]
group by player_of_the_match
order by number_of_times asc

--5)Write a query that will give you the name of the player who became player of the match for most  number of time 2nd player.
with cte as(
select  player_of_the_match,
    count(player_of_the_match) as number_of_times ,
	dense_rank()over(order by  count(player_of_the_match)  desc) as rnk
	from [ICC Mens T20 Worldcup]
	group by player_of_the_match)
	select * from cte where rnk=2


--6) Write a query that will display the name of the venue of match where the average of first innings score is 6th lowest.
with AverageScores as (
    select
        Venue,
        avg(First_Innings_Score ) AS avg_first_innings_score, ROW_NUMBER() OVER (ORDER BY AVG(First_Innings_Score )ASC) AS rank
   from [ICC Mens T20 Worldcup]
    group by Venue)
select  *
from AverageScores 
where rank = 6

select* from [ICC Mens T20 Worldcup]

--7)Write a query that will give you the name of the player who score highest runs in world_cup
select top 1 top_scorer,
highest_score 
from[ICC Mens T20 Worldcup]
order by highest_score desc


--8)Find how many matches were played in each venues.
select venue,
count(*) as matches 
from [ICC Mens T20 Worldcup]
group by venue

