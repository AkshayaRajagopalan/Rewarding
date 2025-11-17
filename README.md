# Rewarding
This document provides comprehensive instructions for setting up and running the Rails React
application **Rewarding**

## Prerequisites
Before starting, ensure you have the following installed:
- Ruby 3.4.3
- Node.js (v20.x or later)
- bundler
- Yarn (v1.22)
  
## Getting Started

### 1. Backend Setup (Rails)
   **Install Dependencies**
   
   ```bundle install```

**Create the database**

```rails db:create```

**Run migrations**

```rails db:migrate```

**Seed data**

```rails db:seed``` 

### 2. Frontend Setup (React)

**Install JavaScript Dependencies**

```yarn install``` 

### 3. Running the Application

Run Rails and React separately

**Start the Rails server:**
```rails server``` 

### 4. Accessing the Application

Open your browser and navigate to http://localhost:3000

### Development Workflow
**Running Tests**

**Rails tests:**

```rspec```

### Database Management

**Reset the database:**

```rails db:reset```

**Console Access**

**Rails console:**

```rails console```

### Deployment

**Preparing for Production**

**1. Compile assets:**

   ```rails assets:precompile```
   
**2. Check for security vulnerabilities:**

   ```bundle audit```
   
**3. Update environment variables on your production server to match production needs.**

   **Heroku Deployment option**
   ```
   heroku create rewards-app
   heroku run rails db:migrate
   ```
