SELECT * FROM NashvilleHousing

--Date Standardize

ALTER TABLE NashvilleHousing ADD SaleDateConverted date
UPDATE NashvilleHousing SET  SaleDateConverted = CONVERT(Date,SaleDate)

SELECT SaleDateConverted,CONVERT(Date,SaleDate) FROM NashvilleHousing

-- Populate Property Address data

Select *
From PortfolioProject.dbo.NashvilleHousing
--Where PropertyAddress is null
order by ParcelID


Select a.ParcelID, a.PropertyAddress, b.ParcelID, b.PropertyAddress, ISNULL(a.PropertyAddress,b.PropertyAddress)
From PortfolioProject.dbo.NashvilleHousing a
JOIN PortfolioProject.dbo.NashvilleHousing b
	on a.ParcelID = b.ParcelID
	AND a.[UniqueID ] <> b.[UniqueID ]
Where a.PropertyAddress is null

Update a
SET PropertyAddress = ISNULL(a.PropertyAddress,b.PropertyAddress)
From PortfolioProject.dbo.NashvilleHousing a
JOIN PortfolioProject.dbo.NashvilleHousing b
	on a.ParcelID = b.ParcelID
	AND a.[UniqueID ] <> b.[UniqueID ]
Where a.PropertyAddress is null

--Breaking of Address
SELECT PropertyAddress FROM NashvilleHousing

SELECT SUBSTRING(PropertyAddress,1,CHARINDEX(',',PropertyAddress)-1) AS Address1,SUBSTRING(PropertyAddress,CHARINDEX(',',PropertyAddress)+1,len(PropertyAddress)) AS Address2
from NashvilleHousing

ALTER TABLE NashvilleHousing ADD SplitAddress1 NVARCHAR(255)
UPDATE NashvilleHousing SET SplitAddress1=SUBSTRING(PropertyAddress,1,CHARINDEX(',',PropertyAddress)-1)

ALTER TABLE NashvilleHousing ADD SplitAddress2 NVARCHAR(255)
UPDATE NashvilleHousing SET SplitAddress2=SUBSTRING(PropertyAddress,CHARINDEX(',',PropertyAddress)+1,len(PropertyAddress))

ALTER TABLE NashvilleHousing ADD OwnerSplitAddress NVARCHAR(255)
UPDATE NashvilleHousing SET OwnerSplitAddress=PARSENAME(REPLACE(OwnerAddress,',','.'),3)

ALTER TABLE NashvilleHousing ADD OwnerSplitCity NVARCHAR(255)
UPDATE NashvilleHousing SET OwnerSplitCity=PARSENAME(REPLACE(OwnerAddress,',','.'),2)

ALTER TABLE NashvilleHousing ADD OwnerSplitState NVARCHAR(255)
UPDATE NashvilleHousing SET OwnerSplitState=PARSENAME(REPLACE(OwnerAddress,',','.'),1)
