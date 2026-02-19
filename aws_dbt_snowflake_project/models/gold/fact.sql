{% set configs = [
    {
        "table": "AIRBNB.GOLD.OBT",
        "COLUMNS": "GOLD_obt.BOOKING_ID,
                    GOLD_obt.LISTING_ID,
                    GOLD_obt.HOST_ID,
                    GOLD_obt.TOTAL_AMOUNT,
                    GOLD_obt.ACCOMMODATES,
                    GOLD_obt.BEDROOMS,
                    GOLD_obt.BATHROOMS,
                    GOLD_obt.PRICE_PER_NIGHT_TAG,
                    GOLD_obt.RESPONSE_RATE",
        "alias": "GOLD_obt"
    },
    {
        "table": "AIRBNB.GOLD.DIM_LISTINGS",
        "COLUMNS": "",
        "alias": "GOLD_listings",
        "JOIN_CONDITION": "GOLD_obt.LISTING_ID = GOLD_listings.LISTING_ID"
    },
    {
        "table": "AIRBNB.GOLD.DIM_HOSTS",
        "COLUMNS": "",
        "alias": "GOLD_hosts",
        "JOIN_CONDITION": "GOLD_obt.HOST_ID = GOLD_hosts.HOST_ID"
    }
] %}

SELECT
    {{ configs[0]['COLUMNS'] }}

FROM
    {% for config in configs %}
        {% if loop.first %}
            {{ config['table'] }} AS {{ config['alias'] }}
        {% else %}
            LEFT JOIN {{ config['table'] }} AS {{ config['alias'] }}
            ON {{ config['JOIN_CONDITION'] }}
        {% endif %}
    {% endfor %}
