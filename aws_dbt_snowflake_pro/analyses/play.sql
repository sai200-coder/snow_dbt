{%set id = 7%}
{%set is_suphost = 1%}
{%set flag = 1%}

select * from {{ref("bronze_hosts")}}
{% if flag == 1 %}
  where host_id = {{ id }} and is_superhost = {{ is_suphost }}
{% else %}
  where host_id = {{ id }} and is_superhost = 0
{% endif %}