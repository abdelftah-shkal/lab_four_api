# Lab 4 - Rails API (Users & Posts)

A Rails 7.1 API-only application with a one-to-many relationship between **User** and **Post**.

## Relationship

- **User** `has_many :posts`
- **Post** `belongs_to :user`

## API Endpoints

### Users

| Method | Endpoint            | Description     |
| ------ | ------------------- | --------------- |
| GET    | /api/v1/users       | List all users  |
| GET    | /api/v1/users/:id   | Get a user      |
| POST   | /api/v1/users       | Create a user   |
| PATCH  | /api/v1/users/:id   | Update a user   |
| DELETE | /api/v1/users/:id   | Delete a user   |

### Posts

| Method | Endpoint                   | Description            |
| ------ | -------------------------- | ---------------------- |
| GET    | /api/v1/posts              | List all posts         |
| GET    | /api/v1/users/:id/posts    | List posts by user     |
| GET    | /api/v1/posts/:id          | Get a post             |
| POST   | /api/v1/users/:id/posts    | Create a post          |
| PATCH  | /api/v1/posts/:id          | Update a post          |
| DELETE | /api/v1/posts/:id          | Delete a post          |

## Running with Docker

```bash
docker-compose up --build
```

The API will be available at `http://localhost:3001`.

## Postman Collection

Import `api.txt` (Postman v2.1 collection) to test all endpoints. Set `base_url` variable to `http://localhost:3001`.

## Models

```
User
  - name: string (required)
  - email: string (required, unique)

Post
  - title: string (required)
  - body: text (required)
  - user_id: bigint (foreign key)
```
