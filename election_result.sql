select * from constituencywise_details;

select * from constituencywise_results;

select * from partywise_results;

select * from states;

select * from statewise_results;

-- 1) Total seats

select distinct count('Parliament_Constituency') as total_seats from constituencywise_results;

-- 2) What is the total number of seats available for elections in each state

select 
s.state as state_name,
count(cr.`Parliament Constituency`) as total_seats
from constituencywise_results cr
inner join statewise_results sr on sr.`Parliament Constituency` = cr.`Parliament Constituency`
inner join states s on s.`state id` = sr.`state id`
group by s.state
order by s.state asc;

-- 3) Total Seats Won by NDA Allianz

select
    sum(case 
            when party in (
                'Bharatiya Janata Party - BJP', 
                'Telugu Desam - TDP', 
				'Janata Dal  (United) - JD(U)',
                'Shiv Sena - SHS', 
                'AJSU Party - AJSUP', 
                'Apna Dal (Soneylal) - ADAL', 
                'Asom Gana Parishad - AGP',
                'Hindustani Awam Morcha (Secular) - HAMS', 
                'Janasena Party - JnP', 
				'Janata Dal  (Secular) - JD(S)',
                'Lok Janshakti Party(Ram Vilas) - LJPRV', 
                'Nationalist Congress Party - NCP',
                'Rashtriya Lok Dal - RLD', 
                'Sikkim Krantikari Morcha - SKM'
			) then Won
            else 0 
        end) as NDA_Total_Seats_Won
from 
    partywise_results;




select
    sum(case 
            when party in (
                'Bharatiya Janata Party - BJP'
             ) then Won
            else 0 
        end) as NDA_Total_Seats_Won
from 
    partywise_results;



-- 3) seats won by NDA allianz parties

select 
    party as Party_Name,
    won as Seats_Won
from 
    partywise_results
where 
    party in (
        'Bharatiya Janata Party - BJP', 
        'Telugu Desam - TDP', 
		'Janata Dal  (United) - JD(U)',
        'Shiv Sena - SHS', 
        'AJSU Party - AJSUP', 
        'Apna Dal (Soneylal) - ADAL', 
        'Asom Gana Parishad - AGP',
        'Hindustani Awam Morcha (Secular) - HAMS', 
        'Janasena Party - JnP', 
		'Janata Dal  (Secular) - JD(S)',
        'Lok Janshakti Party(Ram Vilas) - LJPRV', 
        'Nationalist Congress Party - NCP',
        'Rashtriya Lok Dal - RLD', 
        'Sikkim Krantikari Morcha - SKM'
    )
order by Seats_Won desc;

-- 4) Total Seats Won by I.N.D.I.A. Allianz

select 
    sum(case 
            when party in (
                'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Nat`Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Jammu & Kashmir National Conference - JKN',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
            ) then won
            else 0 
        end) as INDIA_Total_Seats_Won
from 
    partywise_results; 
    
    
-- 5) Seats Won by I.N.D.I.A. Allianz Parties

select 
    party as Party_Name,
    won as Seats_Won
from 
    partywise_results
where 
    party in (
				'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Nat`Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Jammu & Kashmir National Conference - JKN',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
    )
order by Seats_Won desc;


-- 6) Add new column field in table partywise_results to get the Party Allianz as NDA, I.N.D.I.A and OTHER

alter table partywise_results
add party_alliance varchar(50);

-- I.N.D.I.A Allianz

set sql_safe_updates = 0;


update partywise_results
set party_alliance = 'I.N.D.I.A'
where party in (
    'Indian National Congress - INC',
    'Aam Aadmi Party - AAAP',
    'All India Trinamool Congress - AITC',
    'Bharat Adivasi Party - BHRTADVSIP',
    'Communist Party of India  (Marxist) - CPI(M)',
    'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
    'Communist Party of India - CPI',
    'Dravida Munnetra Kazhagam - DMK',	
    'Indian Union Muslim League - IUML',
    'Jammu & Kashmir National Conference - JKN',
    'Jharkhand Mukti Morcha - JMM',
    'Kerala Congress - KEC',
    'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
    'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
    'Rashtriya Janata Dal - RJD',
    'Rashtriya Loktantrik Party - RLTP',
    'Revolutionary Socialist Party - RSP',
    'Samajwadi Party - SP',
    'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
    'Viduthalai Chiruthaigal Katchi - VCK'
);

-- NDA Allianz 

update partywise_results
set party_alliance = 'NDA'
where party in (
    'Bharatiya Janata Party - BJP',
    'Telugu Desam - TDP',
    'Janata Dal  (United) - JD(U)',
    'Shiv Sena - SHS',
    'AJSU Party - AJSUP',
    'Apna Dal (Soneylal) - ADAL',
    'Asom Gana Parishad - AGP',
    'Hindustani Awam Morcha (Secular) - HAMS',
    'Janasena Party - JnP',
    'Janata Dal  (Secular) - JD(S)',
    'Lok Janshakti Party(Ram Vilas) - LJPRV',
    'Nationalist Congress Party - NCP',
    'Rashtriya Lok Dal - RLD',
    'Sikkim Krantikari Morcha - SKM'
);


-- OTHER

update partywise_results
set party_alliance = 'OTHER'
where party_alliance is null;


-- 7) Which party alliance (NDA, I.N.D.I.A, or OTHER) won the most seats across all states?

select party_alliance,sum(won) as winning_seat
from partywise_results
group by party_alliance
order by winning_seat desc;


select 
    p.party_alliance,
    count(cr.`Constituency ID`) as Seats_Won
from 
    constituencywise_results cr
