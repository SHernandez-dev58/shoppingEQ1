CREATE TABLE [ShoppingCartEQ1ProductEQ1] ([ShoppingCartEQ1Id] smallint NOT NULL , [ProductEQ1Id] smallint NOT NULL , [ShoppingCartEQ1ProductQty] smallint NOT NULL , PRIMARY KEY([ShoppingCartEQ1Id], [ProductEQ1Id]));
CREATE NONCLUSTERED INDEX [ISHOPPINGCARTEQ1PRODUCTEQ2] ON [ShoppingCartEQ1ProductEQ1] ([ProductEQ1Id] );

CREATE TABLE [ShoppingCartEQ1] ([ShoppingCartEQ1Id] smallint NOT NULL IDENTITY(1,1), [ShoppingCartEQ1Date] datetime NOT NULL , [CustomerEQ1Id] smallint NOT NULL , [ShoppingCartEQ1Total] money NOT NULL , PRIMARY KEY([ShoppingCartEQ1Id]));
CREATE NONCLUSTERED INDEX [ISHOPPINGCARTEQ2] ON [ShoppingCartEQ1] ([CustomerEQ1Id] );

CREATE TABLE [PromotionEQ1PromotionProduct] ([PromotionEQ1Id] smallint NOT NULL , [ProductEQ1Id] smallint NOT NULL , [PromotionLineId] smallint NOT NULL , PRIMARY KEY([PromotionEQ1Id], [ProductEQ1Id]));
CREATE NONCLUSTERED INDEX [IPROMOTIONEQ1PROMOTIONPRODUCT1] ON [PromotionEQ1PromotionProduct] ([ProductEQ1Id] );

CREATE TABLE [PromotionEQ1] ([PromotionEQ1Id] smallint NOT NULL IDENTITY(1,1), [PromotionEQ1Description] nchar(200) NOT NULL , [PromotionEQ1Image] VARBINARY(MAX) NOT NULL , [PromotionEQ1Image_GXI] varchar(2048) NULL , [PromotionEQ1StarteDate] datetime NOT NULL , [PromotionEQ1EndDate] datetime NOT NULL , [PromotionLastLine] smallint NOT NULL , PRIMARY KEY([PromotionEQ1Id]));

CREATE TABLE [ProductEQ1] ([ProductEQ1Id] smallint NOT NULL IDENTITY(1,1), [ProductEQ1Name] nchar(80) NOT NULL , [ProductEQ1Description] nchar(200) NOT NULL , [ProductEQ1Price] money NOT NULL , [ProductEQ1Photo] VARBINARY(MAX) NOT NULL , [ProductEQ1Photo_GXI] varchar(2048) NULL , [SellerEQ1Id] smallint NOT NULL , [SupplierEQ1Id] smallint NOT NULL , [ProductEQ1CountryId] smallint NOT NULL , [CategoryEQ1Id] smallint NOT NULL , [ShoppingCartEQ1ProductTotal] money NOT NULL , PRIMARY KEY([ProductEQ1Id]));
CREATE UNIQUE NONCLUSTERED INDEX [IPRODUCTNAME] ON [ProductEQ1] ([ProductEQ1Name] );
CREATE NONCLUSTERED INDEX [IPRODUCTEQ2] ON [ProductEQ1] ([CategoryEQ1Id] );
CREATE NONCLUSTERED INDEX [IPRODUCTEQ3] ON [ProductEQ1] ([SupplierEQ1Id] );
CREATE NONCLUSTERED INDEX [IPRODUCTEQ4] ON [ProductEQ1] ([SellerEQ1Id] );
CREATE NONCLUSTERED INDEX [IPRODUCTEQ5] ON [ProductEQ1] ([ProductEQ1CountryId] );

CREATE TABLE [SellerEQ1] ([SellerEQ1Id] smallint NOT NULL IDENTITY(1,1), [SellerEQ1Name] nchar(50) NOT NULL , [SellerEQ1Photo] VARBINARY(MAX) NOT NULL , [SellerEQ1Photo_GXI] varchar(2048) NULL , [CountryEQ1Id] smallint NOT NULL , PRIMARY KEY([SellerEQ1Id]));
CREATE NONCLUSTERED INDEX [ISELLEREQ2] ON [SellerEQ1] ([CountryEQ1Id] );

CREATE TABLE [SupplierEQ1] ([SupplierEQ1Id] smallint NOT NULL IDENTITY(1,1), [SupplierEQ1Name] nchar(100) NOT NULL , PRIMARY KEY([SupplierEQ1Id]));

CREATE TABLE [CustomerEQ1] ([CustomerEQ1Id] smallint NOT NULL IDENTITY(1,1), [CustomerEQ1Name] nchar(80) NOT NULL , [CountryEQ1Id] smallint NOT NULL , [CustomerEQ1Address] nchar(100) NOT NULL , [CustomerEQ1Email] nchar(100) NOT NULL , [CustomerEQ1Phone] nchar(20) NOT NULL , PRIMARY KEY([CustomerEQ1Id]));
CREATE NONCLUSTERED INDEX [ICUSTOMEREQ2] ON [CustomerEQ1] ([CountryEQ1Id] );

