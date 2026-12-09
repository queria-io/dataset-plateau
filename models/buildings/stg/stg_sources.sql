{# 取り込んだ都市の CityGML。1 行が 1 都市。列名を公開する名前に付け替え、地方公共団体コードを付ける #}

select
    city_code,
    {{ local_government_code('city_code') }} as local_government_code,
    pref_code as prefecture_code,
    pref as prefecture,
    city as city_and_county,
    year as fiscal_year,
    spec as specification_version,
    file as file_name,
    page_url,
    zip_url as source_url,
    size as bytes
from {{ ref('raw_sources') }}
