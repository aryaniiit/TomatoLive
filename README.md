# Tomato Live – Order Dispatch & Live Tracking Backend

A backend system for managing food orders, asynchronous rider dispatch, real-time order tracking, secure payment processing, and AI-powered customer support.

## 🚀 Project Overview

Tomato Live is designed to handle high-volume food delivery operations, supporting approximately 50,000 daily orders in a single city.

The system provides:
- Secure customer, restaurant, rider, and admin authentication.
- Order creation and lifecycle management.
- Asynchronous rider dispatch using background workers.
- Rider location tracking using Redis GEO.
- Real-time order updates using Server-Sent Events (SSE).
- Secure and idempotent payment webhook processing.
- AI-powered customer support grounded in actual order data.
- API documentation using Swagger/OpenAPI.

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Node.js | Backend runtime |
| Express.js | REST API framework |
| PostgreSQL | Relational database |
| Redis | Geospatial rider tracking and queue support |
| BullMQ | Background job processing |
| JWT | Authentication |
| Zod | Request validation |
| Server-Sent Events | Real-time tracking |
| Swagger/OpenAPI | API documentation |

## 📁 Project Structure

```text
tomato-live-backend/
├── db/
│   └── schema.sql
├── scripts/
│   └── simulate.js
├── src/
│   ├── app.js
│   ├── auth.js
│   ├── config.js
│   ├── db.js
│   ├── dispatch.js
│   ├── eval.js
│   ├── events.js
│   ├── orders.js
│   ├── payments.js
│   ├── riders.js
│   ├── server.js
│   ├── support.js
│   ├── tracking.js
│   └── worker.js
├── docker-compose.yml
├── openapi.json
├── package.json
├── .env.example
└── README.md
```

## ⚙️ Local Installation

### Prerequisites

- Node.js
- PostgreSQL
- Redis
- Docker Desktop (recommended)

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/tomato-live-backend.git
cd tomato-live-backend
```

### 2. Install dependencies

```bash
npm install
```

### 3. Configure environment variables

Copy `.env.example` to `.env` and configure the required database, Redis, JWT, and webhook settings.

### 4. Start PostgreSQL and Redis

```bash
docker compose up -d
```

### 5. Run database migrations

```bash
npm run migrate
```

### 6. Start the API server

```bash
npm run dev
```

### 7. Start the background worker

Open another terminal:

```bash
npm run worker
```

## 🔗 API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| POST | `/api/orders` | Create an order |
| POST | `/api/orders/:id/status` | Update order status |
| GET | `/api/orders/:id` | Get order details |
| GET | `/api/orders/:id/track` | Real-time order tracking |
| POST | `/api/riders/:id/location` | Update rider location |
| GET | `/api/riders/:id/offers` | Get rider offers |
| POST | `/api/riders/:id/offers/:offerId/accept` | Accept an order offer |
| POST | `/api/payments/webhook` | Process payment webhook |

## 📚 API Documentation

After starting the server, access the API documentation at:

```text
http://localhost:5000/docs
```

## 🔐 Security Features

- JWT-based authentication and role-based access.
- Request validation.
- Idempotent order creation.
- Secure payment webhook signature verification.
- Duplicate payment event protection.
- Consistent API error responses.

## ⚡ Dispatch & Tracking

- Background processing for rider dispatch.
- Redis GEO-based nearby rider discovery.
- Rider availability and capacity checks.
- Time-limited rider offers.
- Real-time order status and location updates.

## 🤖 AI Customer Support

The support module uses order information to answer customer questions such as:

- Where is my order?
- Why is my order delayed?

Responses are grounded in available order data rather than invented order statuses.

## 🧪 Testing

Run the available simulation script:

```bash
npm run simulate
```

The evaluation actor endpoints can be enabled through the environment configuration.

## 🚀 Deployment

The backend is designed to run with:
- A Node.js web service for REST APIs.
- A background worker for asynchronous dispatch.
- PostgreSQL for persistent data.
- Redis for queues and geospatial operations.


**Project:** Tomato Live – Order Dispatch & Live Tracking Backend
