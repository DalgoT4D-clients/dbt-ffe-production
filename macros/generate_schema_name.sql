{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- set default_schema = target.schema -%}

    {%- set intermediate_schema = default_schema if default_schema.split('_')[0] == 'intermediate' else default_schema ~ '_intermediate' -%}

    {%- if custom_schema_name is none -%}

        {# Handle specific cases based on folder names or tags #}
        {% if 'elementary' in node.fqn %}
            {{ target.schema }}_elementary

        {% elif 'staging' in node.fqn and node.fqn.index('staging') + 1 < node.fqn | length %}
            {% set prefix = node.fqn[node.fqn.index('staging') + 1] %}
            {{ intermediate_schema }}_{{ prefix | trim }}

        {% elif 'intermediate' in node.fqn and node.fqn.index('intermediate') + 1 < node.fqn | length %}
            {% set prefix = node.fqn[node.fqn.index('intermediate') + 1] %}
            {{ intermediate_schema }}_{{ prefix | trim }}

        {% elif 'marts' in node.fqn and node.fqn.index('marts') + 1 < node.fqn | length %}
            {% set prefix = node.fqn[node.fqn.index('marts') + 1] %}
            {{ target.schema }}_{{ prefix | trim }}

        {# Fallback to default schema if no specific case matches #}
        {% else %}
            {{ default_schema }}
        {% endif %}

    {%- else -%}

        {{ default_schema }}_{{ custom_schema_name | trim }}

    {%- endif -%}

{%- endmacro %}
