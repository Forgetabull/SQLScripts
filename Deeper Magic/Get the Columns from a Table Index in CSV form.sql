SELECT STUFF((
    SELECT
        ', [' + COL_NAME(ix.object_id, ixc.column_id) + ']'
    FROM
        sys.indexes ix 
    INNER JOIN
        sys.index_columns ixc 
            ON  ix.object_id = ixc.object_id 
            and ix.index_id = ixc.index_id
    INNER JOIN
        sys.tables tab 
            ON ix.object_id = tab.object_id 
    WHERE
        tab.name = 'Timesheet-Details'
FOR XML PATH('')
), 1, 2, '') as [ColumnList]; 