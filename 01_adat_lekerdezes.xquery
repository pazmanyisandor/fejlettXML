(: 
  1. lekérdezés
  A Geocaching weboldalról lekéri és összekapcsolja a Pest megyei geoládákat,
  típusokat és státuszokat.
  Az eredményt adatok.xml néven menti.
:)

xquery version "3.1";

declare namespace map = "http://www.w3.org/2005/xpath-functions/map";

declare function local:fix-date($d) {
    if (empty($d) or string($d) = "" or string($d) = "null") 
    then "1970-01-01T00:00:00"
    else replace(string($d), " ", "T")
};

let $caches_json := json-doc("https://api.geocaching.hu/cachesbystate?state=Pest")?*
let $types_json := json-doc("https://api.geocaching.hu/cachetype")
let $statuses_json := json-doc("https://api.geocaching.hu/status")

return
<geocaching_data>
    <generated_at>{current-dateTime()}</generated_at>
    <caches>
        {
            for $cache in $caches_json
            
            let $t_id := string(map:get($cache, "type"))
            let $s_id := string(map:get($cache, "status"))
            
            let $type_name := map:get($types_json, $t_id)
            let $status_name := map:get($statuses_json, $s_id)
            
            return
            <cache id="{map:get($cache, "id")}">
                <name>{string(map:get($cache, "nickname"))}</name>
                <type id="{$t_id}">{string($type_name)}</type>
                <status id="{$s_id}">{string($status_name)}</status>
                <owner id="{map:get($cache, "owner")}">{string(map:get($cache, "placer"))}</owner>
                <coordinates>
                    <lat>{map:get($cache, "lat")}</lat>
                    <lon>{map:get($cache, "lon")}</lon>
                    <altitude>{map:get($cache, "altitude")}</altitude>
                </coordinates>
                <dates>
                    <rejtve>{xs:dateTime(local:fix-date(map:get($cache, "datehidden")))}</rejtve>
                    <utolso_log>{xs:dateTime(local:fix-date(map:get($cache, "utolsolog")))}</utolso_log>
                </dates>
            </cache>
        }
    </caches>
</geocaching_data>