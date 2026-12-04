{#- True for TikTok columns that are ratios or averages (ctr, cpc, cpm, frequency, cost_per_*, value_per_*, *_roas,
    averages, and percentage *_rate columns). Summing them over a week or month is meaningless, so the roll-ups leave
    them NULL. TikTok names its purchase value total_complete_payment_rate: total_*_rate columns are values, not rates
    (checked 2026-12-04: every other *_rate equals 100 * its count / clicks or impressions). -#}
{%- macro tiktok_is_ratio(name) -%}
    {%- set n = name | lower -%}
    {{ return(
        n in ['ctr', 'cpc', 'cpm', 'frequency']
        or '_per_' in n
        or n.startswith('avg_') or n.startswith('average_') or n.endswith('_avg')
        or n.endswith('_roas')
        or ((n.endswith('_rate') or n.endswith('_rate_v_2')) and not n.startswith('total_'))
    ) }}
{%- endmacro -%}
