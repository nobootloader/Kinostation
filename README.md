# KinoStation
>[!WARNING]
>The production prototype can take up to a minute to start up due to the limitations of the plan used for hosting services. Please wait patiently.

## Backround
This repository is a stand-alone fork of my [school group project](https://github.com/Group-12-Org/Movie-App), containing many additions concerning management and maintenance of the project and providing a production prototype. The past backlog and demonstration of agile project management abilities can be found in the [Scrum Board](https://github.com/orgs/Group-12-Org/projects/2) of the group project.

The project works as intended but there are some issues that have not been fixed at the time of writing this, as most of the code has been left as it was because this repository exists mainly to showcase the abilities of creating software and knowledge of software development processes. Some of it may be fixed or refactored eventually. Potential ways to improve, scale, and maintain the project more efficiently are also discussed in this document. 

## Overview
Discover movies with detailed info, and ratings. Share your thoughts, rate films, and connect with fellow fans in interactive groups. Use filters to explore new titles, create favorite lists, and personalize your cinema experience. Perfect for every movie lover, this app brings everything you need for your fun movie journey, and you can you use it on your smartphone, tablet, or PC!

The main features of the project are powered by a third-party `API` of `The Movie DataBase` [(TMDB)](https://developer.themoviedb.org/docs/getting-started). This projects always aims to be compliant to the user policy of the TMDB API service.

## Technologies
- `ReactJs`
- `NodeJs`
- `JavaScript`
- `PostgreSQL`
- `CSS / SCSS`
- `Docker`
- `Terraform`

## Features

- **Responsive Design**: The application is fully responsive and works on most screen sizes.
- **Movies Browsing**: Users can browse and Movies with detailed information
- **Search**: Users can search for movies.
- **Reviews**: Users can rate and review movies.
- **Groups**: Users can create or join groups, and share movies with their group.
- **Favorites**: Users can add movies to their favorites list and share their favorite list.
- **Filters**: Users can filter movies by genre, rating, and more.
- **User Authentication**: Users can sign up and login to the application.

## Application Architecture

### Frontend
Developed using `React.js` and some `React` libraries such as `react-hot-toast`, focusing on a responsive and intuitive user interface. Routing is implemented using the `react-router` framework and application code is compiled using `Vite`. Production prototype is deployed using [Render](https://render.com/)

### Backend
Built using `Node.js` and `Express` to create a backend layer for the project with a `RESTful` architecture, providing a fast and easy to maintain codebase. Production prototype is deployed using [Render](https://render.com/)

### Database
[PostgreSQLl](https://www.postgresql.org/) is used for database functionalities of the project. Production prototype is deployed using [Neon](https://neon.com/), as they provide a semi-permanent database for free.

### Deployment 

**CI/CD**: `Render`, which is used to host the application code automatically deploys updated code when it detects changes in this repository. Currently there is no automatic quality assurance such as tests before the deployment.

**Docker**: Containers are provided for both local development and potential deployments of the project. 

**Terraform**: Infrastructure for various cloud providers is declared as code, allowing for integrations to CI/CD pipelines and version control. Production prototype is deployed using the configuration located in `terraform/render+neon`. The configuration located in `terraform/azure` is strictly theoretical as I could not apply it due to the limitations in my `Azure for students` subscription.

### Quality Assurance

**Testing**: Testing suite is small and does not ensure safe refactoring of the application, may be expanded in the future if active development continues. For testing the project uses `jest` on the frontend, and `chai` + `mocha` on the backend. 

**Linters**: The project uses `ESlint` and it's `React` plugins for finding various common issues in the codebase. 

**Static code analysis**: The project does not use any tools for static code analysis at the current moment.

## Database Schema

The PostgreSQL database schema consists of the following tables:

![database diagram](./db_diagram.PNG)

## Production Prototype Architecture Diagram

![Architecture Diagram](./production_prototype_diagram.png)
## UI Design
UI wireframe and pages layout on figma:
https://www.figma.com/design/MDSTBxhqlFrHQ6SiiiHXxm/Movie-App?node-id=8-6&node-type=canvas&t=F5E6Sr74waIKYnuX-0

## Potential Features

- Recommendation system based on user preferences and viewing history, using collected user statistics and behavior models.
- Social media and streaming service integrations.
- Advanced review system, allowing users to rate movies based on different criteria.
- Dark mode toggle, allowing users to switch between light and dark themes.


## Running the Project locally
To run the project in your local environment, follow these steps:

1. Clone the repository using git clone
2. Run the following command on both `src/` and `server` folders.
```sh
npm install
```
3. Set up the environment variables according to `.env.example` files.
4. Database is initialized for you if using the docker container. For a local development container run:
```sh
docker compose db -d
```
5. Run the development server by navigating to the `server/` directory and using:
```sh
npm run devStart
```
6. Run the application by navigating to the `src/` directory and using:
```sh
npm start
```
7. Open `http://localhost:3000` to view the application.

## Testing the Project

To run the tests successfully the environment variable `NODE_ENV` is needs to be to `development`.
To start docker container use:
```sh
docker compose up -d
```
To run the tests, use the following commands:
```sh
npm testStart
```
and 
```sh
npm run test
```
## Deploying Infrastructure With Terraform
1. Register and login with an account to Neon and Render
2. Save your required account information to your environment according to [Neon](https://registry.terraform.io/providers/neondatabase/neon/latest/docs) and [Render](https://registry.terraform.io/providers/render-oss/render/latest/docs) Terraform providers.
3. Fill the required environment variables according to `secrets.tfvars.example`
4. Run the following command:
```sh
terraform apply -var-file=secrets.tfvars
```
5. Review the information and type in "yes" after confirming that everything looks correct.

## License
This project is licensed under the MIT License. See the [LICENSE](./LICENSE) file for more information.
