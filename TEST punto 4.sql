--- 4)	Esporre l’elenco dei soli prodotti venduti e per ognuno di questi il fatturato totale per anno. 

SELECT P.nomeprodotto, 
       SUM(V.quantita * P.prezzoprodotto) AS FATTURATO,
       YEAR(V.dataordine) AS ANNO
FROM vendite AS V
JOIN prodotti AS P ON V.idprodotto = P.idprodotto
GROUP BY YEAR(V.dataordine), P.nomeprodotto
ORDER BY ANNO, P.nomeprodotto;