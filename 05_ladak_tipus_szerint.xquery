(: 
  5. lekérdezés
  Típusnév szerinti rendezése a geoládáknak. Ahol egyenlőség van, ott név szerinti 
  rendezés van alkalmazva.
  Magyar nyelvű rendezést használtam, hogy az ékezetes betűk megfelelő helyen legyenek a sorban.
:)

xquery version "3.1";

import schema default element namespace "" at "geocaching_schema.xsd";

let $sorted_data := 
<geocaching_data>
    <generated_at>{current-dateTime()}</generated_at>
    <caches>
        {
            for $cache in doc("adatok.xml")//cache
            
            order by $cache/type collation "http://www.w3.org/2013/collation/UCA?lang=hu", 
                     $cache/name collation "http://www.w3.org/2013/collation/UCA?lang=hu"
            
            return $cache
        }
    </caches>
</geocaching_data>

return validate { $sorted_data }