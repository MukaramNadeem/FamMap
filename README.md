<div align="center">
  <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&weight=600&size=40&pause=1000&color=008080&center=true&vCenter=true&width=600&lines=FamMap;Family+Travel+Tracker" alt="Typing SVG" />
</div>

FamMap is a full-stack web application designed for families and friends to collectively track their international travels. Developed as part of Angela Yu's Web Development Bootcamp, this project features an interactive world map where multiple users can log their visited countries, with each person's travels highlighted in their chosen signature color.

## Key Features

<div align="center">
  <img src="assets/mukaram.png" width="32%" alt="Mukaram Map" />
  <img src="assets/ahmad.png" width="32%" alt="Ahmad Map" />
  <img src="assets/mubashir.png" width="32%" alt="Mubashir Map" />
</div>

- **Multi-User Tracking**: Create and manage individual profiles for different family members or friends.
- **Personalized Colors**: Assign unique colors to each user to differentiate their travels on the shared map.
- **Persistent Data**: Uses a PostgreSQL database to store user profiles and travel history securely.
- **Dynamic Interface**: Built with EJS templates for a responsive and interactive user experience.
- **Smart Search**: Add countries by name; the application automatically maps inputs to ISO country codes using a dedicated lookup table.

## Technologies Used

- **Backend**: Node.js, Express.js
- **Database**: PostgreSQL (via the pg driver)
- **Frontend**: HTML5, Vanilla CSS, EJS (Embedded JavaScript)
- **Middleware**: body-parser for handling form submissions

## Prerequisites

To run this project locally, you will need to have the following installed:
- Node.js (v14.0 or higher)
- npm (distributed with Node.js)
- PostgreSQL

## Getting Started

Follow these steps to set up the project on your local machine.

### 1. Clone the Repository
```bash
git clone https://github.com/MukaramNadeem/FamMap.git
cd FamMap
```

### 2. Install Dependencies
```bash
npm install
```

### 3. Database Configuration
The application requires a PostgreSQL database named `world`.

1. Create a new database in PostgreSQL called `world`.
2. Run the SQL commands found in `queries.sql` to create the `users`, `visited_countries`, and `countries` tables.
3. Import the country data:
   - In pgAdmin (or your preferred SQL client), right-click the `countries` table.
   - Select the **Import/Export Data** tool.
   - Set the toggle to **Import** and select the `009 countries.csv` file from the project root.
   - In the options tab, ensure **Header** is set to **Yes**, and the delimiter is set to a comma (`,`).

### 4. Set Up Environment/Credentials
Open `index.js` and locate the database connection block. Update the credentials to match your local PostgreSQL setup:

```javascript
const db = new pg.Client({
  user: "postgres",       // Your PostgreSQL username
  host: "localhost",
  database: "world",      // Must remain 'world'
  password: "your_password", // Your PostgreSQL password
  port: 5432,
});
```

### 5. Launch the Application
```bash
node index.js
```
The server will start and be accessible at `http://localhost:3000`.

### 6. Usage
1. Open your browser to `http://localhost:3000`.
2. **Create a User**: Click "Add Family Member" to set up a new profile with a name and color.
3. **Log Travels**: Select a user, type a country name in the input field, and submit. The map will update to show the country in that user's color.
4. **Switch Views**: Use the tabs at the top of the interface to toggle between different family members and see their individual travel progress.

## Acknowledgments
Initially developed as a project for The Complete 2023 Web Development Bootcamp by Angela Yu.
