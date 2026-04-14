--- 6)	Rispondere alla seguente domanda: qual è la categoria di articoli maggiormente richiesta dal mercato?

SELECT C.nomecategoria, SUM(V.quantita) AS TOTALE_VENDUTO
FROM vendite AS V
JOIN prodotti AS P ON V.idprodotto = P.idprodotto
JOIN categorie AS C ON P.idcategoria = C.idcategoria
GROUP BY C.nomecategoria
ORDER BY TOTALE_VENDUTO DESC
LIMIT 1;