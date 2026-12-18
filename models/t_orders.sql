SELECT *
FROM {{ source('s1', 'orders') }}