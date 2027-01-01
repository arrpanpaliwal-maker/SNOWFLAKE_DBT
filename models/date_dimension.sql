with cte as 
(
    select 
          to_timestamp(started_at) started_at, date(to_timestamp(started_at)) date_Started_At,
          hour(to_timestamp(started_at)) hour_started_at,
          case
            when dayname(to_timestamp(started_at)) in ('Sat','Sun') then
            'WEEKEND'
            else
            'WEEKDAY'
            end as dat_type,
            case
            when month(to_timestamp(started_at)) in (12,1,2) then
            'WINTER'
            else
            'NOT WINTER'
            end as SEASON
            
    from {{ source('demo', 'bike') }}
    where started_at  <> 'started_at'
)

select * from cte