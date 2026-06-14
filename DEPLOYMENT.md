# Production deploy notes

## Required GitHub secrets

Set these secrets before deploying the `cicd` branch:

- `DB_PASSWORD`
- `GMAIL_USERNAME`
- `GMAIL_APP_PASSWORD`
- `PUBLIC_BASE_URL`
- `CLOUDINARY_CLOUD_NAME`
- `CLOUDINARY_API_KEY`
- `CLOUDINARY_API_SECRET`
- `GHN_TOKEN`
- `GHN_SHOP_ID`
- `GHN_SHOP_ADDRESS`
- `GHN_SHOP_PROVINCE_ID`
- `GHN_SHOP_DISTRICT_ID`
- `GHN_SHOP_WARD_CODE`
- `VNPAY_TMN_CODE`
- `VNPAY_HASH_SECRET`
- `VNPAY_URL`

`VNPAY_RETURN_URL` is generated as `${PUBLIC_BASE_URL}/vnpay_return` by Docker Compose.

## Data required for product images

Product thumbnails are rendered from `images.source_img` in MySQL. Static assets are packaged in the app, but the product image rows still need to exist in the production database.

After creating a new MySQL volume, import a full data dump that includes at least:

- `categories`
- `publishers`
- `promotions`
- `books`
- `images`
- `stocks`, if stock is managed separately in your data set

Useful checks on the server:

```sh
docker exec -it bookstore_mysql mysql -uroot -p bookstore
```

```sql
select count(*) from books;
select count(*) from images;
select b.b_id, b.title
from books b
left join images i on i.b_id = b.b_id and i.is_thumbnail = 1
where i.img_id is null
limit 20;
```

Rows in `images.source_img` can be either a Cloudinary HTTPS URL or a packaged static path such as `/img/product_imgs/example/example_thumbnail.jpg`.

## Smoke checks

The deploy workflow waits for:

- `GET /actuator/health`
- `GET /img/product_imgs/default_image.png`

Manual checks after deploy:

- `GET /api/ghn/provinces`
- Create a VNPay payment URL from a real invoice and verify `vnp_ReturnUrl` uses the production domain, not `localhost`.
