Journal Bloom Rails
Ruby on Rails blog app with an AI-styled editorial interface for all main CRUD pages:


articles#index

articles#show

articles#new

articles#edit


The root route points to the article index.

Run the app
Open PowerShell in the project folder:

powershell



cd "C:\Users\alina\OneDrive\Documents\New project\blog_rails"



Start the Rails server:

powershell



bundle exec rails server



Then open:

text



http://127.0.0.1:3000



Useful routes

/ -> article index

/articles/new -> create page

/articles/:id -> show page

/articles/:id/edit -> edit page


Notes

bundle install is only for installing dependencies if they are missing. It is not the command that starts the app.

Article data is stored in data/articles.yml.

The project uses a lightweight file-backed store instead of a database.
