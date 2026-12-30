<?xml version="1.0" encoding="UTF-8"?>
<!-- Synthetische Testdaten (fiktiv), Raum Essen, EPSG:25832, Höhen NHN. Erzeugt mit 01_create_synthetic_citygml.py -->
<core:CityModel xmlns:core="http://www.opengis.net/citygml/2.0"
    xmlns:bldg="http://www.opengis.net/citygml/building/2.0"
    xmlns:gml="http://www.opengis.net/gml"
    xmlns:xlink="http://www.w3.org/1999/xlink">
  <gml:name>Synthetisches LoD2-Stadtmodell Essen (fiktiv)</gml:name>
  <gml:boundedBy>
    <gml:Envelope srsName="EPSG:25832" srsDimension="3">
      <gml:lowerCorner>362394.262 5701780.866 74.200</gml:lowerCorner>
      <gml:upperCorner>362691.507 5702100.703 100.100</gml:upperCorner>
    </gml:Envelope>
  </gml:boundedBy>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B01">
      <gml:name>B01 (fiktiv)</gml:name>
      <bldg:function>31001_1000</bldg:function>
      <bldg:roofType>3100</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">10.20</bldg:measuredHeight>
      <bldg:storeysAboveGround>2</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B01_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B01_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362406.193 5701805.654 74.200 362404.113 5701815.435 74.200 362417.807 5701818.346 74.200 362419.887 5701808.565 74.200 362406.193 5701805.654 74.200</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B01_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B01_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362406.193 5701805.654 80.400 362419.887 5701808.565 80.400 362418.847 5701813.455 84.400 362405.153 5701810.545 84.400 362406.193 5701805.654 80.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B01_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B01_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362405.153 5701810.545 84.400 362418.847 5701813.455 84.400 362417.807 5701818.346 80.400 362404.113 5701815.435 80.400 362405.153 5701810.545 84.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B01_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B01_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362406.193 5701805.654 74.200 362419.887 5701808.565 74.200 362419.887 5701808.565 80.400 362406.193 5701805.654 80.400 362406.193 5701805.654 74.200</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B01_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B01_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362419.887 5701808.565 74.200 362417.807 5701818.346 74.200 362417.807 5701818.346 80.400 362418.847 5701813.455 84.400 362419.887 5701808.565 80.400 362419.887 5701808.565 74.200</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B01_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B01_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362417.807 5701818.346 74.200 362404.113 5701815.435 74.200 362404.113 5701815.435 80.400 362417.807 5701818.346 80.400 362417.807 5701818.346 74.200</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B01_S07">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B01_P07">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362404.113 5701815.435 74.200 362406.193 5701805.654 74.200 362406.193 5701805.654 80.400 362405.153 5701810.545 84.400 362404.113 5701815.435 80.400 362404.113 5701815.435 74.200</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B02">
      <gml:name>B02 (fiktiv)</gml:name>
      <bldg:function>31001_1000</bldg:function>
      <bldg:roofType>3100</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">9.50</bldg:measuredHeight>
      <bldg:storeysAboveGround>2</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B02_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B02_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362435.067 5701834.351 74.600 362433.196 5701843.154 74.600 362444.933 5701845.649 74.600 362446.804 5701836.846 74.600 362435.067 5701834.351 74.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B02_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B02_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362435.067 5701834.351 80.600 362446.804 5701836.846 80.600 362445.869 5701841.247 84.100 362434.131 5701838.753 84.100 362435.067 5701834.351 80.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B02_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B02_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362434.131 5701838.753 84.100 362445.869 5701841.247 84.100 362444.933 5701845.649 80.600 362433.196 5701843.154 80.600 362434.131 5701838.753 84.100</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B02_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B02_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362435.067 5701834.351 74.600 362446.804 5701836.846 74.600 362446.804 5701836.846 80.600 362435.067 5701834.351 80.600 362435.067 5701834.351 74.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B02_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B02_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362446.804 5701836.846 74.600 362444.933 5701845.649 74.600 362444.933 5701845.649 80.600 362445.869 5701841.247 84.100 362446.804 5701836.846 80.600 362446.804 5701836.846 74.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B02_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B02_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362444.933 5701845.649 74.600 362433.196 5701843.154 74.600 362433.196 5701843.154 80.600 362444.933 5701845.649 80.600 362444.933 5701845.649 74.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B02_S07">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B02_P07">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362433.196 5701843.154 74.600 362435.067 5701834.351 74.600 362435.067 5701834.351 80.600 362434.131 5701838.753 84.100 362433.196 5701843.154 80.600 362433.196 5701843.154 74.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B03">
      <gml:name>B03 (fiktiv)</gml:name>
      <bldg:function>31001_1000</bldg:function>
      <bldg:roofType>3200</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">13.50</bldg:measuredHeight>
      <bldg:storeysAboveGround>3</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B03_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B03_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362461.318 5701860.957 75.000 362459.031 5701871.717 75.000 362474.682 5701875.043 75.000 362476.969 5701864.283 75.000 362461.318 5701860.957 75.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B03_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B03_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362461.318 5701860.957 84.000 362476.969 5701864.283 84.000 362470.445 5701868.520 88.500 362465.555 5701867.480 88.500 362461.318 5701860.957 84.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B03_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B03_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362474.682 5701875.043 84.000 362459.031 5701871.717 84.000 362465.555 5701867.480 88.500 362470.445 5701868.520 88.500 362474.682 5701875.043 84.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B03_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B03_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362476.969 5701864.283 84.000 362474.682 5701875.043 84.000 362470.445 5701868.520 88.500 362476.969 5701864.283 84.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B03_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B03_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362459.031 5701871.717 84.000 362461.318 5701860.957 84.000 362465.555 5701867.480 88.500 362459.031 5701871.717 84.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B03_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B03_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362461.318 5701860.957 75.000 362476.969 5701864.283 75.000 362476.969 5701864.283 84.000 362461.318 5701860.957 84.000 362461.318 5701860.957 75.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B03_S07">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B03_P07">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362476.969 5701864.283 75.000 362474.682 5701875.043 75.000 362474.682 5701875.043 84.000 362476.969 5701864.283 84.000 362476.969 5701864.283 75.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B03_S08">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B03_P08">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362474.682 5701875.043 75.000 362459.031 5701871.717 75.000 362459.031 5701871.717 84.000 362474.682 5701875.043 84.000 362474.682 5701875.043 75.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B03_S09">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B03_P09">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362459.031 5701871.717 75.000 362461.318 5701860.957 75.000 362461.318 5701860.957 84.000 362459.031 5701871.717 84.000 362459.031 5701871.717 75.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B04">
      <gml:name>B04 (fiktiv)</gml:name>
      <bldg:function>31001_2000</bldg:function>
      <bldg:roofType>1000</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">12.50</bldg:measuredHeight>
      <bldg:storeysAboveGround>4</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B04_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B04_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362440.696 5701780.866 74.400 362437.785 5701794.560 74.400 362459.304 5701799.134 74.400 362462.215 5701785.440 74.400 362440.696 5701780.866 74.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B04_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B04_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362440.696 5701780.866 86.900 362462.215 5701785.440 86.900 362459.304 5701799.134 86.900 362437.785 5701794.560 86.900 362440.696 5701780.866 86.900</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B04_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B04_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362440.696 5701780.866 74.400 362462.215 5701785.440 74.400 362462.215 5701785.440 86.900 362440.696 5701780.866 86.900 362440.696 5701780.866 74.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B04_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B04_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362462.215 5701785.440 74.400 362459.304 5701799.134 74.400 362459.304 5701799.134 86.900 362462.215 5701785.440 86.900 362462.215 5701785.440 74.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B04_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B04_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362459.304 5701799.134 74.400 362437.785 5701794.560 74.400 362437.785 5701794.560 86.900 362459.304 5701799.134 86.900 362459.304 5701799.134 74.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B04_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B04_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362437.785 5701794.560 74.400 362440.696 5701780.866 74.400 362440.696 5701780.866 86.900 362437.785 5701794.560 86.900 362437.785 5701794.560 74.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B05">
      <gml:name>B05 (fiktiv)</gml:name>
      <bldg:function>31001_2000</bldg:function>
      <bldg:roofType>1000</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">8.00</bldg:measuredHeight>
      <bldg:storeysAboveGround>2</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B05_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B05_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362545.000 5701791.000 75.300 362545.000 5701809.000 75.300 362575.000 5701809.000 75.300 362575.000 5701791.000 75.300 362545.000 5701791.000 75.300</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B05_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B05_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362545.000 5701791.000 83.300 362575.000 5701791.000 83.300 362575.000 5701809.000 83.300 362545.000 5701809.000 83.300 362545.000 5701791.000 83.300</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B05_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B05_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362545.000 5701791.000 75.300 362575.000 5701791.000 75.300 362575.000 5701791.000 83.300 362545.000 5701791.000 83.300 362545.000 5701791.000 75.300</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B05_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B05_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362575.000 5701791.000 75.300 362575.000 5701809.000 75.300 362575.000 5701809.000 83.300 362575.000 5701791.000 83.300 362575.000 5701791.000 75.300</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B05_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B05_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362575.000 5701809.000 75.300 362545.000 5701809.000 75.300 362545.000 5701809.000 83.300 362575.000 5701809.000 83.300 362575.000 5701809.000 75.300</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B05_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B05_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362545.000 5701809.000 75.300 362545.000 5701791.000 75.300 362545.000 5701791.000 83.300 362545.000 5701809.000 83.300 362545.000 5701809.000 75.300</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B06">
      <gml:name>B06 (fiktiv)</gml:name>
      <bldg:function>31001_1000</bldg:function>
      <bldg:roofType>2100</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">9.00</bldg:measuredHeight>
      <bldg:storeysAboveGround>1</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B06_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B06_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362588.500 5701840.250 75.800 362588.500 5701849.750 75.800 362601.500 5701849.750 75.800 362601.500 5701840.250 75.800 362588.500 5701840.250 75.800</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B06_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B06_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362588.500 5701840.250 81.600 362601.500 5701840.250 81.600 362601.500 5701849.750 84.800 362588.500 5701849.750 84.800 362588.500 5701840.250 81.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B06_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B06_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362588.500 5701840.250 75.800 362601.500 5701840.250 75.800 362601.500 5701840.250 81.600 362588.500 5701840.250 81.600 362588.500 5701840.250 75.800</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B06_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B06_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362601.500 5701840.250 75.800 362601.500 5701849.750 75.800 362601.500 5701849.750 84.800 362601.500 5701840.250 81.600 362601.500 5701840.250 75.800</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B06_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B06_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362601.500 5701849.750 75.800 362588.500 5701849.750 75.800 362588.500 5701849.750 84.800 362601.500 5701849.750 84.800 362601.500 5701849.750 75.800</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B06_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B06_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362588.500 5701849.750 75.800 362588.500 5701840.250 75.800 362588.500 5701840.250 81.600 362588.500 5701849.750 84.800 362588.500 5701849.750 75.800</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B07">
      <gml:name>B07 (fiktiv)</gml:name>
      <bldg:function>31001_1000</bldg:function>
      <bldg:roofType>3100</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">13.70</bldg:measuredHeight>
      <bldg:storeysAboveGround>2</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B07_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B07_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362612.500 5701807.000 76.000 362612.500 5701817.000 76.000 362627.500 5701817.000 76.000 362627.500 5701807.000 76.000 362612.500 5701807.000 76.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B07_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B07_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362612.500 5701807.000 82.500 362627.500 5701807.000 82.500 362627.500 5701812.000 86.700 362612.500 5701812.000 86.700 362612.500 5701807.000 82.500</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B07_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B07_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362612.500 5701812.000 86.700 362627.500 5701812.000 86.700 362627.500 5701817.000 82.500 362612.500 5701817.000 82.500 362612.500 5701812.000 86.700</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B07_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B07_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362612.500 5701807.000 76.000 362627.500 5701807.000 76.000 362627.500 5701807.000 82.500 362612.500 5701807.000 82.500 362612.500 5701807.000 76.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B07_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B07_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362627.500 5701807.000 76.000 362627.500 5701817.000 76.000 362627.500 5701817.000 82.500 362627.500 5701812.000 86.700 362627.500 5701807.000 82.500 362627.500 5701807.000 76.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B07_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B07_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362627.500 5701817.000 76.000 362612.500 5701817.000 76.000 362612.500 5701817.000 82.500 362627.500 5701817.000 82.500 362627.500 5701817.000 76.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B07_S07">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B07_P07">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362612.500 5701817.000 76.000 362612.500 5701807.000 76.000 362612.500 5701807.000 82.500 362612.500 5701812.000 86.700 362612.500 5701817.000 82.500 362612.500 5701817.000 76.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B08">
      <gml:name>B08 (fiktiv)</gml:name>
      <bldg:function>31001_3000</bldg:function>
      <bldg:roofType>1000</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">15.50</bldg:measuredHeight>
      <bldg:storeysAboveGround>5</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B08_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B08_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362651.000 5701854.000 76.400 362651.000 5701866.000 76.400 362669.000 5701866.000 76.400 362669.000 5701854.000 76.400 362651.000 5701854.000 76.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B08_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B08_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362651.000 5701854.000 91.900 362669.000 5701854.000 91.900 362669.000 5701866.000 91.900 362651.000 5701866.000 91.900 362651.000 5701854.000 91.900</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B08_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B08_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362651.000 5701854.000 76.400 362669.000 5701854.000 76.400 362669.000 5701854.000 91.900 362651.000 5701854.000 91.900 362651.000 5701854.000 76.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B08_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B08_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362669.000 5701854.000 76.400 362669.000 5701866.000 76.400 362669.000 5701866.000 91.900 362669.000 5701854.000 91.900 362669.000 5701854.000 76.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B08_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B08_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362669.000 5701866.000 76.400 362651.000 5701866.000 76.400 362651.000 5701866.000 91.900 362669.000 5701866.000 91.900 362669.000 5701866.000 76.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B08_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B08_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362651.000 5701866.000 76.400 362651.000 5701854.000 76.400 362651.000 5701854.000 91.900 362651.000 5701866.000 91.900 362651.000 5701866.000 76.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B09">
      <gml:name>B09 (fiktiv)</gml:name>
      <bldg:function>31001_1000</bldg:function>
      <bldg:roofType>3200</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">14.50</bldg:measuredHeight>
      <bldg:storeysAboveGround>3</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B09_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B09_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362394.262 5702025.450 76.900 362395.932 5702037.333 76.900 362415.738 5702034.550 76.900 362414.068 5702022.667 76.900 362394.262 5702025.450 76.900</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B09_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B09_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362394.262 5702025.450 86.400 362414.068 5702022.667 86.400 362408.961 5702029.443 91.400 362401.039 5702030.557 91.400 362394.262 5702025.450 86.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B09_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B09_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362415.738 5702034.550 86.400 362395.932 5702037.333 86.400 362401.039 5702030.557 91.400 362408.961 5702029.443 91.400 362415.738 5702034.550 86.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B09_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B09_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362414.068 5702022.667 86.400 362415.738 5702034.550 86.400 362408.961 5702029.443 91.400 362414.068 5702022.667 86.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B09_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B09_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362395.932 5702037.333 86.400 362394.262 5702025.450 86.400 362401.039 5702030.557 91.400 362395.932 5702037.333 86.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B09_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B09_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362394.262 5702025.450 76.900 362414.068 5702022.667 76.900 362414.068 5702022.667 86.400 362394.262 5702025.450 86.400 362394.262 5702025.450 76.900</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B09_S07">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B09_P07">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362414.068 5702022.667 76.900 362415.738 5702034.550 76.900 362415.738 5702034.550 86.400 362414.068 5702022.667 86.400 362414.068 5702022.667 76.900</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B09_S08">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B09_P08">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362415.738 5702034.550 76.900 362395.932 5702037.333 76.900 362395.932 5702037.333 86.400 362415.738 5702034.550 86.400 362415.738 5702034.550 76.900</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B09_S09">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B09_P09">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362395.932 5702037.333 76.900 362394.262 5702025.450 76.900 362394.262 5702025.450 86.400 362395.932 5702037.333 86.400 362395.932 5702037.333 76.900</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B10">
      <gml:name>B10 (fiktiv)</gml:name>
      <bldg:function>31001_1000</bldg:function>
      <bldg:roofType>3100</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">9.80</bldg:measuredHeight>
      <bldg:storeysAboveGround>2</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B10_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B10_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362433.467 5702056.626 77.200 362434.650 5702065.044 77.200 362446.533 5702063.374 77.200 362445.350 5702054.956 77.200 362433.467 5702056.626 77.200</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B10_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B10_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362433.467 5702056.626 83.200 362445.350 5702054.956 83.200 362445.942 5702059.165 87.000 362434.058 5702060.835 87.000 362433.467 5702056.626 83.200</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B10_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B10_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362434.058 5702060.835 87.000 362445.942 5702059.165 87.000 362446.533 5702063.374 83.200 362434.650 5702065.044 83.200 362434.058 5702060.835 87.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B10_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B10_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362433.467 5702056.626 77.200 362445.350 5702054.956 77.200 362445.350 5702054.956 83.200 362433.467 5702056.626 83.200 362433.467 5702056.626 77.200</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B10_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B10_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362445.350 5702054.956 77.200 362446.533 5702063.374 77.200 362446.533 5702063.374 83.200 362445.942 5702059.165 87.000 362445.350 5702054.956 83.200 362445.350 5702054.956 77.200</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B10_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B10_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362446.533 5702063.374 77.200 362434.650 5702065.044 77.200 362434.650 5702065.044 83.200 362446.533 5702063.374 83.200 362446.533 5702063.374 77.200</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B10_S07">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B10_P07">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362434.650 5702065.044 77.200 362433.467 5702056.626 77.200 362433.467 5702056.626 83.200 362434.058 5702060.835 87.000 362434.650 5702065.044 83.200 362434.650 5702065.044 77.200</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B11">
      <gml:name>B11 (fiktiv)</gml:name>
      <bldg:function>31001_2000</bldg:function>
      <bldg:roofType>2100</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">4.80</bldg:measuredHeight>
      <bldg:storeysAboveGround>1</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B11_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B11_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362468.997 5702016.804 76.800 362470.110 5702024.727 76.800 362481.003 5702023.196 76.800 362479.890 5702015.273 76.800 362468.997 5702016.804 76.800</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B11_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B11_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362468.997 5702016.804 80.000 362479.890 5702015.273 80.000 362481.003 5702023.196 81.600 362470.110 5702024.727 81.600 362468.997 5702016.804 80.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B11_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B11_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362468.997 5702016.804 76.800 362479.890 5702015.273 76.800 362479.890 5702015.273 80.000 362468.997 5702016.804 80.000 362468.997 5702016.804 76.800</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B11_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B11_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362479.890 5702015.273 76.800 362481.003 5702023.196 76.800 362481.003 5702023.196 81.600 362479.890 5702015.273 80.000 362479.890 5702015.273 76.800</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B11_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B11_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362481.003 5702023.196 76.800 362470.110 5702024.727 76.800 362470.110 5702024.727 81.600 362481.003 5702023.196 81.600 362481.003 5702023.196 76.800</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B11_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B11_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362470.110 5702024.727 76.800 362468.997 5702016.804 76.800 362468.997 5702016.804 80.000 362470.110 5702024.727 81.600 362470.110 5702024.727 76.800</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B12">
      <gml:name>B12 (fiktiv)</gml:name>
      <bldg:function>31001_1000</bldg:function>
      <bldg:measuredHeight uom="urn:adv:uom:m">18.00</bldg:measuredHeight>
      <bldg:storeysAboveGround>6</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B12_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B12_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362456.578 5702074.313 77.500 362458.665 5702089.167 77.500 362483.422 5702085.687 77.500 362481.335 5702070.833 77.500 362456.578 5702074.313 77.500</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B12_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B12_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362456.578 5702074.313 95.500 362481.335 5702070.833 95.500 362483.422 5702085.687 95.500 362458.665 5702089.167 95.500 362456.578 5702074.313 95.500</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B12_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B12_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362456.578 5702074.313 77.500 362481.335 5702070.833 77.500 362481.335 5702070.833 95.500 362456.578 5702074.313 95.500 362456.578 5702074.313 77.500</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B12_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B12_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362481.335 5702070.833 77.500 362483.422 5702085.687 77.500 362483.422 5702085.687 95.500 362481.335 5702070.833 95.500 362481.335 5702070.833 77.500</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B12_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B12_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362483.422 5702085.687 77.500 362458.665 5702089.167 77.500 362458.665 5702089.167 95.500 362483.422 5702085.687 95.500 362483.422 5702085.687 77.500</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B12_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B12_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362458.665 5702089.167 77.500 362456.578 5702074.313 77.500 362456.578 5702074.313 95.500 362458.665 5702089.167 95.500 362458.665 5702089.167 77.500</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B13">
      <gml:name>B13 (fiktiv)</gml:name>
      <bldg:function>31001_1000</bldg:function>
      <bldg:roofType>3100</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">10.80</bldg:measuredHeight>
      <bldg:storeysAboveGround>2</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B13_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B13_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362555.769 5702032.510 77.600 362551.543 5702041.573 77.600 362564.231 5702047.490 77.600 362568.457 5702038.427 77.600 362555.769 5702032.510 77.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B13_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B13_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362555.769 5702032.510 84.000 362568.457 5702038.427 84.000 362566.344 5702042.958 88.400 362553.656 5702037.042 88.400 362555.769 5702032.510 84.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B13_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B13_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362553.656 5702037.042 88.400 362566.344 5702042.958 88.400 362564.231 5702047.490 84.000 362551.543 5702041.573 84.000 362553.656 5702037.042 88.400</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B13_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B13_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362555.769 5702032.510 77.600 362568.457 5702038.427 77.600 362568.457 5702038.427 84.000 362555.769 5702032.510 84.000 362555.769 5702032.510 77.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B13_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B13_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362568.457 5702038.427 77.600 362564.231 5702047.490 77.600 362564.231 5702047.490 84.000 362566.344 5702042.958 88.400 362568.457 5702038.427 84.000 362568.457 5702038.427 77.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B13_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B13_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362564.231 5702047.490 77.600 362551.543 5702041.573 77.600 362551.543 5702041.573 84.000 362564.231 5702047.490 84.000 362564.231 5702047.490 77.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B13_S07">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B13_P07">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362551.543 5702041.573 77.600 362555.769 5702032.510 77.600 362555.769 5702032.510 84.000 362553.656 5702037.042 88.400 362551.543 5702041.573 84.000 362551.543 5702041.573 77.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B14">
      <gml:name>B14 (fiktiv)</gml:name>
      <bldg:function>31001_1000</bldg:function>
      <bldg:roofType>3200</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">13.80</bldg:measuredHeight>
      <bldg:storeysAboveGround>3</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B14_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B14_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362594.621 5702061.423 78.100 362589.972 5702071.392 78.100 362605.379 5702078.577 78.100 362610.028 5702068.608 78.100 362594.621 5702061.423 78.100</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B14_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B14_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362594.621 5702061.423 87.300 362610.028 5702068.608 87.300 362602.719 5702071.268 91.900 362597.281 5702068.732 91.900 362594.621 5702061.423 87.300</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B14_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B14_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362605.379 5702078.577 87.300 362589.972 5702071.392 87.300 362597.281 5702068.732 91.900 362602.719 5702071.268 91.900 362605.379 5702078.577 87.300</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B14_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B14_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362610.028 5702068.608 87.300 362605.379 5702078.577 87.300 362602.719 5702071.268 91.900 362610.028 5702068.608 87.300</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B14_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B14_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362589.972 5702071.392 87.300 362594.621 5702061.423 87.300 362597.281 5702068.732 91.900 362589.972 5702071.392 87.300</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B14_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B14_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362594.621 5702061.423 78.100 362610.028 5702068.608 78.100 362610.028 5702068.608 87.300 362594.621 5702061.423 87.300 362594.621 5702061.423 78.100</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B14_S07">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B14_P07">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362610.028 5702068.608 78.100 362605.379 5702078.577 78.100 362605.379 5702078.577 87.300 362610.028 5702068.608 87.300 362610.028 5702068.608 78.100</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B14_S08">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B14_P08">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362605.379 5702078.577 78.100 362589.972 5702071.392 78.100 362589.972 5702071.392 87.300 362605.379 5702078.577 87.300 362605.379 5702078.577 78.100</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B14_S09">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B14_P09">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362589.972 5702071.392 78.100 362594.621 5702061.423 78.100 362594.621 5702061.423 87.300 362589.972 5702071.392 87.300 362589.972 5702071.392 78.100</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B15">
      <gml:name>B15 (fiktiv)</gml:name>
      <bldg:function>31001_1000</bldg:function>
      <bldg:roofType>3100</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">9.70</bldg:measuredHeight>
      <bldg:storeysAboveGround>2</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B15_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B15_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362636.011 5702023.175 78.000 362632.207 5702031.331 78.000 362643.989 5702036.825 78.000 362647.793 5702028.669 78.000 362636.011 5702023.175 78.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B15_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B15_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362636.011 5702023.175 84.100 362647.793 5702028.669 84.100 362645.891 5702032.747 87.700 362634.109 5702027.253 87.700 362636.011 5702023.175 84.100</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B15_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B15_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362634.109 5702027.253 87.700 362645.891 5702032.747 87.700 362643.989 5702036.825 84.100 362632.207 5702031.331 84.100 362634.109 5702027.253 87.700</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B15_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B15_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362636.011 5702023.175 78.000 362647.793 5702028.669 78.000 362647.793 5702028.669 84.100 362636.011 5702023.175 84.100 362636.011 5702023.175 78.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B15_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B15_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362647.793 5702028.669 78.000 362643.989 5702036.825 78.000 362643.989 5702036.825 84.100 362645.891 5702032.747 87.700 362647.793 5702028.669 84.100 362647.793 5702028.669 78.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B15_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B15_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362643.989 5702036.825 78.000 362632.207 5702031.331 78.000 362632.207 5702031.331 84.100 362643.989 5702036.825 84.100 362643.989 5702036.825 78.000</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_B16">
      <gml:name>B16 (fiktiv)</gml:name>
      <bldg:function>31001_2000</bldg:function>
      <bldg:roofType>1000</bldg:roofType>
      <bldg:measuredHeight uom="urn:adv:uom:m">21.50</bldg:measuredHeight>
      <bldg:storeysAboveGround>7</bldg:storeysAboveGround>
      <bldg:boundedBy>
        <bldg:GroundSurface gml:id="B16_S01">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B16_P01">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362655.255 5702069.297 78.600 362648.493 5702083.798 78.600 362684.745 5702100.703 78.600 362691.507 5702086.202 78.600 362655.255 5702069.297 78.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:GroundSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:RoofSurface gml:id="B16_S02">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B16_P02">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362655.255 5702069.297 100.100 362691.507 5702086.202 100.100 362684.745 5702100.703 100.100 362648.493 5702083.798 100.100 362655.255 5702069.297 100.100</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:RoofSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B16_S03">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B16_P03">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362655.255 5702069.297 78.600 362691.507 5702086.202 78.600 362691.507 5702086.202 100.100 362655.255 5702069.297 100.100 362655.255 5702069.297 78.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B16_S04">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B16_P04">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362691.507 5702086.202 78.600 362684.745 5702100.703 78.600 362684.745 5702100.703 100.100 362691.507 5702086.202 100.100 362691.507 5702086.202 78.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B16_S05">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B16_P05">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362684.745 5702100.703 78.600 362648.493 5702083.798 78.600 362648.493 5702083.798 100.100 362684.745 5702100.703 100.100 362684.745 5702100.703 78.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
      <bldg:boundedBy>
        <bldg:WallSurface gml:id="B16_S06">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="B16_P06">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">362648.493 5702083.798 78.600 362655.255 5702069.297 78.600 362655.255 5702069.297 100.100 362648.493 5702083.798 100.100 362648.493 5702083.798 78.600</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:WallSurface>
      </bldg:boundedBy>
    </bldg:Building>
  </core:cityObjectMember>
</core:CityModel>
