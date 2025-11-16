-- CONSULTAS:

--consulta 1: establecimientos x comuna 
SELECT 
    c.comuna,
    c.region,
    COUNT(e.gid) as cantidad_establecimientos,
    SUM(e.mat_total) as total_matriculas,
    ROUND(AVG(e.mat_total), 2) as promedio_matriculas_por_establecimiento
FROM 
    public.comunas_v1 c
LEFT JOIN 
    public.est_educacionales e 
    ON ST_Contains(c.geom, e.ubicacion)
GROUP BY 
    c.comuna, c.region, c.cut_com
ORDER BY 
    cantidad_establecimientos DESC;


--consulta 2: comunas sin áreas verdes grandes >10.000m cuadrados 
-- vista de áreas verdes con cálculo de área
CREATE VIEW areas_verdes_con_area AS
SELECT 
    gid,
    objectid,
    nombre,
    tipo_snasp,
    region,
    cod_region,
    ST_Area(area::geography) AS area_m2,  -- Calcular área en metros cuadrados
    area as geom
FROM 
    public.areas_verdes;

-- Comunas sin áreas verdes grandes
SELECT 
    c.comuna,
    c.region,
    c.provincia,
    ROUND(c.superficie::numeric, 2) as superficie_comuna_km2,
    COUNT(a.gid) as total_areas_verdes,
    COALESCE(MAX(ST_Area(a.geom::geography)), 0) as area_verde_maxima_m2
FROM 
    public.comunas_v1 c
LEFT JOIN 
    areas_verdes_con_area a ON ST_Intersects(c.geom, a.geom)
GROUP BY 
    c.gid, c.comuna, c.region, c.provincia, c.superficie
HAVING 
    MAX(ST_Area(a.geom::geography)) <= 10000 
    OR MAX(ST_Area(a.geom::geography)) IS NULL
ORDER BY 
    superficie_comuna_km2 DESC;

--consulta 3: rios que cruzan una comuna y calculo de la longitud del tramo dentro de la comuna
SELECT 
    c.comuna
FROM 
    comunas_v1 c
WHERE 
    NOT EXISTS (
        SELECT 1
        FROM areas_verdes_grandes a
        WHERE ST_Disjoint(c.geom, a.area) = FALSE
    );

--consulta 4: establecimientos educacionales a menos de 2 km de un río principal
SELECT 
    e.nom_rbd AS establecimiento,
    e.ubicacion,
    r.nombre_bcn AS rio,
    r.trazado
FROM 
    est_educacionales e
JOIN 
    redes_hidograficas r
ON 
    r.tipo_bcn = 'Río' AND  
    ST_DWithin(e.ubicacion, r.trazado, 2000);  -- 2 km (2000 metros)
