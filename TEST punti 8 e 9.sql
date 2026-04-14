--- 8)	Creare una vista sui prodotti in modo tale da esporre una “versione denormalizzata” delle informazioni utili (codice prodotto, nome prodotto, nome categoria)

CREATE VIEW INFO_UTILI AS
SELECT P.idprodotto, P.nomeprodotto, C.nomecategoria
FROM prodotti AS P 
JOIN categorie AS C ON P.idcategoria = C.idcategoria;

--- 9) Creare una vista per le informazioni geografiche

CREATE VIEW INFO_GEOGRAFICHE AS
SELECT A.nomearea, R.nomeregione
FROM area as A 
JOIN regioni AS R ON A.regionkey = R.regionkey;