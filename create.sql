
CREATE TABLE address (
    add_id int  NOT NULL PRIMARY KEY,
    street_name varchar(100)   NOT NULL,
    city varchar(100)   NOT NULL,
    zipcode int   NOT NULL
);

CREATE TABLE "customers" (
    "customer_id" int   NOT NULL PRIMARY KEY,
    "first_name" varchar(50)   NOT NULL,
    "last_name" varchar(50)   NOT NULL
);


CREATE TABLE "ingredient" (
    "ing_name" varchar(100)   NOT NULL PRIMARY KEY,
    "ing_weight" DECIMAL(4,1)   NOT NULL,
    "ing_price" DECIMAL(4,2)   NOT NULL
);
CREATE TABLE "inventory" (
    "ing_name" varchar(100)   NOT NULL PRIMARY KEY,
    "quantity" int   NOT NULL
);

CREATE TABLE "item" (
    "item_id" varchar(50)   NOT NULL PRIMARY KEY,
    "item_name" varchar(100)   NOT NULL,
    "item_cat" varchar(10)   NOT NULL,
    "item_size" varchar(50)   NOT NULL,
    "item_price" DECIMAL(5,2)   NOT NULL
);


CREATE TABLE "recipe" (
    "row_id" int NOT NULL PRIMARY KEY,
    "item_id" varchar(50) NOT NULL,
    "ing_name" varchar(100) NOT NULL,
    "quantity" int NOT NULL,
    CONSTRAINT fk_Ingredient FOREIGN KEY ("ing_name") REFERENCES "ingredient"("ing_name") ON DELETE RESTRICT,
    CONSTRAINT fk_Item FOREIGN KEY ("item_id") REFERENCES "item"("item_id") ON DELETE RESTRICT
);


CREATE TABLE "orders" (
    "row_id" int NOT NULL PRIMARY KEY,
    "order_id" int NOT NULL,
    "customer_id" int NOT NULL,
    "order_date" date NOT NULL,
    "item_id" varchar(50) NOT NULL,
    "quantity" int NOT NULL,
    "delivery" boolean NOT NULL,
    "add_id" int NOT NULL,
    CONSTRAINT fk_Customers FOREIGN KEY ("customer_id") REFERENCES "customers"("customer_id") ON DELETE RESTRICT,
    CONSTRAINT fk_address FOREIGN KEY ("add_id") REFERENCES "address"("add_id") ON DELETE RESTRICT,
    CONSTRAINT fk_Item FOREIGN KEY ("item_id") REFERENCES "item"("item_id") ON DELETE RESTRICT
);



CREATE TABLE "staff" (
    "staff_id" varchar(10)   NOT NULL PRIMARY KEY,
    "first_name" varchar(50)   NOT NULL,
    "last_name" varchar(50)   NOT NULL,
    "position" varchar(50)   NOT NULL,
    "hourly_pay" decimal(5,2)   NOT NULL
);


CREATE TABLE "shift" (
    "shift_id" varchar(10)   NOT NULL PRIMARY KEY,
    "day" varchar(10)   NOT NULL,
    "start_time" time   NOT NULL,
    "end_time" time   NOT NULL
);


CREATE TABLE "roster" (
    "row_id" int NOT NULL,
    "roster_id" varchar(10) NOT NULL,
    "date" date NOT NULL,
    "shift_id" varchar(10) NOT NULL,
    "staff_id" varchar(10) NOT NULL,
    CONSTRAINT fk_Shift FOREIGN KEY ("shift_id") REFERENCES "shift"("shift_id") ON DELETE RESTRICT,
    CONSTRAINT fk_Staff FOREIGN KEY ("staff_id") REFERENCES "staff"("staff_id") ON DELETE RESTRICT
);
