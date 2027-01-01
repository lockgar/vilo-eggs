path=/status
python3 -m pip install osmium
python3 - <<'PY'
import osmium
with osmium.SimpleWriter('sample.osm.pbf') as w:
    for i in range(1,21):
        w.add_node(osmium.osm.mutable.Node(id=i,location=(19.04+i/1000,47.5),tags={'place':'village','name':'Test '+str(i)},version=1,timestamp='2026-01-01T00:00:00Z'))
PY
sudo install -o 2022 -g 2022 sample.osm.pbf "$data/map.osm.pbf"
