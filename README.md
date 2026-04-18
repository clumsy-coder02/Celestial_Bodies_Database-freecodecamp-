# Celestial Body Database

A PostgreSQL database schema for storing information about celestial bodies in the universe, including galaxies, stars, planets, moons, and astronomical phenomena.

## Description

This project contains a relational database design that models the hierarchical structure of celestial objects:

- **Galaxies**: Contain stars and astronomical phenomena
- **Stars**: Host planets
- **Planets**: Have moons
- **Moons**: Natural satellites orbiting planets
- **Astronomical Phenomena**: Notable objects or events within galaxies

The database includes sample data for our solar system and some notable astronomical objects.

## Database Schema

### Tables

1. **galaxy**
   - galaxy_id (Primary Key)
   - name
   - galaxy_type
   - distance_from_earth
   - description

2. **star**
   - star_id (Primary Key)
   - name
   - spectral_type
   - age_in_millions_of_years
   - is_spherical
   - galaxy_id (Foreign Key)

3. **planet**
   - planet_id (Primary Key)
   - name
   - has_life
   - diameter_km
   - orbital_period_days
   - star_id (Foreign Key)

4. **moon**
   - moon_id (Primary Key)
   - name
   - surface_composition
   - is_tidally_locked
   - discovery_date
   - planet_id (Foreign Key)

5. **astronomical_phenomena**
   - astronomical_phenomena_id (Primary Key)
   - name
   - magnitude
   - discovered_by
   - galaxy_id (Foreign Key)

## Installation

### Prerequisites

- PostgreSQL installed on your system
- Access to a PostgreSQL server (local or remote)

### Setup

1. Clone or download this repository
2. Connect to your PostgreSQL server using psql or your preferred PostgreSQL client
3. Run the SQL dump file:

```bash
psql -U your_username -d postgres -f universe.sql
```

This will create a new database called `universe` and populate it with the schema and sample data.

## Usage

Once the database is set up, you can:

- Query information about galaxies, stars, planets, and moons
- Explore relationships between celestial objects
- Add new celestial bodies following the schema constraints
- Analyze astronomical data

### Example Queries

```sql
-- List all planets in our solar system
SELECT name, diameter_km, orbital_period_days
FROM planet
WHERE star_id = (SELECT star_id FROM star WHERE name = 'Sun');

-- Find moons of Jupiter
SELECT m.name, m.surface_composition
FROM moon m
JOIN planet p ON m.planet_id = p.planet_id
WHERE p.name = 'Jupiter';

-- Count stars in each galaxy
SELECT g.name, COUNT(s.star_id) as star_count
FROM galaxy g
LEFT JOIN star s ON g.galaxy_id = s.galaxy_id
GROUP BY g.galaxy_id, g.name;
```

## Sample Data

The database includes sample data for:
- 6 galaxies (including Milky Way, Andromeda, etc.)
- 6 stars (including our Sun, Sirius, etc.)
- 12 planets (all solar system planets plus some extras)
- 20 moons (major moons of solar system planets)
- 3 astronomical phenomena (black holes and nebulae)

## Contributing

Feel free to contribute by:
- Adding more celestial bodies
- Improving the schema
- Adding more detailed astronomical data
- Creating queries or views for common astronomical analyses

## License

This project is for educational purposes. Feel free to use and modify as needed.