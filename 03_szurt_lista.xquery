(: 
  3. lekérdezés
  Kigyűjti a kereshető státuszú geoládákat.
  Az eredményt a geocaching_schema.xsd alapján validált.
:)

xquery version "3.1";

import schema default element namespace "" at "geocaching_schema.xsd";

let $filtered_data := 
<geocaching_data>
    <generated_at>{current-dateTime()}</generated_at>
    <caches>
        {
            for $cache in doc("adatok.xml")//cache
            where $cache/status/@id = "1"
            return $cache
        }
    </caches>
</geocaching_data>

return validate { $filtered_data }