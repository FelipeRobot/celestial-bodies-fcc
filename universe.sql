-- Celestial Bodies Database para freeCodeCamp
-- Crear la base de datos
-- createdb universe 

-- Conectar a la base de datos universe
\c universe

-- Crear tabla galaxy
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(255) UNIQUE NOT NULL,
    description TEXT,
    galaxy_type VARCHAR(100),
    age_in_millions_of_years INT,
    distance_from_earth NUMERIC(10,2),
    has_life BOOLEAN DEFAULT false,
    is_spherical BOOLEAN DEFAULT true
);

-- Crear tabla star
CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(255) UNIQUE NOT NULL,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    description TEXT,
    star_type VARCHAR(100),
    age_in_millions_of_years INT,
    distance_from_earth NUMERIC(10,2),
    has_life BOOLEAN DEFAULT false,
    is_spherical BOOLEAN DEFAULT true,
    temperature INT
);

-- Crear tabla planet
CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(255) UNIQUE NOT NULL,
    star_id INT NOT NULL REFERENCES star(star_id),
    description TEXT,
    planet_type VARCHAR(100),
    age_in_millions_of_years INT,
    distance_from_earth NUMERIC(10,2),
    has_life BOOLEAN DEFAULT false,
    is_spherical BOOLEAN DEFAULT true,
    number_of_moons INT DEFAULT 0
);

-- Crear tabla moon
CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(255) UNIQUE NOT NULL,
    planet_id INT NOT NULL REFERENCES planet(planet_id),
    description TEXT,
    moon_type VARCHAR(100),
    age_in_millions_of_years INT,
    distance_from_earth NUMERIC(10,2),
    has_life BOOLEAN DEFAULT false,
    is_spherical BOOLEAN DEFAULT true,
    orbital_period_days NUMERIC(8,2)
);

-- Insertar datos en galaxy (mínimo 6)
INSERT INTO galaxy (name, description, galaxy_type, age_in_millions_of_years, distance_from_earth, has_life, is_spherical) VALUES
('Milky Way', 'Our home galaxy', 'Spiral', 13600, 0, true, true),
('Andromeda', 'Nearest major galaxy to Milky Way', 'Spiral', 10000, 2537000, false, true),
('Triangulum', 'Third-largest galaxy in Local Group', 'Spiral', 12000, 3000000, false, true),
('Whirlpool', 'Famous spiral galaxy', 'Spiral', 400, 23000000, false, true),
('Sombrero', 'Galaxy with prominent dust lane', 'Spiral', 13250, 29000000, false, true),
('Pinwheel', 'Face-on spiral galaxy', 'Spiral', 21000, 21000000, false, true);

-- Insertar datos en star (mínimo 6)
INSERT INTO star (name, galaxy_id, description, star_type, age_in_millions_of_years, distance_from_earth, has_life, is_spherical, temperature) VALUES
('Sun', 1, 'Our solar systems star', 'G-type', 4600, 0, false, true, 5778),
('Proxima Centauri', 1, 'Closest star to Sun', 'M-dwarf', 4850, 4.24, false, true, 3042),
('Sirius', 1, 'Brightest star in night sky', 'A-type', 300, 8.60, false, true, 9940),
('Betelgeuse', 1, 'Red supergiant in Orion', 'M-type', 10, 700, false, true, 3500),
('Vega', 1, 'Former pole star', 'A-type', 455, 25, false, true, 9602),
('Rigel', 1, 'Blue supergiant in Orion', 'B-type', 8, 860, false, true, 12100);

-- Insertar datos en planet (mínimo 12)
INSERT INTO planet (name, star_id, description, planet_type, age_in_millions_of_years, distance_from_earth, has_life, is_spherical, number_of_moons) VALUES
('Mercury', 1, 'Closest planet to Sun', 'Terrestrial', 4600, 0.39, false, true, 0),
('Venus', 1, 'Second planet from Sun', 'Terrestrial', 4600, 0.72, false, true, 0),
('Earth', 1, 'Our home planet', 'Terrestrial', 4600, 0, true, true, 1),
('Mars', 1, 'The Red Planet', 'Terrestrial', 4600, 1.52, false, true, 2),
('Jupiter', 1, 'Largest planet in solar system', 'Gas Giant', 4600, 5.20, false, true, 95),
('Saturn', 1, 'Planet with prominent rings', 'Gas Giant', 4600, 9.58, false, true, 146),
('Uranus', 1, 'Ice giant with tilted axis', 'Ice Giant', 4600, 19.22, false, true, 28),
('Neptune', 1, 'Farthest planet from Sun', 'Ice Giant', 4600, 30.05, false, true, 16),
('Proxima Centauri b', 2, 'Exoplanet in habitable zone', 'Super-Earth', 4850, 4.24, false, true, 0),
('Proxima Centauri c', 2, 'Cold super-Earth', 'Super-Earth', 4850, 4.24, false, true, 0),
('Sirius b companion', 3, 'Hypothetical planet', 'Unknown', 300, 8.60, false, true, 0),
('Betelgeuse I', 4, 'Hypothetical hot planet', 'Hot Jupiter', 10, 700, false, true, 3);

