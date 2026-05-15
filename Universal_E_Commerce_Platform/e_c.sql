create database Universal_E_Commerce_Platform
go
use Universal_E_Commerce_Platform
--AUTHENTICATION & USERS MODULE
go
CREATE TABLE Users (
    Id INT PRIMARY KEY IDENTITY,
    FirstName NVARCHAR(100),
    LastName NVARCHAR(100),
    UserName NVARCHAR(100),
    Email NVARCHAR(255) UNIQUE,
    PhoneNumber NVARCHAR(50),
    PasswordHash NVARCHAR(MAX),
    AuthProvider NVARCHAR(50),
    ExternalProviderId NVARCHAR(255),
    ProfileImage NVARCHAR(MAX),
    Gender NVARCHAR(20),
    BirthDate DATE,
    IsActive BIT DEFAULT 1,
    IsVerified BIT DEFAULT 0,
    CreatedAt DATETIME  not null,
    CreatedBy NVARCHAR(100) not null,
    UpdatedAt DATETIME,
    UpdatedBy NVARCHAR(100),
    DeletedAt DATETIME,
    DeletedBy NVARCHAR(100) not null,
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE ExternalLogins (
    Id INT PRIMARY KEY IDENTITY,
    UserId INT,
    Provider NVARCHAR(50),
    ProviderUserId NVARCHAR(255),
    AccessToken NVARCHAR(MAX),
    CreatedAt DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (UserId) REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE Roles (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(100),
    Description NVARCHAR(MAX),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE Permissions (
    Id INT PRIMARY KEY IDENTITY,
    PermissionKey NVARCHAR(200),
    Description NVARCHAR(MAX),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE UserRoles (
    Id INT PRIMARY KEY IDENTITY,
    UserId INT,
    RoleId INT,
    FOREIGN KEY (UserId) REFERENCES Users(Id),
    FOREIGN KEY (RoleId) REFERENCES Roles(Id)
)
go
CREATE TABLE RolePermissions (
    Id INT PRIMARY KEY IDENTITY,
    RoleId INT,
    PermissionId INT,
    FOREIGN KEY (RoleId) REFERENCES Roles(Id),
    FOREIGN KEY (PermissionId) REFERENCES Permissions(Id)
)

--ADDRESS SYSTEM
go
CREATE TABLE UserAddresses (
    Id INT PRIMARY KEY IDENTITY,
    UserId INT,
    AddressLine1 NVARCHAR(255),
    AddressLine2 NVARCHAR(255),
    City NVARCHAR(100),
    Region NVARCHAR(100),
    PostalCode NVARCHAR(50),
    Country NVARCHAR(100),
    IsDefault BIT DEFAULT 0,
    FOREIGN KEY (UserId) REFERENCES Users(Id)
)

--PRODUCT SYSTEM
go
CREATE TABLE Categories (
    Id INT PRIMARY KEY IDENTITY,
    ParentCategoryId INT NULL,
    Name NVARCHAR(255),
    Slug NVARCHAR(255),
    Icon NVARCHAR(MAX),
    ImageUrl NVARCHAR(MAX),
    Description NVARCHAR(MAX),
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (ParentCategoryId) REFERENCES Categories(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE Brands (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(255),
    LogoUrl NVARCHAR(MAX),
    Description NVARCHAR(MAX),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE Products (
    Id INT PRIMARY KEY IDENTITY,
    CategoryId INT,
    BrandId INT NULL,
    Name NVARCHAR(255),
    Slug NVARCHAR(255),
    SKU NVARCHAR(100),
    ShortDescription NVARCHAR(500),
    Description NVARCHAR(MAX),
    ProductType NVARCHAR(100),
    BasePrice DECIMAL(18,2),
    SalePrice DECIMAL(18,2),
    CostPrice DECIMAL(18,2),
    IsCustomizable BIT DEFAULT 0,
    IsFeatured BIT DEFAULT 0,
    IsPublished BIT DEFAULT 0,
    ApprovalStatus NVARCHAR(50),
    Weight DECIMAL(18,2),
    SEO_Title NVARCHAR(255),
    SEO_Description NVARCHAR(MAX),
    FOREIGN KEY (CategoryId) REFERENCES Categories(Id),
    FOREIGN KEY (BrandId) REFERENCES Brands(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE ProductImages (
    Id INT PRIMARY KEY IDENTITY,
    ProductId INT,
    ImageUrl NVARCHAR(MAX),
    IsPrimary BIT DEFAULT 0,
    SortOrder INT,
    FOREIGN KEY (ProductId) REFERENCES Products(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
--PRODUCT ATTRIBUTES ENGINE
CREATE TABLE Attributes (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(255),
    DataType NVARCHAR(50),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE AttributeValues (
    Id INT PRIMARY KEY IDENTITY,
    AttributeId INT,
    Value NVARCHAR(255),
    FOREIGN KEY (AttributeId) REFERENCES Attributes(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE ProductAttributes (
    Id INT PRIMARY KEY IDENTITY,
    ProductId INT,
    AttributeId INT,
    AttributeValueId INT,
    FOREIGN KEY (ProductId) REFERENCES Products(Id),
    FOREIGN KEY (AttributeId) REFERENCES Attributes(Id),
    FOREIGN KEY (AttributeValueId) REFERENCES AttributeValues(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
--PRODUCT VARIANTS
CREATE TABLE ProductVariants (
    Id INT PRIMARY KEY IDENTITY,
    ProductId INT,
    SKU NVARCHAR(100),
    Price DECIMAL(18,2),
    StockQuantity INT,
    Weight DECIMAL(18,2),
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (ProductId) REFERENCES Products(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE VariantAttributes (
    Id INT PRIMARY KEY IDENTITY,
    VariantId INT,
    AttributeValueId INT,
    FOREIGN KEY (VariantId) REFERENCES ProductVariants(Id),
    FOREIGN KEY (AttributeValueId) REFERENCES AttributeValues(Id)
)
go
--INVENTORY SYSTEM
CREATE TABLE Warehouses (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(255),
    Address NVARCHAR(MAX),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE Inventory (
    Id INT PRIMARY KEY IDENTITY,
    VariantId INT,
    WarehouseId INT,
    Quantity INT,
    MinimumStock INT,
    FOREIGN KEY (VariantId) REFERENCES ProductVariants(Id),
    FOREIGN KEY (WarehouseId) REFERENCES Warehouses(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE InventoryMovements (
    Id INT PRIMARY KEY IDENTITY,
    VariantId INT,
    MovementType NVARCHAR(50),
    Quantity INT,
    Notes NVARCHAR(MAX),
    FOREIGN KEY (VariantId) REFERENCES ProductVariants(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
--CART SYSTEM
CREATE TABLE Carts (
    Id INT PRIMARY KEY IDENTITY,
    UserId INT NULL,
    SessionId NVARCHAR(255),
    FOREIGN KEY (UserId) REFERENCES Users(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE CartItems (
    Id INT PRIMARY KEY IDENTITY,
    CartId INT,
    VariantId INT,
    Quantity INT,
    UnitPrice DECIMAL(18,2),
    FOREIGN KEY (CartId) REFERENCES Carts(Id),
    FOREIGN KEY (VariantId) REFERENCES ProductVariants(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
--WISHLIST SYSTEM
CREATE TABLE Wishlists (
    Id INT PRIMARY KEY IDENTITY,
    UserId INT,
    ProductId INT,
    FOREIGN KEY (ProductId) REFERENCES Products(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
--ORDER SYSTEM
go
CREATE TABLE Orders (
    Id INT PRIMARY KEY IDENTITY,
    UserId INT,
    OrderNumber NVARCHAR(100),
    Status NVARCHAR(50),
    PaymentStatus NVARCHAR(50),
    ShippingStatus NVARCHAR(50),
    SubTotal DECIMAL(18,2),
    ShippingCost DECIMAL(18,2),
    DiscountAmount DECIMAL(18,2),
    TotalAmount DECIMAL(18,2),
    Currency NVARCHAR(10),
    Notes NVARCHAR(MAX),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE OrderItems (
    Id INT PRIMARY KEY IDENTITY,
    OrderId INT,
    ProductId INT,
    VariantId INT,
    ProductName NVARCHAR(255),
    Quantity INT,
    UnitPrice DECIMAL(18,2),
    TotalPrice DECIMAL(18,2),
    FOREIGN KEY (OrderId) REFERENCES Orders(Id),
    FOREIGN KEY (ProductId) REFERENCES Products(Id),
    FOREIGN KEY (VariantId) REFERENCES ProductVariants(Id)
)
go
--PAYMENT SYSTEM
CREATE TABLE Payments (
    Id INT PRIMARY KEY IDENTITY,
    OrderId INT,
    PaymentMethod NVARCHAR(100),
    TransactionId NVARCHAR(255),
    Amount DECIMAL(18,2),
    Status NVARCHAR(50),
    PaidAt DATETIME,
    FOREIGN KEY (OrderId) REFERENCES Orders(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE Refunds (
    Id INT PRIMARY KEY IDENTITY,
    PaymentId INT,
    Amount DECIMAL(18,2),
    Reason NVARCHAR(MAX),
    Status NVARCHAR(50),
    FOREIGN KEY (PaymentId) REFERENCES Payments(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
--SHIPPING SYSTEM
CREATE TABLE ShippingMethods (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(255),
    Price DECIMAL(18,2),
    EstimatedDays INT,
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE Shipments (
    Id INT PRIMARY KEY IDENTITY,
    OrderId INT,
    ShippingMethodId INT,
    TrackingNumber NVARCHAR(255),
    Status NVARCHAR(50),
    ShippedAt DATETIME,
    DeliveredAt DATETIME,
    FOREIGN KEY (OrderId) REFERENCES Orders(Id),
    FOREIGN KEY (ShippingMethodId) REFERENCES ShippingMethods(Id),
    CreatedAt DATETIME  not null,
    CreatedBy int not null REFERENCES Users(Id),
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
--REVIEW SYSTEM
go
CREATE TABLE Reviews (
    Id INT PRIMARY KEY IDENTITY,
    UserId INT,
    ProductId INT,
    Rating INT,
    Comment NVARCHAR(MAX),
    IsApproved BIT DEFAULT 0,
    FOREIGN KEY (UserId) REFERENCES Users(Id),
    FOREIGN KEY (ProductId) REFERENCES Products(Id),
    CreatedAt DATETIME  not null,
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
--CUSTOM CLOTHING SYSTEM
CREATE TABLE CustomRequests (
    Id INT PRIMARY KEY IDENTITY,
    UserId INT,
    ProductId INT,
    Status NVARCHAR(50),
    Notes NVARCHAR(MAX),
    EstimatedPrice DECIMAL(18,2),
    FinalPrice DECIMAL(18,2),
    FOREIGN KEY (UserId) REFERENCES Users(Id),
    FOREIGN KEY (ProductId) REFERENCES Products(Id),
    CreatedAt DATETIME  not null,
    UpdatedAt DATETIME,
    UpdatedBy int  REFERENCES Users(Id),
    DeletedAt DATETIME,
    DeletedBy  int  REFERENCES Users(Id),
    IsDeleted bit DEFAULT 0
)
go
CREATE TABLE BodyMeasurements (
    Id INT PRIMARY KEY IDENTITY,
    CustomRequestId INT,
    Height DECIMAL(18,2),
    Weight DECIMAL(18,2),
    Chest DECIMAL(18,2),
    Waist DECIMAL(18,2),
    Hips DECIMAL(18,2),
    Shoulder DECIMAL(18,2),
    SleeveLength DECIMAL(18,2),
    FOREIGN KEY (CustomRequestId) REFERENCES CustomRequests(Id)
)
go
CREATE TABLE CustomRequestImages (
    Id INT PRIMARY KEY IDENTITY,
    CustomRequestId INT,
    ImageUrl NVARCHAR(MAX),
    FOREIGN KEY (CustomRequestId) REFERENCES CustomRequests(Id)
)
go
CREATE TABLE CustomRequestTimeline (
    Id INT PRIMARY KEY IDENTITY,

    CustomRequestId INT NOT NULL,

    Status NVARCHAR(100) NOT NULL,

    Notes NVARCHAR(MAX),

    CreatedAt DATETIME DEFAULT GETDATE(),

    CreatedBy INT NOT NULL,

    FOREIGN KEY (CustomRequestId)
        REFERENCES CustomRequests(Id),

    FOREIGN KEY (CreatedBy)
        REFERENCES Users(Id)
);
go
INSERT INTO Users (FirstName,LastName,UserName,Email,PhoneNumber,PasswordHash,AuthProvider,ExternalProviderId,
ProfileImage,Gender,BirthDate,IsActive,IsVerified,CreatedAt,CreatedBy,UpdatedAt,UpdatedBy,DeletedAt,DeletedBy,IsDeleted
)
VALUES ('Abderrahim','MOUTIK','MOUTIK Abderrahim',
    'moutikabdomoutik@gmail.com','+212600000000','admin', -- password (replace later with hashed password)
    'LOCAL',NULL,NULL,'Male','2000-01-01',1,1,GETDATE(),'SYSTEM',NULL,NULL,NULL,'SYSTEM',0
);
INSERT INTO Roles (Name,Description,CreatedAt,CreatedBy,UpdatedAt,UpdatedBy,DeletedAt,DeletedBy,IsDeleted)
VALUES
(
    'Customer','Standard customer account allowed to browse products, place orders, manage wishlist, cart, addresses, and track purchases.',
    GETDATE(),1,NULL,NULL,NULL,1,0
),
(
    'Designer','Creative user responsible for creating, customizing, validating, and managing product designs, visual assets, and custom clothing configurations.',
    GETDATE(),1,NULL,NULL,NULL,1,0
),
(
    'Admin','Administrative role with access to platform management features including users, products, orders, inventory, reports, moderation, and business operations.',
    GETDATE(),1,NULL,NULL,NULL,1,0
),
(
    'SuperAdmin','Highest privilege role with full system access including platform configuration, security settings, role management, audit logs, and all administrative permissions.',
    GETDATE(),1,NULL,NULL,NULL,1,0
);
go
INSERT INTO Permissions (
    PermissionKey,
    Description,
    CreatedAt,
    CreatedBy,
    UpdatedAt,
    UpdatedBy,
    DeletedAt,
    DeletedBy,
    IsDeleted
)
VALUES
-- =======================
-- USER MANAGEMENT
-- =======================
('USER_VIEW', 'View user accounts and profiles', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('USER_CREATE', 'Create new users manually from admin panel', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('USER_UPDATE', 'Edit user information and profile data', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('USER_DELETE', 'Soft delete or deactivate user accounts', GETDATE(), 1, NULL, NULL, NULL, 1, 0),

-- =======================
-- ROLE & PERMISSION MANAGEMENT
-- =======================
('ROLE_VIEW', 'View roles and role assignments', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('ROLE_CREATE', 'Create new roles', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('ROLE_UPDATE', 'Update existing roles', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('ROLE_DELETE', 'Delete roles from system', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('PERMISSION_MANAGE', 'Manage system permissions and mapping to roles', GETDATE(), 1, NULL, NULL, NULL, 1, 0),

-- =======================
-- PRODUCT MANAGEMENT
-- =======================
('PRODUCT_VIEW', 'View products and catalog', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('PRODUCT_CREATE', 'Add new products', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('PRODUCT_UPDATE', 'Update product details, price, and stock', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('PRODUCT_DELETE', 'Remove products from catalog', GETDATE(), 1, NULL, NULL, NULL, 1, 0),

-- =======================
-- CUSTOM CLOTHING SYSTEM
-- =======================
('DESIGN_CREATE', 'Create custom clothing designs', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('DESIGN_APPROVE', 'Approve or reject submitted designs', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('DESIGN_MANAGE', 'Full control over design templates and configurations', GETDATE(), 1, NULL, NULL, NULL, 1, 0),

-- =======================
-- ORDERS & SALES
-- =======================
('ORDER_VIEW', 'View customer orders', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('ORDER_UPDATE', 'Update order status (processing, shipped, delivered)', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('ORDER_CANCEL', 'Cancel or refund orders', GETDATE(), 1, NULL, NULL, NULL, 1, 0),

-- =======================
-- ANALYTICS & REPORTS
-- =======================
('REPORT_VIEW', 'Access system reports and analytics dashboard', GETDATE(), 1, NULL, NULL, NULL, 1, 0),

-- =======================
-- SYSTEM ADMIN
-- =======================
('SYSTEM_CONFIG', 'Manage system configuration and settings', GETDATE(), 1, NULL, NULL, NULL, 1, 0),
('AUDIT_VIEW', 'View audit logs and system activity tracking', GETDATE(), 1, NULL, NULL, NULL, 1, 0);