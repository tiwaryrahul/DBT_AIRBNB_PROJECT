{% set configs = [
    {
        "table": "AIRBNB.SILVER.SILVER_BOOKINGS",
        "COLUMNS": "SILVER_bookings.*",
        "alias": "SILVER_bookings"
    },
    {
        "table": "AIRBNB.SILVER.SILVER_LISTINGS",
        "COLUMNS": "SILVER_listings.HOST_ID,
                    SILVER_listings.PROPERTY_TYPE,
                    SILVER_listings.ROOM_TYPE,
                    SILVER_listings.CITY,
                    SILVER_listings.COUNTRY,
                    SILVER_listings.ACCOMMODATES,
                    SILVER_listings.BEDROOMS,
                    SILVER_listings.BATHROOMS,
                    SILVER_listings.PRICE_PER_NIGHT_TAG,
                    SILVER_listings.CREATED_AT AS LISTING_CREATED_AT",
        "alias": "SILVER_listings",
        "JOIN_CONDITION": "SILVER_bookings.LISTING_ID = SILVER_listings.LISTING_ID"
    },
    {
    "table": "AIRBNB.SILVER.SILVER_HOSTS",
    "COLUMNS": "SILVER_hosts.HOST_NAME,
                SILVER_hosts.HOST_SINCE,
                SILVER_hosts.RESPONSE_RATE,
                SILVER_hosts.IS_SUPERHOST,
                SILVER_hosts.RESPONSE_RATE_QUALITY,
                SILVER_hosts.CREATED_AT AS HOST_CREATED_AT",
    "alias": "SILVER_hosts",
    "JOIN_CONDITION": "SILVER_listings.HOST_ID = SILVER_hosts.HOST_ID"
}

] %}




SELECT
    {% for config in configs %}
        {{ config.COLUMNS }}{% if not loop.last %},{% endif %}
    {% endfor %}
FROM
    {% for config in configs %}
        {% if loop.first %}
            {{ config.table }} AS {{ config.alias }}
        {% else %}
            LEFT JOIN {{ config.table }} AS {{ config.alias }}
            ON {{ config['JOIN_CONDITION'] }}
        {% endif %}
    {% endfor %}