-- Insertar datos en moon (mínimo 20)
INSERT INTO moon (name, planet_id, description, moon_type, age_in_millions_of_years, distance_from_earth, has_life, is_spherical, orbital_period_days) VALUES
('Moon', 3, 'Earths only natural satellite', 'Rocky', 4500, 0.00257, false, true, 27.32),
('Phobos', 4, 'Larger moon of Mars', 'Irregular', 4600, 1.52, false, false, 0.32),
('Deimos', 4, 'Smaller moon of Mars', 'Irregular', 4600, 1.52, false, false, 1.26),
('Io', 5, 'Volcanically active moon', 'Rocky', 4600, 5.20, false, true, 1.77),
('Europa', 5, 'Icy moon with subsurface ocean', 'Icy', 4600, 5.20, false, true, 3.55),
('Ganymede', 5, 'Largest moon in solar system', 'Icy', 4600, 5.20, false, true, 7.15),
('Callisto', 5, 'Heavily cratered moon', 'Icy', 4600, 5.20, false, true, 16.69),
('Amalthea', 5, 'Small irregular moon', 'Irregular', 4600, 5.20, false, false, 0.50),
('Titan', 6, 'Moon with thick atmosphere', 'Icy', 4600, 9.58, false, true, 15.95),
('Enceladus', 6, 'Moon with geysers', 'Icy', 4600, 9.58, false, true, 1.37),
('Mimas', 6, 'Moon with large crater', 'Icy', 4600, 9.58, false, true, 0.94),
('Iapetus', 6, 'Two-toned moon', 'Icy', 4600, 9.58, false, true, 79.33),
('Rhea', 6, 'Second largest moon of Saturn', 'Icy', 4600, 9.58, false, true, 4.52),
('Dione', 6, 'Bright trailing hemisphere', 'Icy', 4600, 9.58, false, true, 2.74),
('Tethys', 6, 'Low density icy moon', 'Icy', 4600, 9.58, false, true, 1.89),
('Titania', 7, 'Largest moon of Uranus', 'Icy', 4600, 19.22, false, true, 8.71),
('Oberon', 7, 'Second largest moon of Uranus', 'Icy', 4600, 19.22, false, true, 13.46),
('Umbriel', 7, 'Dark moon of Uranus', 'Icy', 4600, 19.22, false, true, 4.14),
('Ariel', 7, 'Brightest moon of Uranus', 'Icy', 4600, 19.22, false, true, 2.52),
('Miranda', 7, 'Smallest spherical moon of Uranus', 'Icy', 4600, 19.22, false, true, 1.41),
('Triton', 8, 'Largest moon of Neptune', 'Icy', 4600, 30.05, false, true, 5.88),
('Nereid', 8, 'Irregular moon with eccentric orbit', 'Irregular', 4600, 30.05, false, false, 360.14),
('Proteus', 8, 'Large irregular moon', 'Irregular', 4600, 30.05, false, false, 1.12);

-- Crear tabla asteroid (quinta tabla requerida)
CREATE TABLE asteroid (
    asteroid_id SERIAL PRIMARY KEY,
    name VARCHAR(255) UNIQUE NOT NULL,
    star_id INT NOT NULL REFERENCES star(star_id),
    description TEXT,
    asteroid_type VARCHAR(100),
    diameter_km NUMERIC(10,2),
    distance_from_earth NUMERIC(15,2),
    discovery_year INT,
    has_life BOOLEAN DEFAULT false,
    is_spherical BOOLEAN DEFAULT false,
    orbital_period_days NUMERIC(10,2)
);

-- Insertar datos en asteroid (mínimo 3 registros)
INSERT INTO asteroid (name, star_id, description, asteroid_type, diameter_km, distance_from_earth, discovery_year, has_life, is_spherical, orbital_period_days) VALUES
('Ceres', 1, 'Largest asteroid in asteroid belt', 'C-type', 939.4, 2.77, 1801, false, true, 1681.63),
('Vesta', 1, 'Second most massive asteroid', 'V-type', 525.4, 2.36, 1807, false, false, 1325.75),
('Pallas', 1, 'Second largest asteroid', 'B-type', 511.0, 2.77, 1802, false, false, 1686.47),
('Hygiea', 1, 'Fourth largest asteroid', 'C-type', 434.0, 3.14, 1849, false, false, 2029.09),
('Interamnia', 1, 'One of the darkest asteroids', 'F-type', 316.6, 3.06, 1910, false, false, 1954.83),
('Europa Asteroid', 1, 'Small rocky asteroid', 'S-type', 4.8, 1.46, 1858, false, false, 563.12);