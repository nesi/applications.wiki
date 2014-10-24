git pull; 
app-manage -a ../applications create-doc --template pan-application.md.vm -o apps;doctoc .; 
git add .;
git commit -m 'Updating the documentation';
git push; 
