🚀 Getting Started

Follow these steps to get the project up and running on your local machine.

1. Navigate to the Project Folder
  
 Open PowerShell and move into your project directory:
 PowerShellcd "C:\Users\alina\OneDrive\Documents\New project\blog_rails"

2. Install Dependencies

If you haven't already, install the required gems:

PowerShellbundle install

Note: bundle install is used to install missing dependencies;
it does not start the application.

3. Start the Rails Server
Run the following command to launch the app:

PowerShellbundle exec rails server

4. Access the App
 Open your browser and go to:

http://127.0.0.1:3000


 📝 Technical DetailsDatabase: This project uses a lightweight file-backed store instead of a traditional SQL database.Storage: All article data is persisted in data/articles.yml.UI/UX: Features a specialized AI-styled editorial interface for index, show, new, and edit views.
