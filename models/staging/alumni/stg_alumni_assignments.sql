{{ config(materialized='table') }}

with worksheet_rows as (
    select cast("FFE_UID" as text) as raw_alumni_id, 'Hethyshi' as assigned_to
    from staging_alumni."Hethyshi"

    union all

    select cast("FFE_UID" as text) as raw_alumni_id, 'Priyanka' as assigned_to
    from staging_alumni."Priyanka"

    union all

    select cast("FFE_UID" as text) as raw_alumni_id, 'Rajeshwari' as assigned_to
    from staging_alumni."Rajeshwari"

    union all

    select cast("FFE_UID" as text) as raw_alumni_id, 'Rizwan' as assigned_to
    from staging_alumni."Rizwan"

    union all

    select cast("FFE_UID" as text) as raw_alumni_id, 'Sandra' as assigned_to
    from staging_alumni."Sandra"

    union all

    select cast("FFE_UID" as text) as raw_alumni_id, 'Shalini' as assigned_to
    from staging_alumni."Shalini"

    union all

    select cast("FFE_UID" as text) as raw_alumni_id, 'Taniksha' as assigned_to
    from staging_alumni."Taniksha"
),

cleaned_assignments as (
    select
        nullif(btrim(raw_alumni_id), '') as alumni_id,
        assigned_to
    from worksheet_rows
)

select distinct
    alumni_id,
    assigned_to
from cleaned_assignments
where alumni_id is not null
