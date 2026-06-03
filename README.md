# 🏨 Hostlarz — Complete Hostel Management Platform

Hostlarz is a full-scale, multi-platform ecosystem designed to help hostel residents, wardens, and management staff streamline daily hostel life. It replaces tedious paperwork and scattered WhatsApp groups with a unified mobile application and an administrative web dashboard.

---

## 🚀 Key Features

### 📱 Mobile Application (Residents & Staff)
*   **Room Management:** Real-time tracking of room allocations, room types, vacancy calendars, and live availability status.
*   **Smart Booking System:** Seamless booking creation, automated check-in/check-out flows, and a built-in cancellation module with structured refunds.
*   **Guest Profiles & KYC:** Digital guest onboarding with secure ID proof uploads directly to cloud storage.
*   **Integrated Payment Gateway:** Secure in-app fee payments processing UPI, cards, net banking, and wallets with instant automated digital invoicing.
*   **Instant Notifications:** Real-time alerts including booking confirmations, fee payment receipts, automated check-out reminders, and critical updates.

### 💻 Web Admin Panel (Management & Wardens)
*   **Analytics Dashboard:** High-level metrics showing daily/weekly/monthly revenue tracking, live occupancy percentages, and analytical trend charts.
*   **Operational Reports:** Comprehensive daily logs tracking revenue generation, guest history archives, room utilization rates, and staff operational audits exportable to PDF/Excel formats.
*   **System Settings:** Centralized control over global room inventories, structural pricing configurations, staff account permissions, and hostel photo galleries.

---

## 🛠️ Tech Stack & Architecture

### Frontend & Mobile
*   **Framework:** Flutter SDK (Cross-platform iOS & Android)
*   **Language:** Dart

### Backend & Cloud Infrastructure
*   **Runtime Environment:** Node.js (Express.js)
*   **Database:** AWS RDS PostgreSQL (Relational transactional data)
*   **Caching Layer:** Redis (Performance speed-ups and session caching)
*   **Cloud Storage:** Amazon S3 (Encrypted KYC and user document uploads)
*   **Deployment:** Docker containers orchestrated via AWS ECS Fargate with Elastic Load Balancing (ELB)

### Third-Party Integrations
*   **Payments:** Razorpay API (Order creation, signature verification, and webhooks)
*   **SMS Gateway:** MSG91 (OTP authentication and instant transactional alerts)
*   **Email Engine:** SendGrid (Invoices, welcome sequences, and transactional receipts)
*   **Push Notifications:** Firebase Cloud Messaging (FCM)

---

## 🔐 Security & Optimization

*   **API Hardening:** Equipped with rate limiting, Helmet.js headers, strict input validation schemas, and secure Cross-Origin Resource Sharing (CORS) configurations.
*   **Data Integrity:** Sensitive database fields are fully encrypted, application traffic is strictly HTTPS-only, and media assets utilize temporary, pre-signed AWS S3 URLs.
*   **Performance Engineering:** Advanced database indexing, cursor-based pagination, and automated media compression pipelines.
*   **Production Monitoring:** Continuous crash reporting with Sentry, centralized live cloud logs via Amazon CloudWatch, and real-time automated downtime alerts.

---

## 🚦 Getting Started (Local Development)

### Prerequisites
*   Flutter SDK installed
*   Node.js (v18+) installed
*   PostgreSQL & Redis local instances running

### 1. Backend Setup
```bash
cd backend
npm install
