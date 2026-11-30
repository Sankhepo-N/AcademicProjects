options obs=100; /* cap input rows for the captured run */

/* Stand-in for the author's CityBike library: three small July samples with the
   same columns as the Citi Bike trip files (2013/2014 use yyyy-mm-dd, 2015 uses m/d/yyyy). */
libname CityBike '.';

data CityBike.citybike2013;
    infile datalines dlm='|' dsd truncover;
    length starttime stoptime $ 19 start_station_name $ 35 end_station_name $ 32 usertype $ 10 birth_year $ 4;
    input tripduration starttime $ stoptime $ start_station_name $ end_station_name $ usertype $ birth_year $ gender;
datalines;
634|2013-07-01 00:00:00|2013-07-01 00:10:34|Pershing Square North|E 43 St & Vanderbilt Ave|Subscriber|1968|2
1147|2013-07-01 00:02:10|2013-07-01 00:21:17|Broadway & E 14 St|Jay St & Tech Pl|Subscriber|1989|1
280|2013-07-01 00:05:44|2013-07-01 00:10:24|W 42 St & 8 Ave|W 33 St & 7 Ave|Subscriber|1953|1
722|2013-07-01 00:08:01|2013-07-01 00:20:03|Pershing Square North|Cliff St & Fulton St|Customer|\N|0
415|2013-07-01 00:11:30|2013-07-01 00:18:25|Lafayette St & Jersey St|Broadway & Battery Pl|Subscriber|1975|1
1860|2013-07-01 00:15:00|2013-07-01 00:46:00|Cherry St|Allen St & Hester St|Subscriber|1991|2
302|2013-07-01 00:20:12|2013-07-01 00:25:14|E 20 St & 2 Ave|E 17 St & Broadway|Subscriber|1982|1
955|2013-07-01 00:24:40|2013-07-01 00:40:35|Pershing Square North|W 45 St & 6 Ave|Subscriber|1994|1
210|2013-07-01 00:30:03|2013-07-01 00:33:33|Broadway & E 14 St|E 7 St & Avenue A|Customer|\N|0
1320|2013-07-01 00:35:20|2013-07-01 00:57:20|Jay St & Tech Pl|Adelphi St & Myrtle Ave|Subscriber|1960|2
;
run;

data CityBike.citybike2014;
    infile datalines dlm='|' dsd truncover;
    length starttime stoptime $ 19 start_station_name $ 35 end_station_name $ 32 usertype $ 10 birth_year $ 4;
    input tripduration starttime $ stoptime $ start_station_name $ end_station_name $ usertype $ birth_year $ gender;
datalines;
540|2014-07-01 00:00:20|2014-07-01 00:09:20|Pershing Square North|E 43 St & Vanderbilt Ave|Subscriber|1979|1
1010|2014-07-01 00:03:10|2014-07-01 00:20:00|Broadway & E 14 St|Jay St & Tech Pl|Subscriber|1986|2
260|2014-07-01 00:06:44|2014-07-01 00:11:04|W 42 St & 8 Ave|W 33 St & 7 Ave|Subscriber|1950|1
801|2014-07-01 00:09:01|2014-07-01 00:22:22|Pershing Square North|Cliff St & Fulton St|Customer|\N|0
390|2014-07-01 00:12:30|2014-07-01 00:19:00|Lafayette St & Jersey St|Broadway & Battery Pl|Subscriber|1972|1
1500|2014-07-01 00:16:00|2014-07-01 00:41:00|Cherry St|Allen St & Hester St|Subscriber|1993|2
330|2014-07-01 00:21:12|2014-07-01 00:26:42|E 20 St & 2 Ave|E 17 St & Broadway|Subscriber|1984|1
870|2014-07-01 00:25:40|2014-07-01 00:40:10|Pershing Square North|W 45 St & 6 Ave|Subscriber|1996|1
180|2014-07-01 00:31:03|2014-07-01 00:34:03|Broadway & E 14 St|E 7 St & Avenue A|Customer|\N|0
1210|2014-07-01 00:36:20|2014-07-01 00:56:30|Jay St & Tech Pl|Adelphi St & Myrtle Ave|Subscriber|1962|2
;
run;

data CityBike.citybike2015;
    infile datalines dlm='|' dsd truncover;
    length starttime stoptime $ 16 start_station_name $ 35 end_station_name $ 32 usertype $ 10 birth_year $ 4;
    input tripduration starttime $ stoptime $ start_station_name $ end_station_name $ usertype $ birth_year $ gender;
datalines;
580|7/1/2015 0:00|7/1/2015 0:09|Pershing Square North|E 43 St & Vanderbilt Ave|Subscriber|1980|1
1100|7/1/2015 0:03|7/1/2015 0:21|Broadway & E 14 St|Jay St & Tech Pl|Subscriber|1987|2
240|7/1/2015 0:06|7/1/2015 0:10|W 42 St & 8 Ave|W 33 St & 7 Ave|Subscriber|1951|1
760|7/1/2015 0:09|7/1/2015 0:21|Pershing Square North|Cliff St & Fulton St|Customer|\N|0
360|7/1/2015 0:12|7/1/2015 0:18|Lafayette St & Jersey St|Broadway & Battery Pl|Subscriber|1973|1
1620|7/1/2015 0:16|7/1/2015 0:43|Cherry St|Allen St & Hester St|Subscriber|1992|2
300|7/1/2015 0:21|7/1/2015 0:26|E 20 St & 2 Ave|E 17 St & Broadway|Subscriber|1985|1
900|7/1/2015 0:25|7/1/2015 0:40|Pershing Square North|W 45 St & 6 Ave|Subscriber|1995|1
200|7/1/2015 0:31|7/1/2015 0:34|Broadway & E 14 St|E 7 St & Avenue A|Customer|\N|0
1250|7/1/2015 0:36|7/1/2015 0:57|Jay St & Tech Pl|Adelphi St & Myrtle Ave|Subscriber|1961|2
;
run;