CREATE TABLE [PointCardEQ1] ([PointCardEQ1Id] smallint NOT NULL IDENTITY(1,1), [CustomerEQ1Id] smallint NOT NULL , [PointCardEQ1Points] int NOT NULL , [PointCardEQ1Name] nchar(100) NOT NULL , PRIMARY KEY([PointCardEQ1Id]));
CREATE UNIQUE NONCLUSTERED INDEX [IPOINTCARDCUSTOMER] ON [PointCardEQ1] ([CustomerEQ1Id] );

CREATE TABLE [CountryEQ1] ([CountryEQ1Id] smallint NOT NULL IDENTITY(1,1), [CountryEQ1Name] nchar(50) NOT NULL , [CountryEQ1Flag] VARBINARY(MAX) NOT NULL , [CountryEQ1Flag_GXI] varchar(2048) NULL , PRIMARY KEY([CountryEQ1Id]));
CREATE UNIQUE NONCLUSTERED INDEX [ICOUNTRYEQ1NAME] ON [CountryEQ1] ([CountryEQ1Name] );

CREATE TABLE [CategoryEQ1] ([CategoryEQ1Id] smallint NOT NULL IDENTITY(1,1), [CategoryEQ1Name] nchar(50) NOT NULL , PRIMARY KEY([CategoryEQ1Id]));
CREATE UNIQUE NONCLUSTERED INDEX [UCATEGORYEQ1] ON [CategoryEQ1] ([CategoryEQ1Name] );

ALTER TABLE [PointCardEQ1] ADD CONSTRAINT [IPOINTCARDEQ2] FOREIGN KEY ([CustomerEQ1Id]) REFERENCES [CustomerEQ1] ([CustomerEQ1Id]);

ALTER TABLE [CustomerEQ1] ADD CONSTRAINT [ICUSTOMEREQ2] FOREIGN KEY ([CountryEQ1Id]) REFERENCES [CountryEQ1] ([CountryEQ1Id]);

ALTER TABLE [SellerEQ1] ADD CONSTRAINT [ISELLEREQ2] FOREIGN KEY ([CountryEQ1Id]) REFERENCES [CountryEQ1] ([CountryEQ1Id]);

ALTER TABLE [ProductEQ1] ADD CONSTRAINT [IPRODUCTEQ4] FOREIGN KEY ([SellerEQ1Id]) REFERENCES [SellerEQ1] ([SellerEQ1Id]);
ALTER TABLE [ProductEQ1] ADD CONSTRAINT [IPRODUCTEQ3] FOREIGN KEY ([SupplierEQ1Id]) REFERENCES [SupplierEQ1] ([SupplierEQ1Id]);
ALTER TABLE [ProductEQ1] ADD CONSTRAINT [IPRODUCTEQ2] FOREIGN KEY ([CategoryEQ1Id]) REFERENCES [CategoryEQ1] ([CategoryEQ1Id]);
ALTER TABLE [ProductEQ1] ADD CONSTRAINT [IPRODUCTEQ5] FOREIGN KEY ([ProductEQ1CountryId]) REFERENCES [CountryEQ1] ([CountryEQ1Id]);

ALTER TABLE [PromotionEQ1PromotionProduct] ADD CONSTRAINT [IPROMOTIONEQ1PROMOTIONPRODUCT2] FOREIGN KEY ([PromotionEQ1Id]) REFERENCES [PromotionEQ1] ([PromotionEQ1Id]);
ALTER TABLE [PromotionEQ1PromotionProduct] ADD CONSTRAINT [IPROMOTIONEQ1PROMOTIONPRODUCT1] FOREIGN KEY ([ProductEQ1Id]) REFERENCES [ProductEQ1] ([ProductEQ1Id]);

ALTER TABLE [ShoppingCartEQ1] ADD CONSTRAINT [ISHOPPINGCARTEQ2] FOREIGN KEY ([CustomerEQ1Id]) REFERENCES [CustomerEQ1] ([CustomerEQ1Id]);

ALTER TABLE [ShoppingCartEQ1ProductEQ1] ADD CONSTRAINT [ISHOPPINGCARTEQ1PRODUCTEQ3] FOREIGN KEY ([ShoppingCartEQ1Id]) REFERENCES [ShoppingCartEQ1] ([ShoppingCartEQ1Id]);
ALTER TABLE [ShoppingCartEQ1ProductEQ1] ADD CONSTRAINT [ISHOPPINGCARTEQ1PRODUCTEQ2] FOREIGN KEY ([ProductEQ1Id]) REFERENCES [ProductEQ1] ([ProductEQ1Id]);

