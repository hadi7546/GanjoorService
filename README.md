# GanjoorService
Ganjoor museum and ganjoor.net own backend (ASP.NET Core Web API) and frontend (Razor Pages) code

این کد وب سرویس [گنجینهٔ گنجور](https://museum.ganjoor.net) و [گنجور](https://ganjoor.net) و همچنین کد سایت گنجور است.

[فهرست توابع در دسترس](https://api.ganjoor.net)

![https://api.ganjoor.net](https://user-images.githubusercontent.com/582212/91652208-14a63c00-eaaa-11ea-89c2-5acabdfda7de.png)


## Docker (Linux)

This repository now includes a single `Dockerfile` (no docker-compose required).

### Build

```bash
docker build -t ganjoor-tajik .
```

### Run

```bash
docker run --rm -p 8080:8080 ganjoor-tajik
```

The container downloads the SQLite database file at build time and stores it at:

- `/app/data/ganjoor.s3db`

