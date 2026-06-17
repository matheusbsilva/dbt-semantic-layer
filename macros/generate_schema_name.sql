{#
    Use custom schema names verbatim (raw / staging / intermediate / marts)
    instead of dbt's default of prefixing them with the target schema.
    When a model has no +schema config, fall back to the target's default schema.
#}
{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- set default_schema = target.schema -%}
    {%- if custom_schema_name is none -%}
        {{ default_schema }}
    {%- else -%}
        {{ custom_schema_name | trim }}
    {%- endif -%}
{%- endmacro %}
