(: 
  4. lekérdezés
  Felhasználókról statisztika készítés, akiknek több, mint 1 geoládájuk van.
  A lekérdezés az API-ról próbálja lekérni a plusz adatokat, hiba esetén alapértelmezett értéket ad.
  Az eredményt a statisztika_schema.xsd alapján validált.
:)

xquery version "3.1";

import schema default element namespace "" at "statisztika_schema.xsd";

declare namespace map = "http://www.w3.org/2005/xpath-functions/map";
declare namespace thread = "java:java.lang.Thread";

let $stats := 
<user_statistics>
    {
        for $cache in doc("adatok.xml")//cache
        let $owner_name := $cache/owner/text()
        let $owner_id := $cache/owner/@id
        
        group by $owner_name, $owner_id
        
        let $count := count($cache)
        where $count > 1
        
        order by $count descending
        
        let $wait := thread:sleep(200)
        
        let $user_api_url := concat("https://api.geocaching.hu/user?member=", encode-for-uri($owner_name))
        let $user_data := try { json-doc($user_api_url) } catch * { () }
        
        return
        <user id="{$owner_id}">
            <name>{$owner_name}</name>
            <email>{
                if ($user_data instance of map(*)) 
                then string(map:get($user_data, "useremail")) 
                else "nincs adat"
            }</email>
            <phone>{
                if ($user_data instance of map(*)) 
                then string(map:get($user_data, "userphone")) 
                else "nincs adat"
            }</phone>
            <cache_count>{$count}</cache_count>
        </user>
    }
</user_statistics>

return validate { $stats }