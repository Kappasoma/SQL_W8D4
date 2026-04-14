--- 3)	Esporre l’elenco dei prodotti che hanno venduto, in totale, una quantità maggiore della media delle vendite realizzate nell’ultimo anno censito. 
--- (ogni valore della condizione deve risultare da una query e non deve essere inserito a mano). 
--- Nel result set devono comparire solo il codice prodotto e il totale venduto

SELECT P.idprodotto, SUM(quantita) AS 'Totale venduto'  
FROM vendite AS V
JOIN prodotti AS P ON V.idprodotto = P.idprodotto
GROUP BY P.idprodotto
HAVING SUM(quantita) > (SELECT AVG(quantita) FROM vendite WHERE YEAR (dataordine) LIKE '2026*');

--- Inserisco quantità che prima era null 
UPDATE vendite
SET quantita = 30
WHERE N_ordine = 1007;

--- aggiungo dei valori per il 2026
INSERT INTO vendite (N_ordine, dataordine, resellerkey, regionkey, idprodotto, quantita)
VALUES 
    (1008, '2026-01-15', 'RES001', 1, 2, 15),
    (1009, '2026-02-20', 'RES002', 2, 3, 8),
    (1010, '2026-03-10', 'RES003', 1, 4, 22),
    (1011, '2026-04-01', 'RES001', 3, 5, 12);


SELECT P.idprodotto, SUM(quantita) AS 'Totale venduto'  
FROM vendite AS V
JOIN prodotti AS P ON V.idprodotto = P.idprodotto
GROUP BY P.idprodotto
HAVING SUM(quantita) > (SELECT AVG(quantita) FROM vendite WHERE YEAR (dataordine) = '2024');