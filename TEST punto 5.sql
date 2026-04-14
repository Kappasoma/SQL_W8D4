--- 5)	Esporre il fatturato totale per stato per anno. Ordina il risultato per data e per fatturato decrescente.

SELECT R.nomeregione,
       YEAR(V.dataordine) AS ANNO,
       SUM(V.quantita * P.prezzoprodotto) AS FATTURATO
FROM vendite AS V
JOIN prodotti AS P ON V.idprodotto = P.idprodotto
JOIN regioni AS R ON V.regionkey = R.regionkey
GROUP BY YEAR(V.dataordine), R.nomeregione
ORDER BY ANNO, FATTURATO DESC; 