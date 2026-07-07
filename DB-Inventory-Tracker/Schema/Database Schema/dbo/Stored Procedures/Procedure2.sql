CREATE PROCEDURE [dbo].spdbsum
AS
SET NOCOUNT ON;  

INSERT stg.MAXDBUSE

SELECT
    CONVERT(CHAR(10),GetDate(),112) PULLDT
	,UNPVT.database_id
    ,UNPVT.[DataBase]
    ,MaxLastUse     = max(UNPVT.MaxLastUse)
from
   (
    SELECT
        database_id, [DataBase], last_user_seek, last_user_scan, last_user_lookup, last_user_update
    from
        (
            SELECT
				 database_id		= DB.database_id
                ,[DataBase]         = DB.[name]
                ,last_user_seek     = max(IU.last_user_seek)
                ,last_user_scan     = max(IU.last_user_scan)
                ,last_user_lookup   = max(IU.last_user_lookup)
                ,last_user_update   = max(IU.last_user_update)
            from
                sys.databases as DB
                inner join sys.dm_db_index_usage_stats as IU on
                    IU.database_id = DB.database_id
            group by
                DB.database_id, DB.[name]
        ) as DBIU
    ) as P unpivot (MaxLastUse for ColumnName in (last_user_seek, last_user_scan, last_user_lookup, last_user_update)) as UNPVT
group by
    UNPVT.database_id, UNPVT.[DataBase]
order by
    UNPVT.database_id





RETURN 0
