# Student, Course, Subject & Teacher Application

A Ruby on Rails web application for managing academic records. It tracks **students**, **teachers**, **subjects**, and **course enrollments** (the link between a student and a subject they are taking).

The home page lists all course enrollments. From there you can manage each resource through standard CRUD screens and JSON API endpoints.

## Features

- **Students** — Create, view, edit, and delete student records with name, year level, and an optional profile avatar (JPEG/PNG, max 1 MB).
- **Teachers** — Manage teacher profiles with name, department, per-unit pay rate, and an optional avatar.
- **Subjects** — Define subjects with name, section, number of units, and an assigned teacher. Upload multiple attendance list files per subject via Active Storage.
- **Courses (enrollments)** — Enroll a student in a subject by creating a course record that pairs a student with a subject.
- **Relationship views** — Student detail pages list enrolled subjects and their teachers; teacher detail pages list all subjects they teach.
- **HTML and JSON** — All controllers respond to both browser requests and JSON API requests.

## Data Model

The application uses four core tables with the following relationships:

```
Teacher (1) ──< Subject (1) ──< Course >── (1) Student
```

| Model   | Attributes                                      | Associations                                      |
|---------|-------------------------------------------------|---------------------------------------------------|
| Student | `name`, `year_level`                            | Has many courses; has many subjects through courses |
| Teacher | `name`, `department`, `per_unit_rate`           | Has many subjects                                 |
| Subject | `name`, `section`, `number_of_units`            | Belongs to teacher; has many courses and students |
| Course  | `student_id`, `subject_id`                      | Belongs to student and subject (join/enrollment)  |

Active Storage is used for:
- Student and teacher **avatars** (single image attachment)
- Subject **attendance lists** (multiple file attachments)

## Tech Stack

- **Ruby** 2.7.1
- **Rails** 7.0.4
- **Database** MySQL (via `mysql2`)
- **Web server** Puma
- **Frontend** Hotwire (Turbo + Stimulus), import maps, Sprockets

## Prerequisites

- Ruby 2.7.1
- Bundler
- MySQL 5.5.8 or later

## Setup

1. Clone the repository and enter the project directory.

2. Install dependencies:

   ```bash
   bundle install
   ```

3. Configure the database connection in `config/database.yml` for your local MySQL instance (username, password, and host/socket).

4. Create and migrate the database:

   ```bash
   bin/rails db:create db:migrate
   ```

   Or run the full setup script:

   ```bash
   bin/setup
   ```

5. Start the server:

   ```bash
   bin/rails server
   ```

6. Open [http://localhost:3000](http://localhost:3000) in your browser. The root path displays the courses index.

## Routes

| Resource  | Path prefix | Description                    |
|-----------|-------------|--------------------------------|
| Courses   | `/courses`  | Student–subject enrollments    |
| Students  | `/students` | Student records                |
| Subjects  | `/subjects` | Subject records                |
| Teachers  | `/teachers` | Teacher records                |

All resources support `index`, `show`, `new`, `create`, `edit`, `update`, and `destroy` actions.

## Running Tests

The project includes model, controller, and system tests:

```bash
bin/rails test
bin/rails test:system
```

## Project Structure

```
app/
  controllers/   # Courses, Students, Subjects, Teachers controllers
  models/        # Active Record models and associations
  views/         # ERB templates for each resource
  javascript/    # Stimulus controllers and import map setup
config/
  routes.rb      # RESTful routes; root → courses#index
  database.yml   # MySQL connection settings
db/
  schema.rb      # Current database schema
  migrate/       # Database migrations
test/
  controllers/   # Controller tests
  models/        # Model tests
  system/        # End-to-end browser tests
```
