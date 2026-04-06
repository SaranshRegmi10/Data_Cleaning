CREATE TABLE Nashville_HousingData(
  UniqueID  INTEGER,
  ParcelID TEXT,
  LandUse TEXT,
  PropertyAddress TEXT,
  SaleDate TEXT,
  SalePrice TEXT,
  LegalReference TEXT,
  SoldAsVacant TEXT,
  OwnerName TEXT,
  OwnerAddress TEXT,
  Acreage REAL,
  TaxDistrict TEXT,
  LandValue REAL,
  BuildingValue REAL,
  TotalValue REAL,
  YearBuilt REAL,
  Bedrooms REAL,
  FullBath REAL,
  HalfBath REAL
)

TRUNCATE TABLE nashville_housingdata;
set GLOBAL local_infile=1;

LOAD DATA LOCAL INFILE 'D:/SDA_jobOr/Data_Cleaning/Nashville_Housing.csv'
INTO TABLE nashville_housingdata
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'          -- THIS FIXES THE SHIFT
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(UniqueID,
  ParcelID,
  LandUse ,
  PropertyAddress,
  SaleDate,
  SalePrice,
  LegalReference,
  SoldAsVacant ,
  OwnerName,
  OwnerAddress,
  Acreage,
  TaxDistrict,
  LandValue,
  BuildingValue,
  TotalValue,
  YearBuilt,
  Bedrooms,
  FullBath,
  HalfBath) -- List your 40 columns
