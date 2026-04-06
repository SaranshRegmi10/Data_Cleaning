use housing;

select * from nashville_housingdata


--sales date Management
select saledate from nashville_housingdata;
select saledate,STR_TO_DATE(saledate,'%M %e, %Y') as salesdate,MONTH(STR_TO_DATE(saledate,'%M %e, %Y')) as 
monthnumeric from nashville_housingdata

UPDATE nashville_housingdata
SET saledate = STR_TO_DATE(saledate, '%M %e, %Y');

ALTER TABLE nashville_housingdata
CHANGE COLUMN saledate saledate DATE;

select * from nashville_housingdata

--Populate Property Address Data

select * from nashville_housingdata where PropertyAddress =''


select a.parcelid,a.propertyaddress,b.parcelid,b.propertyaddress, IFNULL(NULLIF(a.propertyaddress,''),b.propertyaddress) as cleanaddress
from nashville_housingdata a
JOIN nashville_housingdata b
on a.parcelid = b.ParcelID  
and a.uniqueid <>  b.uniqueid
where a.PropertyAddress = ''

UPDATE nashville_housingdata a 
JOIN nashville_housingdata b
    ON a.parcelid = b.parcelid
    AND a.uniqueid <> b.uniqueid
SET a.propertyaddress = b.propertyaddress
WHERE a.propertyaddress = '';

SELECT propertyaddress,ha FROM nashville_housingdata


-- Breaking out address into indivisual columns (Address,City,Street)
--SUBSTRING(string, start, length)
select 
SUBSTRING(PropertyAddress,1,LOCATE(" ",PropertyAddress)) as Street
from nashville_housingdata

SELECT 
SUBSTRING(PropertyAddress,LOCATE(" ",PropertyAddress),LOCATE(",",PropertyAddress)-4) as Address
from nashville_housingdata

SELECT
SUBSTRING(PropertyAddress,LOCATE(',',PropertyAddress)+1) as City 
FROM nashville_housingdata

select 
SUBSTRING(PropertyAddress,1,LOCATE(",",PropertyAddress)-1) as Address,
SUBSTRING(PropertyAddress,LOCATE(',',PropertyAddress)+1) as City 
FROM nashville_housingdata


Alter Table nashville_housingdata
ADD Address NVARCHAR(255);

UPDATE nashville_housingdata
SET Address = SUBSTRING(PropertyAddress,1,LOCATE(",",PropertyAddress)-1) 

Alter TABLE nashville_housingdata
ADD City NVARCHAR(255);

UPDATE nashville_housingdata
set City = SUBSTRING(PropertyAddress,LOCATE(',',PropertyAddress)+1)

SELECT * from nashville_housingdata


--Breaking OwnerAddress

SELECT owneraddress from nashville_housingdata

select SUBSTRING_INDEX(owneraddress,',',1) as street from nashville_housingdata

SELECT SUBSTRING_INDEX(SUBSTRING_INDEX(OwnerAddress, ',', 2), ',', -1) AS City from nashville_housingdata

SELECT SUBSTRING_INDEX(owneraddress,',',-1) as State from nashville_housingdata


ALTER TABLE nashville_housingdata
ADD Owner_Street NVARCHAR(255)

ALTER TABLE nashville_housingdata
ADD Owner_City NVARCHAR(255)

ALTER TABLE nashville_housingdata
ADD Owner_State NVARCHAR(255)

UPDATE nashville_housingdata
SET 
    Owner_Street = SUBSTRING_INDEX(OwnerAddress, ',', 1),
    Owner_City = SUBSTRING_INDEX(SUBSTRING_INDEX(OwnerAddress, ',', 2), ',', -1),
    Owner_State = SUBSTRING_INDEX(OwnerAddress, ',', -1)
WHERE OwnerAddress IS NOT NULL;

SELECT * FROM nashville_housingdata

--Change Y and N to Yes and No in 'solid as Vacant' field
SELECT DISTINCT soldasvacant,COUNT(soldasvacant) as Count from nashville_housingdata GROUP BY soldasvacant;

SELECT soldasvacant,
CASE WHEN soldasvacant = 'Y' then 'Yes'
     WHEN soldasvacant = 'N' then 'No'
     ELSE soldasvacant
     END as soldas
FROM nashville_housingdata

UPDATE nashville_housingdata
SET soldasvacant = CASE WHEN soldasvacant = 'Y' then 'Yes'
     WHEN soldasvacant = 'N' then 'No'
     ELSE soldasvacant
     END
WHERE soldasvacant IS NOT NULL

SELECT DISTINCT soldasvacant from nashville_housingdata



--Remove Duplicate
select DISTINCT landuse from nashville_housingdata

