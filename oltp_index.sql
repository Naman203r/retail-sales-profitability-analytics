-- ========================== INDEXES ================================

CREATE INDEX idx_categories_category 
ON superstore_oltp_db.categories(category);

CREATE INDEX idx_geo_postal_city_state_country
ON superstore_oltp_db.geolocations(postal_code,city,state,country);

CREATE INDEX idx_sub_categories_sub_category 
ON superstore_oltp_db.sub_categories(sub_category);




