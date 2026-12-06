select 
        investment_code,
        property_type,
        property_name,
        area_in_cents,
        district,
        town,
        latitude,
        longitude,
        CONCAT(latitude, ",", longitude) as geo_loca,
        purchase_price_inr,
        monthly_emi_inr,
        monthly_rent_inr,
        currency,
        original_price,
        original_emi,
        original_rent
FROM
{{ ref("investment_lands") }}
order by 1
