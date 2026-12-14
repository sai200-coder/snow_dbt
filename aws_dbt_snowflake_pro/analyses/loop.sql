{% set co=['HOST_ID', 'IS_SUPERHOST', 'HOST_NAME'] %}


select
{% for col in co %}
  {{ col }}
   {% if not loop.last %},{% endif %}
{% endfor %}
from {{ ref('bronze_hosts') }}