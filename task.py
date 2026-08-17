from fastapi import FastAPI, HTTPException, status
from pydantic import BaseModel, Field

app = FastAPI()

class Product(BaseModel):

    id: int
    name: str = Field(..., min_length=1)
    description: str | None = None
    price: float = Field(..., gt=0)
    stock: int = Field(..., ge=0)
    category: str

class ProductCreate(BaseModel):

    name: str = Field(..., min_length=1)
    description: str | None = None
    price: float = Field(..., gt=0)
    stock: int = Field(..., ge=0)
    category: str

class ProductUpdate(BaseModel):
    
    name: str = Field(..., min_length=1)
    description: str | None = None
    price: float = Field(..., gt=0)
    stock: int = Field(..., ge=0)
    category: str

prod = []

@app.get("/")
def home():
    return {
        "message": "Welcome to E-Commerce API"
    }

@app.post(
    "/products",
    response_model=Product,
    status_code=status.HTTP_201_CREATED)
def create_product(product: ProductCreate):

    new_id = len(prod) + 1
    new_product = {
        "id": new_id,
        "name": product.name,
        "description": product.description,
        "price": product.price,
        "stock": product.stock,
        "category": product.category
    }

    prod.append(new_product)

    return new_product

@app.get(
    "/products",
    response_model=list[Product],
    status_code=status.HTTP_200_OK
)
def get_products(
    category: str | None = None,
    price: float | None = None
):

    result = prod

    if category is not None:
        result = [
            product for product in result
            if product["category"].lower() == category.lower()
        ]

    if price is not None:
        result = [
            product for product in result
            if product["price"] <= price
        ]

    return result

@app.get(
    "/products/{id}",
    response_model=Product
)
def get_product_by_id(id: int):

    for product in prod:
        if product["id"] == id:
            return product

    raise HTTPException(
        status_code=404,
        detail="Product not found"
    )

@app.put(
    "/products/{id}",
    response_model=Product
)
def update_product(id: int, product_update: ProductUpdate):

    for product in prod:

        if product["id"] == id:
            product["name"] = product_update.name
            product["description"] = product_update.description
            product["price"] = product_update.price
            product["stock"] = product_update.stock
            product["category"] = product_update.category

            return product

    raise HTTPException(
        status_code=404,
        detail="Product not found"
    )

@app.delete("/products/{id}")
def delete_product(id: int):

    for product in prod:

        if product["id"] == id:
            prod.remove(product)

            return {
                "message": "Product deleted successfully"
            }

    raise HTTPException(
        status_code=404,
        detail="Product not found"
    )