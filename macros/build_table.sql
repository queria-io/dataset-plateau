{# 公開しない、ビルドの間だけ使う途中の表とビュー (メモリの中のデータベースに置くもの) のマテリアライゼーション。
   作り方は table・view と同じ。公開する表 (table・view・incremental のモデル) と名前を分けて、説明の対象から外す #}
{% materialization build_table, adapter='duckdb' %}
  {{ return(materialization_table_duckdb()) }}
{% endmaterialization %}

{% materialization build_view, adapter='duckdb' %}
  {{ return(materialization_view_default()) }}
{% endmaterialization %}
