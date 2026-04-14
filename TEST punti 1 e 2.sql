--- 1 	Verificare che i campi definiti come PK siano univoci. In altre parole, scrivi una query per determinare l’univocità dei valori di ciascuna PK (una query per tabella implementata).

SELECT idcategoria, COUNT(*) AS conteggio
FROM categorie
GROUP BY idcategoria
HAVING COUNT(*) > 1;

SELECT idcategoria, COUNT(*) AS conteggio
FROM categorie
GROUP BY idcategoria
HAVING COUNT(*) > 1;

SELECT N_ordine, COUNT(*) AS conteggio
FROM vendite
GROUP BY N_ordine
HAVING COUNT(*) > 1;

--- 2 Esporre l’elenco delle transazioni indicando nel result set il codice documento, la data, il nome del prodotto, la categoria del prodotto, 
--- il nome dello stato, il nome della regione di vendita e un campo booleano valorizzato in base alla condizione che siano passati più di 180 giorni 
--- dalla data vendita o meno (>180 -> True, <= 180 -> False)

SELECT N_ordine AS 'CODICE DOCUMENTO', dataordine, P.nomeprodotto, C.nomecategoria, R.nomeregione, A.nomearea,
CASE 
        WHEN DATEDIFF(CURDATE(), dataordine) > 180 THEN TRUE 
        ELSE FALSE 
    END AS 'SCADUTO'
FROM vendite AS V
LEFT OUTER JOIN prodotti AS P ON V.idprodotto = P.idprodotto
LEFT OUTER JOIN categorie AS C ON P.idcategoria = C.idcategoria
LEFT OUTER JOIN regioni AS R ON V.regionkey = R.regionkey
LEFT OUTER JOIN area AS A ON R.regionkey = A.regionkey;

--- inserisco un altro ordine per far comparire un risultato diverso nella colonna SCADUTO (booleano 180 gg) e poi eseguo di nuovo la query sopra
INSERT INTO vendite (N_ordine, dataordine, idprodotto, regionkey)
VALUES ('1007', '2026-04-10', 5, 3);