join 
    partywise_results p on cr.`Party ID` = p.`Party ID`
where 
    p.party_alliance in ('NDA', 'I.N.D.I.A', 'OTHER')
group by 
    p.party_alliance
order by 
    Seats_Won desc;
    
    
-- 8) Winning candidate's name, their party name, total votes, and the margin of victory for a specific state and constituency?

select 
cr.`Winning Candidate`, 
p.`Party`, 
p.party_alliance, 
cr.`Total Votes`, 
cr.`Margin`, 
cr.`Constituency Name`, 
s.`State`
from constituencywise_results cr
join partywise_results p on cr.`Party ID` = p.`Party ID`
join statewise_results sr on cr.`Parliament Constituency` = sr.`Parliament Constituency`
join states s on sr.`State ID` = s.`State ID`
where s.State = 'Maharashtra' and cr.`Constituency Name` = 'RAVER'; 

-- 9) What is the distribution of EVM votes versus postal votes for candidates in a specific constituency?

select 
cd.`Candidate`,
cd.`Party`,
cd.`EVM Votes`,
cd.`Postal Votes`,
cd.`Total Votes`,
cr.`Constituency Name`
from constituencywise_details cd
join constituencywise_results cr on cd.`Constituency ID` = cr.`Constituency ID`
where cr.`Constituency Name` = 'RAVER'
order by cd.`Total Votes` desc;


-- 10) Which parties won the most seats in s State, and how many seats did each party win?

select 
p.Party,
COUNT(cr.`Constituency ID`) as Seats_Won
from constituencywise_results cr
join partywise_results p on cr.`Party ID` = p.`Party ID`
join statewise_results sr on cr.`Parliament Constituency` = sr.`Parliament Constituency`
join states s on sr.`State ID` = s.`State ID`
where s.state = 'Maharashtra'
group by p.Party
order by Seats_Won desc;

-- 11) What is the total number of seats won by each party alliance (NDA, I.N.D.I.A, and OTHER) in each state for the India Elections 2024

 
select 
s.State AS State_Name,
sum(case when p.party_alliance = 'NDA' then 1 else 0 end) as NDA_Seats_Won,
sum(case when p.party_alliance = 'I.N.D.I.A' then 1 else 0 end) as INDIA_Seats_Won,
sum(case when p.party_alliance = 'OTHER' then 1 else 0 end) as OTHER_Seats_Won
from constituencywise_results cr
join partywise_results p on cr.`Party ID` = p.`Party ID`
join statewise_results sr on cr.`Parliament Constituency` = sr.`Parliament Constituency`
join states s on sr.`State ID` = s.`State ID`
where p.party_alliance in ('NDA', 'I.N.D.I.A', 'OTHER')  #use the state name also
group by s.State
ORDER BY s.State;

-- 12) Which candidate received the highest number of EVM votes in each constituency (Top 10)?

select 
cr.`Constituency Name`,
cd.`Constituency ID`,
cd.`Candidate`,
cd.`EVM Votes`
from constituencywise_details cd
inner join constituencywise_results cr on cd.`Constituency ID` = cr.`Constituency ID`
where 
    cd.`EVM Votes` = (
        select max(cd1.`EVM Votes`)
        from constituencywise_details cd1
        where cd1.`Constituency ID` = cd.`Constituency ID`
    )
order by cd.`EVM Votes` desc
limit 10;

-- 13) Which candidate won and which candidate was the runner-up in each constituency of State for the 2024 elections?

with RankedCandidates as (
    select 
        cd.`Constituency ID`,
        cd.`Candidate`,
        cd.`Party`,
        cd.`EVM Votes`,
        cd.`Postal Votes`,
        cd.`EVM Votes` + cd.`Postal Votes` as Total_Votes,
        row_number() over (partition by cd.`Constituency ID` order by cd.`EVM Votes` + cd.`Postal Votes` desc) as VoteRank
    from 
        constituencywise_details cd
    join 
        constituencywise_results cr on cd.`Constituency ID` = cr.`Constituency ID`
    join 
        statewise_results sr on cr.`Parliament Constituency` = sr.`Parliament Constituency`
    join 
        states s on sr.`State ID` = s.`State ID`
    where 
        s.State = 'Maharashtra'
)

select 
    cr.`Constituency Name`,
    max(case when rc.`VoteRank` = 1 then rc.`Candidate` end) as Winning_Candidate,
    max(case when rc.`VoteRank` = 2 then rc.`Candidate` end) as Runnerup_Candidate
from 
    RankedCandidates rc
join 
    constituencywise_results cr on rc.`Constituency ID` = cr.`Constituency ID`
group by 
    cr.`Constituency Name`
order by 
    cr.`Constituency Name`;
    
    
-- 14) For the state of Maharashtra, what are the total number of seats, total number of candidates, total number of parties, 
--     total votes (including EVM and postal), and the breakdown of EVM and postal votes?

select
count(distinct cr.`Constituency ID`) as Total_Seats,
count(distinct cd.`Candidate`) as Total_Candidates,
count(distinct p.`Party`) as Total_Parties,
sum(cd.`EVM Votes` + cd.`Postal Votes`) as Total_Votes,
sum(cd.`EVM Votes`) as Total_EVM_Votes,
sum(cd.`Postal Votes`) as Total_Postal_Votes
from constituencywise_results cr
join constituencywise_details cd on cr.`Constituency ID` = cd.`Constituency ID`
join statewise_results sr on cr.`Parliament Constituency` = sr.`Parliament Constituency`
join states s on sr.`State ID` = s.`State ID`
join partywise_results p on cr.`Party ID` = p.`Party ID`
where s.State = 'Maharashtra';  






















